class Customer {
    let name: String
    init(name: String) { self.name = name }
}

class Receipt {
    var lines: [String] = []
    func add(_ line: String) { lines.append(line) }
}

class Order {
    let total: Int
    let customer: Customer     // passed in
    let receipt = Receipt()    // created here

    init(total: Int, customer: Customer) {
        self.total = total
        self.customer = customer
    }
    func deliveryFee() -> Int { 3 }
    func checkout() -> String {
        let amount = total + deliveryFee()
        receipt.add("Paid £\(amount)")
        return "\(customer.name) pays £\(amount)"
    }
}

class ExpressOrder: Order {
    override func deliveryFee() -> Int { 7 }
}

let sam = Customer(name: "Sam")
var first: Order? = Order(total: 20, customer: sam)
let second = ExpressOrder(total: 15, customer: sam)

print(first!.checkout())
print(second.checkout())

first = nil
print(sam.name)
