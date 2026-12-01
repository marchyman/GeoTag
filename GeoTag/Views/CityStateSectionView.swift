import ImageData
import Metadata
import SwiftUI
import UDF

struct CityStateSectionView: View {
    @Environment(GeoTagStore.self) var store

    var image: ImageData

    var body: some View {
        VStack {
            LabeledContent("City:") {
                Text(image.metadata.city ?? "?")
                    .frame(width: 200, alignment: .leading)
            }

            LabeledContent("State:") {
                Text(image.metadata.state ?? "?")
                    .frame(width: 200, alignment: .leading)
            }

            LabeledContent("Country:") {
                Text(image.metadata.country ?? "?")
                    .frame(width: 200, alignment: .leading)
            }

            LabeledContent("Country Code:") {
                Text(image.metadata.countryCode ?? "?")
                    .frame(width: 200, alignment: .leading)
            }
        }
    }
}
