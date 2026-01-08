public import Swift
public import ContainersPreview
/// A protocol that represents an asynchronous writer capable of providing a buffer to write into.
///
/// ``AsyncWriter`` defines an interface for types that can asynchronously write elements
/// to a destination by providing an output span buffer for efficient batch writing operations.
@available(macOS 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
public protocol AsyncWriter<WriteElement, WriteFailure>: ~Copyable, ~Escapable {
  /// The type of elements that can be written by this writer.
  associatedtype WriteElement: ~Copyable

  /// The type of error that can be thrown during writing operations.
  associatedtype WriteFailure: Error

/// Writes a span of elements to the underlying destination.
  ///
  /// This method asynchronously writes all elements from the provided span to whatever destination
  /// the writer represents. The operation may require multiple write calls to complete if the
  /// writer cannot accept all elements at once.
  ///
  /// - Parameter span: The span of elements to write. If not all elements can be written, `span` will be non-empty after `write` returns
  ///
  /// - Throws: A `WriteFailure` from the underlying write operation
  ///
  /// ## Example
  ///
  /// ```swift
  /// var fileWriter: FileAsyncWriter = ...
  /// let dataBuffer: [UInt8] = [1, 2, 3, 4, 5]
  ///
  /// // Write the entire span to a file asynchronously
  /// try await fileWriter.write(dataBuffer.span)
  /// ```
  mutating func write(
    _ span: borrowing InputSpan<WriteElement>
  ) async throws(WriteFailure)
}

@available(macOS 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
extension AsyncWriter where Self: ~Copyable, Self: ~Escapable {
  /// Writes the provided element to the underlying destination.
  ///
  /// This method asynchronously writes the given element to whatever destination the writer
  /// represents. The operation may complete immediately or may await resources or processing time.
  ///
  /// - Parameter element: The element to write. This typically represents a single item or a collection
  ///   of items depending on the specific writer implementation.
  ///
  /// - Throws: An error of type `WriteFailure` if the write operation cannot be completed successfully.
  ///
  /// - Note: This method is marked as `mutating` because writing operations often change the internal
  ///   state of the writer.
  ///
  /// ```swift
  /// var fileWriter: FileAsyncWriter = ...
  ///
  /// // Write data to a file asynchronously
  /// try await fileWriter.write(dataChunk)
  /// ```
  @inlinable public mutating func write(
    _ element: consuming WriteElement
  ) async throws(WriteFailure) -> WriteElement? {
    let buffer = UnsafeMutableBufferPointer<WriteElement>.allocate(capacity: 1)
    defer { buffer.deallocate() }
    buffer[0] = consume element
    var span = InputSpan(buffer: buffer, initializedCount: 1)
    _ = try await self.write(span)
    if !span.isEmpty {
      return span.removeFirst()
    }
    return nil
  }
}
