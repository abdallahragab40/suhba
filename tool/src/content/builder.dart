import 'dart:collection';
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:suhba/shared/content/data/dto/atlas_dto.dart';
import 'package:suhba/shared/content/data/dto/catalog_dto.dart';
import 'package:suhba/shared/content/data/dto/common_dto.dart';
import 'package:suhba/shared/content/data/dto/companion_dto.dart';
import 'package:suhba/shared/content/data/dto/glossary_dto.dart';
import 'package:suhba/shared/content/data/dto/prophets_dto.dart';
import 'package:suhba/shared/content/data/dto/quran_dto.dart';
import 'package:suhba/shared/content/data/dto/seerah_dto.dart';
import 'package:suhba/shared/content/data/dto/story_dto.dart';
import 'package:suhba/shared/content/data/mappers/content_mappers.dart';
import 'package:suhba/shared/content/data/mappers/prophets_mappers.dart';
import 'package:suhba/shared/content/data/mappers/seerah_mappers.dart';
import 'package:suhba/shared/content/domain/content_format.dart';
import 'package:suhba/shared/content/domain/review.dart';

import 'content_files.dart';
import 'content_tree.dart';
import 'quran_text.dart';
import 'schema_set.dart';
import 'validator.dart';

/// The bundled-content schema version written into every output file.
const outputSchemaVersion = ContentFormat.current;

class BuildResult {
  BuildResult(this.report, this.outputs);

  final ValidationReport report;

  /// Output path (relative to assets/content/) → file contents. Empty when
  /// validation failed.
  final SplayTreeMap<String, String> outputs;
}

