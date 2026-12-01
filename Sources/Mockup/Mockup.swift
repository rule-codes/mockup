/// Drawn stand-ins for an interface: a window's chrome, a code editor, a pointer, a checkbox, a checklist and
/// a progress ring.
///
/// Each piece is a value that holds its structure and a `Style` that holds every decision of its look, and
/// each is drawn at a `Moment`, its progress values at one instant, by `Picture.init(_:at:)`. A piece keeps
/// no time: the caller's timeline makes the moments.
public enum Mockup {}
