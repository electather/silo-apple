#if os(tvOS)
import XCTest
@testable import Silo

final class TVPlayerOverlayFocusPolicyTests: XCTestCase {
    /// A swipe only reaches a row in the native focus graph.
    func testIdleTimelineLetsTransportHoldFocus() {
        let policy = TVPlayerOverlayFocusPolicy(
            isTimelineFocused: true,
            isTimelineScrubbing: false,
            isScrubbing: false
        )
        XCTAssertTrue(policy.transportMayHoldFocus)
    }

    /// A drifting swipe must not leave the timeline and end the seek.
    func testScrubKeepsTransportOutOfFocus() {
        let timelineScrub = TVPlayerOverlayFocusPolicy(
            isTimelineFocused: true,
            isTimelineScrubbing: true,
            isScrubbing: true
        )
        XCTAssertFalse(timelineScrub.transportMayHoldFocus)

        let skipFromTimeline = TVPlayerOverlayFocusPolicy(
            isTimelineFocused: true,
            isTimelineScrubbing: false,
            isScrubbing: true
        )
        XCTAssertFalse(skipFromTimeline.transportMayHoldFocus)
    }

    /// The row's own skip buttons set `isScrubbing` too.
    func testSkipFromTransportKeepsTransportFocusable() {
        let policy = TVPlayerOverlayFocusPolicy(
            isTimelineFocused: false,
            isTimelineScrubbing: false,
            isScrubbing: true
        )
        XCTAssertTrue(policy.transportMayHoldFocus)
    }
}
#endif