/// Validates [files] and, if there are no errors, produces the bundled
/// assets for [channel]. The output is deterministic: the same input always
/// gives the same bytes (no timestamps, stable ordering).
BuildResult buildContent(
  ContentFiles files,
  SchemaSet schemas, {
  required ContentChannel channel,
}) {
  final report = validateContent(files, schemas, channel: channel);
  final outputs = SplayTreeMap<String, String>();
  if (report.hasErrors) return BuildResult(report, outputs);

  final tree = report.tree;
  bool include(Item<Object> item) =>
      channel == ContentChannel.draft || item.isApproved;

  // Shipped review blocks keep status and flags; drop internal authorship.
  ReviewDto shipped(ReviewDto r) => r.copyWith(authoredBy: null);

  final companions = [
    for (final c in tree.companions.where(include))
      c.dto.copyWith(
        schemaVersion: outputSchemaVersion,
        review: shipped(c.dto.review),
      ),
  ]..sort(_companionOrder);
  final stories = [
    for (final s in tree.stories.where(include))
      s.dto.copyWith(
        schemaVersion: outputSchemaVersion,
        review: shipped(s.dto.review),
      ),
  ]..sort((a, b) => a.id.compareTo(b.id));

  String encode(Object json) => jsonEncode(json);

  outputs['index/companions.json'] = encode(
    CompanionIndexDto(
      schemaVersion: outputSchemaVersion,
      companions: [for (final c in companions) c.toSummary()],
    ).toJson(),
  );
  outputs['index/stories.json'] = encode(
    StoryIndexDto(
      schemaVersion: outputSchemaVersion,
      stories: [
        for (final s in stories)
          if (s.family != true) s.toSummary(),
      ],
    ).toJson(),
  );
  for (final c in companions) {
    outputs['companions/${c.id}.json'] = encode(c.toJson());
  }
  for (final s in stories) {
    outputs['stories/${s.id}.json'] = encode(s.toJson());
  }
  outputs['categories.json'] = encode(
    CategoriesFileDto(
      schemaVersion: outputSchemaVersion,
      categories: [
        for (final c in tree.categories.where(include))
          c.dto.copyWith(review: shipped(c.dto.review)),
      ]..sort((a, b) => a.order.compareTo(b.order)),
    ).toJson(),
  );
  outputs['events.json'] = encode(
    EventsFileDto(
      schemaVersion: outputSchemaVersion,
      events: [
        for (final e in tree.events.where(include))
          e.dto.copyWith(review: shipped(e.dto.review)),
      ],
    ).toJson(),
  );
  outputs['sources.json'] = encode(
    SourcesFileDto(
      schemaVersion: outputSchemaVersion,
      sources: [
        for (final s in tree.sources.where(include))
          s.dto.copyWith(review: shipped(s.dto.review)),
      ],
    ).toJson(),
  );
  outputs['people.json'] = encode(
    PeopleFileDto(
      schemaVersion: outputSchemaVersion,
      people: [
        for (final p in tree.people.where(include))
          p.dto.copyWith(review: shipped(p.dto.review)),
      ],
    ).toJson(),
  );

  // The Seerah: the index (the section, then chapter and topic summaries in
  // reading order) and one file per chapter and topic. Links to items left
  // out of this channel are dropped, so no screen points at nothing.
  final seerah = tree.seerah;
  var seerahChapterCount = 0;
  var seerahTopicCount = 0;
  if (seerah != null && include(seerah)) {
    Set<String> ids(List<Item<Object>> items) => {
      for (final i in items.where(include)) i.id,
    };
    final chapterIds = ids(tree.seerahChapters);
    final topicIds = ids(tree.seerahTopics);
    final eventIds = ids(tree.events);
    final placeIds = ids(tree.places);
    final companionIds = ids(tree.companions);
    final visualIds = ids(tree.visuals);
    List<String> keep(List<String> list, Set<String> pool) =>
        list.where(pool.contains).toList();

    final s = seerah.dto;
    final chapters = [
      for (final id in keep(s.chapterIds, chapterIds))
        tree.seerahChapterById[id]!.dto,
    ];
    final topics = [
      for (final id in keep(s.topicIds, topicIds))
        tree.seerahTopicById[id]!.dto,
    ];
    seerahChapterCount = chapters.length;
    seerahTopicCount = topics.length;
    outputs['seerah/index.json'] = encode(
      SeerahIndexDto(
        schemaVersion: outputSchemaVersion,
        seerah: s.copyWith(
          schemaVersion: outputSchemaVersion,
          review: shipped(s.review),
          chapterIds: [for (final c in chapters) c.id],
          topicIds: [for (final t in topics) t.id],
          eras: [
            for (final e in s.eras)
              e.copyWith(chapterIds: keep(e.chapterIds, chapterIds)),
          ],
          featuredEventIds: keep(s.featuredEventIds, eventIds),
          featuredPlaceIds: keep(s.featuredPlaceIds, placeIds),
          companionIds: keep(s.companionIds, companionIds),
          visualIds: keep(s.visualIds, visualIds),
          // Dropped, not broken, when its chapter or visual is not shipped.
          feature: switch (s.feature) {
            final f?
                when chapters.any((c) => c.id == f.chapterId) &&
                    visualIds.contains(f.visualId) =>
              f,
            _ => null,
          },
          mapVisualId: switch (s.mapVisualId) {
            final id? when visualIds.contains(id) => id,
            _ => null,
          },
        ),
        chapters: [
          for (final c in chapters)
            c.copyWith(review: shipped(c.review)).toSummary(),
        ],
        topics: [
          for (final t in topics)
            t.copyWith(review: shipped(t.review)).toSummary(),
        ],
      ).toJson(),
    );
    for (final c in chapters) {
      outputs['seerah/chapters/${c.id}.json'] = encode(
        c
            .copyWith(
              schemaVersion: outputSchemaVersion,
              review: shipped(c.review),
              eventIds: keep(c.eventIds, eventIds),
              placeIds: keep(c.placeIds, placeIds),
              companionIds: keep(c.companionIds, companionIds),
              visualIds: keep(c.visualIds, visualIds),
            )
            .toJson(),
      );
    }
    for (final t in topics) {
      outputs['seerah/topics/${t.id}.json'] = encode(
        t
            .copyWith(
              schemaVersion: outputSchemaVersion,
              review: shipped(t.review),
              chapterIds: keep(t.chapterIds, chapterIds),
              companionIds: keep(t.companionIds, companionIds),
            )
            .toJson(),
      );
    }
  }

  // The prophets: the index (the section, then each prophet's summary in
  // reading order) and one file per prophet. As with the Seerah, links to
  // items left out of this channel are dropped.
  final prophetsSection = tree.prophetsSection;
  if (prophetsSection != null && include(prophetsSection)) {
    Set<String> ids(List<Item<Object>> items) => {
      for (final i in items.where(include)) i.id,
    };
    final prophetIds = ids(tree.prophets);
    final placeIds = ids(tree.places);
    final visualIds = ids(tree.visuals);
    List<String> keep(List<String> list, Set<String> pool) =>
        list.where(pool.contains).toList();
    final s = prophetsSection.dto;
    final prophets = [
      for (final id in keep(s.prophetIds, prophetIds))
        tree.prophetById[id]!.dto.copyWith(
          schemaVersion: outputSchemaVersion,
          review: shipped(tree.prophetById[id]!.dto.review),
          placeIds: keep(tree.prophetById[id]!.dto.placeIds, placeIds),
          visualIds: keep(tree.prophetById[id]!.dto.visualIds, visualIds),
        ),
    ];
    if (prophets.isNotEmpty) {
      outputs['prophets/index.json'] = encode(
        ProphetsIndexDto(
          schemaVersion: outputSchemaVersion,
          collection: s.copyWith(
            schemaVersion: outputSchemaVersion,
            review: shipped(s.review),
            prophetIds: [for (final p in prophets) p.id],
            visualIds: keep(s.visualIds, visualIds),
          ),
          prophets: [for (final p in prophets) p.toSummary()],
        ).toJson(),
      );
      for (final p in prophets) {
        outputs['prophets/${p.id}.json'] = encode(p.toJson());
      }
    }
  }

  final shippedCompanionIds = {
    for (final c in tree.companions.where(include)) c.id,
  };
  final places = [
    for (final p in tree.places.where(include))
      p.dto.copyWith(
        review: shipped(p.dto.review),
        companionIds: [
          for (final id in p.dto.companionIds)
            if (shippedCompanionIds.contains(id)) id,
        ],
      ),
  ]..sort((a, b) => a.id.compareTo(b.id));
  outputs['places.json'] = encode(
    PlacesFileDto(schemaVersion: outputSchemaVersion, places: places).toJson(),
  );
  final terms = [
    for (final t in tree.glossary.where(include))
      t.dto.copyWith(review: shipped(t.dto.review)),
  ]..sort((a, b) => a.id.compareTo(b.id));
  if (terms.isNotEmpty) {
    outputs['glossary.json'] = encode(
      GlossaryFileDto(
        schemaVersion: outputSchemaVersion,
        terms: terms,
      ).toJson(),
    );
  }
  final visuals = [
    for (final v in tree.visuals.where(include))
      v.dto.copyWith(
        schemaVersion: outputSchemaVersion,
        review: shipped(v.dto.review),
      ),
  ]..sort((a, b) => a.id.compareTo(b.id));
  outputs['visuals.json'] = encode(
    VisualsFileDto(
      schemaVersion: outputSchemaVersion,
      visuals: visuals,
    ).toJson(),
  );

  // The catalog order is editorial (`order`), not alphabetical.
  final journeys = [...tree.journeys.where(include)]
    ..sort(
      (a, b) =>
          switch ((a.dto.order ?? 1 << 30).compareTo(b.dto.order ?? 1 << 30)) {
            0 => a.id.compareTo(b.id),
            final c => c,
          },
    );
  for (final j in journeys) {
    outputs['journeys/${j.id}.json'] = encode(
      j.dto
          .copyWith(
            schemaVersion: outputSchemaVersion,
            review: shipped(j.dto.review),
          )
          .toJson(),
    );
  }
  outputs['index/journeys.json'] = encode({
    'schemaVersion': outputSchemaVersion,
    'journeyIds': [for (final j in journeys) j.id],
  });

  // The verified text of every ayah the shipped content quotes.
  if (files.quranText case final text?) {
    outputs['quran.json'] = encode(
      _quranFile(QuranText.parse(text), outputs.values).toJson(),
    );
  }

  final included = tree.allItems.where(include).toList();
  final approved = included.where((i) => i.isApproved).length;
  outputs['manifest.json'] = encode(
    ManifestDto(
      schemaVersion: outputSchemaVersion,
      contentVersion: tree.meta!.contentVersion,
      channel: channel,
      companionCount: companions.length,
      storyCount: stories.where((s) => s.family != true).length,
      seerahChapterCount: seerahChapterCount,
      seerahTopicCount: seerahTopicCount,
      placeCount: places.length,
      visualCount: visuals.length,
      approvedCount: approved,
      unapprovedCount: included.length - approved,
      files: SplayTreeMap.of({
        for (final MapEntry(:key, :value) in outputs.entries)
          key: sha256.convert(utf8.encode(value)).toString(),
      }),
    ).toJson(),
  );
  return BuildResult(report, outputs);
}

