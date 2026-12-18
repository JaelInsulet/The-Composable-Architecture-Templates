//___FILEHEADER___
// TCA template created by Jael Ruvalcaba.

import ComposableArchitecture

@Reducer
struct ___FILEBASENAMEASIDENTIFIER___ {

    @ObservableState
    struct State: Equatable {
        var child = ___VARIABLE_productName:identifier___ChildFeature.State()
    }

    enum Action: Equatable {
        case child(___VARIABLE_productName:identifier___ChildFeature.Action)
    }

    var body: some ReducerOf<Self> {
        Scope(state: \.child, action: \.child) {
            ___VARIABLE_productName:identifier___ChildFeature()
        }

        Reduce { state, action in
            switch action {
            case .child:
                return .none
            }
        }
    }
}
