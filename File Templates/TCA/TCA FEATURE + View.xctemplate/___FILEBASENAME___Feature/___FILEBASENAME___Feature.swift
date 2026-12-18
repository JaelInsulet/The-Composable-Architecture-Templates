//___FILEHEADER___
// TCA template created by Jael Ruvalcaba.

import ComposableArchitecture

@Reducer
struct ___FILEBASENAMEASIDENTIFIER___ {

    @ObservableState
    struct State: Equatable {
        var count = 0
    }

    enum Action: Equatable {
        case increment
    }

    var body: some ReducerOf<Self> {
        Reduce { state, action in
            switch action {
            case .increment:
                state.count += 1
                return .none
            }
        }
    }
}
