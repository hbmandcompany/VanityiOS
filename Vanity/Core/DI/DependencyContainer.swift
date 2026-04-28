//
//  DependencyContainer.swift
//  Vanity
//
//  Manual dependency injection root. Swap implementations in tests; Resolver can mirror this graph.
//

import Combine
import Foundation

@MainActor
final class DependencyContainer: ObservableObject {
    let auth: AuthService
    let cardano: CardanoService
    let dropbox: DropboxService
    let monday: MondayService
    let expensify: ExpensifyService
    let network: NetworkClient

    /// Feature ViewModels are lazy so Tab roots share one instance per app session.
    private(set) lazy var dashboardViewModel = DashboardViewModel(cardano: cardano)
    private(set) lazy var governanceViewModel = GovernanceViewModel(cardano: cardano)

    private var cancellables = Set<AnyCancellable>()

    init(
        network: NetworkClient? = nil,
        auth: AuthService? = nil,
        cardano: CardanoService? = nil,
        dropbox: DropboxService? = nil,
        monday: MondayService? = nil,
        expensify: ExpensifyService? = nil
    ) {
        let net = network ?? NetworkClient()
        self.network = net
        self.auth = auth ?? AuthService(networkClient: net)
        self.cardano = cardano ?? CardanoService(networkClient: net)
        self.dropbox = dropbox ?? DropboxService(networkClient: net)
        self.monday = monday ?? MondayService(networkClient: net)
        self.expensify = expensify ?? ExpensifyService(networkClient: net)

        self.auth.objectWillChange
            .sink { [weak self] in self?.objectWillChange.send() }
            .store(in: &cancellables)
    }
}
