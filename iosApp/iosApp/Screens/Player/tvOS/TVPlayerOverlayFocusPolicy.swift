#if os(tvOS)
/// The tvOS player overlay's focus rules, kept pure for tests.
struct TVPlayerOverlayFocusPolicy {
    var isTimelineFocused: Bool
    /// The modal scrub that Select on the puck starts.
    var isTimelineScrubbing: Bool
    /// `PlayerViewModel.isScrubbing`: also true while a skip's seek waits.
    var isScrubbing: Bool

    var transportMayHoldFocus: Bool {
        !(isTimelineFocused && isScrubbing) && !isTimelineScrubbing
    }
}
#endif
