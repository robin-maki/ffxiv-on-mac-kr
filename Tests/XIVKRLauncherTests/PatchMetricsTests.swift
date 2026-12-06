import XCTest
@testable import XIVKRLauncher

final class PatchMetricsTests: XCTestCase {
    func testSizeTextUsesDotDecimalAndUnitSuffix() {
        XCTAssertEqual(WebLoginController.patchSizeText(12_939_284), "12.34 MB")
        XCTAssertEqual(WebLoginController.patchSizeText(12_939_284, separator: ""), "12.34MB")
        XCTAssertEqual(WebLoginController.patchSizeText(1_610_612_736), "1.50 GB")
        XCTAssertEqual(WebLoginController.patchSizeText(2_048), "2.00 KB")
    }

    func testSizeTextZeroAndNegativeAreKilobytes() {
        XCTAssertEqual(WebLoginController.patchSizeText(0), "0.00 KB")
        XCTAssertEqual(WebLoginController.patchSizeText(0, separator: ""), "0.00KB")
        XCTAssertEqual(WebLoginController.patchSizeText(-5), "0.00 KB")
    }

    func testRemainingTimeFormatsHoursMinutesSeconds() {
        XCTAssertEqual(
            WebLoginController.patchRemainingTimeText(remainingBytes: 3_723 * 1_000, bytesPerSecond: 1_000),
            "01:02:03"
        )
    }

    func testRemainingTimeIsZeroWhenSpeedIsZero() {
        XCTAssertEqual(
            WebLoginController.patchRemainingTimeText(remainingBytes: 1_000_000, bytesPerSecond: 0),
            "00:00:00"
        )
    }

    func testRemainingTimeIsCappedAt99Hours59Minutes59Seconds() {
        XCTAssertEqual(
            WebLoginController.patchRemainingTimeText(remainingBytes: Int64(1e12), bytesPerSecond: 1),
            "99:59:59"
        )
    }
}
