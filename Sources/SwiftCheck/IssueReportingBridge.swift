import Foundation
import IssueReporting

/// Internal helper used by SwiftCheck to report failing properties without
/// depending directly on XCTest. This routes failures through Issue
/// Reporting, which in turn integrates with Swift Testing or XCTest and can
/// be customized to send issues to other destinations.
@_transparent
func swiftCheckReportFailure(
  _ message: String,
  file: StaticString,
  line: UInt
) {
  reportIssue(
    message,
    fileID: file,
    filePath: file,
    line: line,
    column: 0
  )
}
