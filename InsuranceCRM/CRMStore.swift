import Foundation

class CRMStore: ObservableObject {
    @Published var customers: [Customer] = []
    @Published var followUps: [FollowUp] = []
    @Published var products: [ProductRecord] = []

    private let cKey = "crm_customers"
    private let fKey = "crm_followups"
    private let pKey = "crm_products"

    init() {
        loadAll()
    }

    func saveAll() {
        save(customers, key: cKey)
        save(followUps, key: fKey)
        save(products, key: pKey)
    }

    func loadAll() {
        customers = load([Customer].self, key: cKey) ?? []
        followUps = load([FollowUp].self, key: fKey) ?? []
        products = load([ProductRecord].self, key: pKey) ?? []
    }

    private func save<T: Codable>(_ item: T, key: String) {
        guard let d = try? JSONEncoder().encode(item) else { return }
        UserDefaults.standard.set(d, forKey: key)
    }

    private func load<T: Codable>(_ t: T.Type, key: String) -> T? {
        guard let d = UserDefaults.standard.data(forKey: key) else { return nil }
        return try? JSONDecoder().decode(t, from: d)
    }
}
