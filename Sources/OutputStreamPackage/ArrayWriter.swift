public import ContainersPreview

@available(macOS 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
public struct ArrayWriter<Element>: Writer {
  public var values = [Element]()
  
  public mutating func write(
    _ span: inout InputSpan<Element>
  ) {
    for _ in 0 ..< span.count {
      values.append(span.removeFirst())
    }
  }
}

@available(macOS 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
public struct AsyncArrayWriter<Element>: AsyncWriter {
  public var values = [Element]()
  
  public mutating func write(
    _ span: inout InputSpan<Element>
  ) async {
    for _ in 0 ..< span.count {
      values.append(span.removeFirst())
    }
  }
}
