import Testing
@testable import OutputStreamPackage
import ContainersPreview

@available(macOS 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
@Test func testBulkWrite() async throws {
  var writer = ArrayWriter<Int>()
  var contents = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
  contents.withUnsafeMutableBufferPointer { bp in
    var span = InputSpan<Int>(buffer: bp, initializedCount: bp.count)
    writer.write(&span)
    let empty = span.isEmpty
    #expect(empty)
  }
  #expect(writer.values == contents)
}

@available(macOS 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
@Test func testSingleWrite() async throws {
  var writer = ArrayWriter<Int>()
  let contents = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
  for val in contents {
    let unwrittenElement = writer.write(val)
    #expect(unwrittenElement == nil)
  }
  #expect(writer.values == contents)
}
