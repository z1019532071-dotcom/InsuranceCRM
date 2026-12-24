import SwiftUI

struct ContentView: View {
    @EnvironmentObject var store: CRMStore
    @State var showAdd = false
    @State var search = ""

    var filter: [Customer] {
        if search.isEmpty { return store.customers }
        return store.customers.filter {
            $0.name.localizedCaseInsensitiveContains(search)
            || $0.phone.contains(search)
        }
    }

    var body: some View {
        NavigationStack {
            List(filter) { c in
                NavigationLink {
                    CustomerDetailView(customer: c)
                } label: {
                    VStack(alignment: .leading) {
                        Text(c.name).font(.headline)
                        Text(c.phone).font(.subheadline).foregroundColor(.secondary)
                    }
                }
            }
            .navigationTitle("客户名单")
            .searchable(text: $search)
            .toolbar {
                Button("新增客户") { showAdd = true }
            }
            .sheet(isPresented: $showAdd) {
                CustomerEditView(customer: nil)
            }
        }
    }
}
