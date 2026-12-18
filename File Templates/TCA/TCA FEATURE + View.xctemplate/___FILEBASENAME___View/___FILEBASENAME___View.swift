//___FILEHEADER___
// TCA template created by Jael Ruvalcaba.

import ComposableArchitecture
import SwiftUI

struct ___FILEBASENAMEASIDENTIFIER___: View {

    @Bindable var store: StoreOf<___VARIABLE_productName:identifier___Feature>

    var body: some View {
        VStack(spacing: 16) {
            Text("Count: \(store.count)")
                .font(.largeTitle)

            Button("Increment") {
                store.send(.increment)
            }
        }
        .padding()
    }
}

#Preview {
    ___FILEBASENAMEASIDENTIFIER___(
        store: Store(
            initialState: ___VARIABLE_productName:identifier___Feature.State()
        ) {
            ___VARIABLE_productName:identifier___Feature()
        }
    )
}
