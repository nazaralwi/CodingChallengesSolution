import ArgumentParser
import Figlet
import Foundation

@main
struct WordCount: ParsableCommand {
  @Flag(name: .shortAndLong, help: "Output the number of bytes")
  public var c = false

  @Flag(name: .shortAndLong, help: "Output the number of lines")
  public var l = false

  @Flag(name: .shortAndLong, help: "Output the number of words")
  public var w = false

  @Flag(name: .shortAndLong, help: "Output the number of characters")
  public var m = false

  @Argument var pathArg: String? = nil

  public func run() throws {
    let content: String
    let filePath: String = pathArg ?? ""

    if let filePath = pathArg {
      content = try getContent(from: filePath)
    } else {
      let data = FileHandle.standardInput.readDataToEndOfFile()
      content = String(data: data, encoding: .utf8) ?? ""
    }

    let bytes = try countBytes(of: content)
    let lines = try countLines(of: content)
    let words = try countWords(of: content)
    let characters = try countCharacters(of: content)

    if c {
      print("\t\(bytes) \(filePath)".trimmingRightWhitespace())
    } else if l {
      print("\t\(lines) \(filePath)".trimmingRightWhitespace())
    } else if w {
      print("\t\(words) \(filePath)".trimmingRightWhitespace())
    } else if m {
      print("\t\(characters) \(filePath)".trimmingRightWhitespace())
    } else {
      print(
        "\t\(lines) \(words) \(bytes) \(filePath)".trimmingRightWhitespace()
      )
    }
  }

  private func getContent(from filePath: String) throws -> String {
    let content = try String(contentsOfFile: filePath, encoding: .utf8)
    return content
  }

  public func countBytes(of content: String) throws -> Int {
    return content.utf8.count
  }

  public func countLines(of content: String) throws -> Int {
    let lines: [String.SubSequence] = content.split(
      omittingEmptySubsequences: false, whereSeparator: \.isNewline)
    return lines.count - 1
  }

  public func countWords(of content: String) throws -> Int {
    let words: [String.SubSequence] = content.split(
      omittingEmptySubsequences: true, whereSeparator: \.isWhitespace)
    return words.count
  }

  public func countCharacters(of content: String) throws -> Int {
    return content.unicodeScalars.count
  }
}

extension String {
  func trimmingRightWhitespace() -> String {
    var trimmed = self
    while trimmed.last?.isWhitespace == true {
      trimmed.removeLast()
    }
    return trimmed
  }
}