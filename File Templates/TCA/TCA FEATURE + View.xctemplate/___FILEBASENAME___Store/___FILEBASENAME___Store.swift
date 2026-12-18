//___FILEHEADER___
// TCA template created by Jael Ruvalcaba.

import ComposableArchitecture

enum ___FILEBASENAMEASIDENTIFIER___ {
    static func make() -> StoreOf<___VARIABLE_productName:identifier___Feature> {
        Store(
            initialState: ___VARIABLE_productName:identifier___Feature.State()
        ) {
            ___VARIABLE_productName:identifier___Feature()
        }
    }
}
