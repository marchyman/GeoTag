import ImageData
import SwiftUI
import UDF

struct ImageInspectorForm: View {
    var image: ImageData

    var body: some View {
        Form {
            Section("Date and Time") {
                DateTimeSectionView(image: image)
            }
            Section("Location (Coordinates)") {
                LatLonSectionView(image: image)
            }
            Section("Location (City/State/Country)") {
                CityStateSectionView(image: image)
            }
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