/// The ayahs quoted (`quranQuote` blocks) anywhere in [outputs].
QuranFileDto _quranFile(QuranText quran, Iterable<String> outputs) {
  final ayahs = SplayTreeMap<String, String>(_byAyah);
  final basmalas = SplayTreeMap<String, String>(_byNumber);
  void walk(Object? node) {
    switch (node) {
      case {'type': 'quranQuote', 'ref': final Map<String, dynamic> ref}:
        final surah = ref['surah'] as int;
        final from = ref['ayahFrom'] as int;
        final to = (ref['ayahTo'] as int?) ?? from;
        for (var a = from; a <= to; a++) {
          ayahs['$surah:$a'] = quran.ayah(surah, a);
        }
        if (from == 1) {
          if (quran.basmalaOf(surah) case final basmala?) {
            basmalas['$surah'] = basmala;
          }
        }
      case final Map<String, dynamic> map:
        map.values.forEach(walk);
      case final List<dynamic> list:
        list.forEach(walk);
    }
  }

  outputs.map(jsonDecode).forEach(walk);
  return QuranFileDto(
    schemaVersion: outputSchemaVersion,
    source: QuranSourceDto(
      name: quranTextSourceName,
      url: quranTextSourceUrl,
      notice: quran.notice,
    ),
    basmalas: basmalas,
    ayahs: ayahs,
  );
}

int _byNumber(String a, String b) => int.parse(a).compareTo(int.parse(b));

/// `surah:ayah` keys in mushaf order.
int _byAyah(String a, String b) {
  final (sa, aa) = _split(a);
  final (sb, ab) = _split(b);
  return sa != sb ? sa.compareTo(sb) : aa.compareTo(ab);
}

(int, int) _split(String key) {
  final [s, a] = key.split(':');
  return (int.parse(s), int.parse(a));
}

/// By `order` (missing last), then Arabic name, then id.
int _companionOrder(CompanionDto a, CompanionDto b) {
  const last = 1 << 30;
  final byOrder = (a.order ?? last).compareTo(b.order ?? last);
  if (byOrder != 0) return byOrder;
  final byName = a.name.ar.compareTo(b.name.ar);
  return byName != 0 ? byName : a.id.compareTo(b.id);
}
