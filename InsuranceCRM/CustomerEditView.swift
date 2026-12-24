import SwiftUI

struct CustomerEditView: View {
    @EnvironmentObject var store: CRMStore
    @Environment(\.dismiss) var dismiss
    var customer: Customer?

    @State var name = ""
    @State var phone = ""
    @State var age = ""
    @State var gender = "男"
    @State var birthday: Date?
    @State var address = ""
    @State var idCard = ""
    @State var tagText = ""
    @State var tags: [String] = []
    @State var level = "普通"
    @State var status = "待跟进"
    @State var hasYiLianBao = false
    @State var remark = ""

    init(customer: Customer?) {
        self.customer = customer
        if let c = customer {
            _name = State(initialValue: c.name)
            _phone = State(initialValue: c.phone)
            _age = State(initialValue: c.age.map { "\($0)" } ?? "")
            _gender = State(initialValue: c.gender)
            _birthday = State(initialValue: c.birthday)
            _address = State(initialValue: c.address)
            _idCard = State(initialValue: c.idCard)
            _tags = State(initialValue: c.tags)
            _level = State(initialValue: c.level)
            _status = State(initialValue: c.status)
            _hasYiLianBao = State(initialValue: c.hasYiLianBao)
            _remark = State(initialValue: c.remark)
        }
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("基础信息") {
                    TextField("姓名", text: $name)
                    TextField("手机号", text: $phone)
                    TextField("年龄", text: $age)
                    Picker("性别", selection: $gender) {
                        Text("男").tag("男")
                        Text("女").tag("女")
                    }
                    DatePicker("生日", selection: $birthday ?? Date(), displayedComponents: .date)
                        .onChange(of: birthday ?? Date()) { birthday = $0 }
                    TextField("地址", text: $address)
                    TextField("身份证", text: $idCard)
                }
                Section("标签 & 分类") {
                    HStack {
                        TextField("新增标签", text: $tagText)
                        Button("添加") {
                            guard !tagText.isEmpty else { return }
                            tags.append(tagText)
                            tagText = ""
                        }
                    }
                    ForEach(tags, id: \.self) { t in
                        Text(t)
                    }
                    Picker("客户等级", selection: $level) {
                        Text("普通").tag("普通")
                        Text("重要").tag("重要")
                    }
                    Picker("状态", selection: $status) {
                        Text("待跟进").tag("待跟进")
                        Text("已成交").tag("已成交")
                        Text("放弃").tag("放弃")
                    }
                    Toggle("已购买益联保", isOn: $hasYiLianBao)
                }
                Section("备注") {
                    TextField("备注", text: $remark)
                }
            }
            .navigationTitle(customer == nil ? "新增客户" : "编辑客户")
            .toolbar {
                Button("保存") { save() }
                Button("取消") { dismiss() }
            }
        }
    }

    func save() {
        let ageInt = Int(age)
        if var c = customer {
            c.name = name
            c.phone = phone
            c.age = ageInt
            c.gender = gender
            c.birthday = birthday
            c.address = address
            c.idCard = idCard
            c.tags = tags
            c.level = level
            c.status = status
            c.hasYiLianBao = hasYiLianBao
            c.remark = remark
            if let idx = store.customers.firstIndex(where: { $0.id == c.id }) {
                store.customers[idx] = c
            }
        } else {
            let new = Customer(
                id: UUID(),
                name: name,
                phone: phone,
                age: ageInt,
                gender: gender,
                birthday: birthday,
                address: address,
                idCard: idCard,
                tags: tags,
                level: level,
                status: status,
                hasYiLianBao: hasYiLianBao,
                remark: remark,
                createTime: Date()
            )
            store.customers.append(new)
        }
        store.saveAll()
        dismiss()
    }
}
