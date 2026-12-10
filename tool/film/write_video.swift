// Reads raw RGBA frames and writes them, with the sound, as an MP4.
//   write_video <width> <height> <fps> <audio> <seconds before it> <out.mp4>
import AVFoundation

let args = CommandLine.arguments
let (width, height, fps) = (Int(args[1])!, Int(args[2])!, Int32(args[3])!)
let lead = CMTime(seconds: Double(args[5])!, preferredTimescale: 600)
let out = URL(fileURLWithPath: args[6])
let silent = out.deletingPathExtension().appendingPathExtension("silent.mp4")
for url in [out, silent] { try? FileManager.default.removeItem(at: url) }

func fail(_ message: String) -> Never {
  FileHandle.standardError.write(Data((message + "\n").utf8))
  exit(1)
}

let writer = try AVAssetWriter(outputURL: silent, fileType: .mp4)
let input = AVAssetWriterInput(mediaType: .video, outputSettings: [
  AVVideoCodecKey: AVVideoCodecType.h264, AVVideoWidthKey: width, AVVideoHeightKey: height,
  AVVideoCompressionPropertiesKey: [AVVideoAverageBitRateKey: 1_200_000, AVVideoMaxKeyFrameIntervalKey: 96],
])
input.expectsMediaDataInRealTime = false
let adaptor = AVAssetWriterInputPixelBufferAdaptor(assetWriterInput: input, sourcePixelBufferAttributes: [
  kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA,
  kCVPixelBufferWidthKey as String: width, kCVPixelBufferHeightKey as String: height,
])
writer.add(input)
guard writer.startWriting() else { fail("cannot write: \(String(describing: writer.error))") }
writer.startSession(atSourceTime: .zero)

let size = width * height * 4
var frame = [UInt8](repeating: 0, count: size)
var count: Int64 = 0
while fread(&frame, 1, size, stdin) == size {
  while !input.isReadyForMoreMediaData { usleep(2000) }
  var buffer: CVPixelBuffer?
  CVPixelBufferPoolCreatePixelBuffer(nil, adaptor.pixelBufferPool!, &buffer)
  CVPixelBufferLockBaseAddress(buffer!, [])
  let target = CVPixelBufferGetBaseAddress(buffer!)!.assumingMemoryBound(to: UInt8.self)
  let row = CVPixelBufferGetBytesPerRow(buffer!)
  for y in 0..<height {
    for x in 0..<width {
      let (from, to) = ((y * width + x) * 4, y * row + x * 4)
      target[to] = frame[from + 2]
      target[to + 1] = frame[from + 1]
      target[to + 2] = frame[from]
      target[to + 3] = 255
    }
  }
  CVPixelBufferUnlockBaseAddress(buffer!, [])
  guard adaptor.append(buffer!, withPresentationTime: CMTime(value: count, timescale: fps)) else {
    fail("frame \(count): \(String(describing: writer.error))")
  }
  count += 1
}
input.markAsFinished()
await writer.finishWriting()

let movie = AVMutableComposition()
for (url, type) in [(silent, AVMediaType.video), (URL(fileURLWithPath: args[4]), .audio)] {
  let asset = AVURLAsset(url: url)
  let track = try await asset.loadTracks(withMediaType: type)[0]
  let range = CMTimeRange(start: .zero, duration: try await asset.load(.duration))
  try movie.addMutableTrack(withMediaType: type, preferredTrackID: kCMPersistentTrackID_Invalid)!
    .insertTimeRange(range, of: track, at: type == .audio ? lead : .zero)
}
let export = AVAssetExportSession(asset: movie, presetName: AVAssetExportPresetPassthrough)!
export.shouldOptimizeForNetworkUse = true
do { try await export.export(to: out, as: .mp4) } catch { fail("sound: \(error)") }
try? FileManager.default.removeItem(at: silent)
