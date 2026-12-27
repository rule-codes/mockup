import Picture
import Titling

extension Mockup.Editor {
    struct Setting: Hashable {
        let rows: [Titling.Transcript.Row]
        let length: Cardinal
    }
}
