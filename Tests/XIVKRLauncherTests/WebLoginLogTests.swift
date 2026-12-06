import Foundation
import XCTest
@testable import XIVKRLauncher

final class WebLoginLogTests: XCTestCase {
    private let token = String(repeating: "Ab3", count: 14) // 42 chars, token-shaped

    func testTokenStringIsNeverWrittenToLog() {
        let line = WebLoginController.describeScriptArgs("ExecuteClient", [token])
        XCTAssertEqual(line, "[string(len=42)]")
        XCTAssertFalse(line.contains(token))
    }

    func testShortStringIsAlsoOnlyDescribedByShape() {
        let line = WebLoginController.describeScriptArgs("LauncherHidden", ["hello"])
        XCTAssertEqual(line, "[string(len=5)]")
    }

    func testUnlistedCallbackHidesNumbersAndBooleans() {
        let line = WebLoginController.describeScriptArgs(
            "LauncherHidden", [NSNumber(value: 7), NSNumber(value: true)]
        )
        XCTAssertEqual(line, "[number, bool]")
    }

    func testAllowlistedSettingCallbackShowsNumbersAndBooleans() {
        let line = WebLoginController.describeScriptArgs(
            "SetCloseButtonMode", [NSNumber(value: 7), NSNumber(value: false)]
        )
        XCTAssertEqual(line, "[7, false]")
    }

    func testAllowlistedSettingCallbackStillHidesStrings() {
        let line = WebLoginController.describeScriptArgs("SetTheme", [token, NSNumber(value: 1)])
        XCTAssertEqual(line, "[string(len=42), 1]")
        XCTAssertFalse(line.contains(token))
    }

    func testObjectShowsKeyNamesButNoValues() {
        let line = WebLoginController.describeScriptArgs("ExecuteClient", [["token": token]])
        XCTAssertEqual(line, "[object(keys=1: token)]")
        XCTAssertFalse(line.contains(token))
    }

    func testUnsafeKeyNameIsRedacted() {
        let line = WebLoginController.describeScriptArgs("ExecuteClient", [[token: "x"]])
        XCTAssertEqual(line, "[object(keys=1: <redacted-key>)]")
        XCTAssertFalse(line.contains(token))
    }

    func testArrayShowsLengthOnly() {
        let line = WebLoginController.describeScriptArgs("ExecuteClient", [[token, token]])
        XCTAssertEqual(line, "[array(len=2)]")
    }

    func testKeyNameSafetyRules() {
        XCTAssertTrue(WebLoginController.isSafeKeyName("token_1"))
        XCTAssertFalse(WebLoginController.isSafeKeyName(""))
        XCTAssertFalse(WebLoginController.isSafeKeyName("a b"))
        XCTAssertFalse(WebLoginController.isSafeKeyName(String(repeating: "a", count: 33)))
    }
}
