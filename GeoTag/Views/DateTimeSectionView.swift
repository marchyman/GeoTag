import ImageData
import Metadata
import SwiftUI
import UDF

struct DateTimeSectionView: View {
    @Environment(GeoTagStore.self) var store

    var image: ImageData

    @State private var oldDate = Date()
    @State private var newDate = Date()
    @State private var sameDateToggle = false

    @FocusState private var isFocused: Bool

    var body: some View {
        VStack {
            DatePicker(
                "Old Date/Time:", selection: $oldDate,
                displayedComponents: .init(rawValue: 1_234_521_450_295_224_572)
            )
            .disabled(true)
            .padding([.horizontal, .bottom])

            DatePicker(
                "New Date/Time:", selection: $newDate,
                displayedComponents: .init(rawValue: 1_234_521_450_295_224_572)
            )
            .focused($isFocused)
            .padding([.horizontal, .bottom])
            .help("""
                Set selected images to either this time or the difference \
                between this time and the Old Date/Time depending upon the \
                value of "Apply new date to all selected images" toggle.
                """
            )

            Toggle("Apply new date to all selected images:",
                   isOn: $sameDateToggle)
                .padding([.bottom, .horizontal])
                .help("""
                Select how to apply New Date/Time when multiple images \
                are selected. When not checked the difference between the Old \
                Date/Time and the New Date/Time is applied to each selected \
                image.  When checked the New Date/Time is applied to each \
                selected image.
                """)
        }
        .onChange(of: newDate) {
            if oldDate != newDate {
                let adjustment = newDate.timeIntervalSince1970 -
                                 oldDate.timeIntervalSince1970
                store.send(.newTimestamp(newDate, adjustment, sameDateToggle))
            }
        }
        .onChange(of: sameDateToggle) {
            store.send(.newTimestamp(newDate, 0, sameDateToggle))
            // restore original date when toggle transitions to off
            if !sameDateToggle {
                newDate = oldDate
            }
        }
        .onChange(of: isFocused) {
            store.send(.textfieldFocusChanged(isFocused), undoable: false)
        }
        .task(id: image) {
            if let original = image.original {
                oldDate = original.date(timeZone: store.timeZone)
            } else {
                oldDate = image.metadata.date(timeZone: store.timeZone)
            }
            newDate = oldDate
        }
    }
}

 #Preview {
     Text("""
        Look at **ImageInspectorView**
        to see a preview of this sub-view
        """)
         .multilineTextAlignment(.leading)
     .padding()

 }
