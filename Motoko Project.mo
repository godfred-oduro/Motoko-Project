import Debug "mo:base/Debug";
import Nat "mo:base/Nat";
import Float "mo:base/Float";
import Array "mo:base/Array";
import Time "mo:base/Time";

persistent actor project1 {
    transient let greeting = "Hello world";
    transient let number : Nat = 5;
    Debug.print(greeting);
    Debug.print(debug_show(number));
//Details
    type StudentDetails = {
        id : Nat;
        name : Text;
        course : Text;
    };

    transient let student1 : StudentDetails = {
        id = 123456;
        name = "Godfred";
        course = "CS2";
    };
    Debug.print(Nat.toText(student1.id) # student1.name # student1.course);

    // FUNCTIONS
    func addnum(x : Nat, y : Nat) : Nat {
        return (x + y);
    };

    // Make a private function do all the work and later call in a public function
    public func addTwoNumbers(x : Nat, y : Nat) : async Nat {
        addnum(x, y);
    };

    // Decentralised banking
    var balance : Float = 100;

    type Transaction = {
        id : Nat;
        message : Text;
        timeStamp : Time.Time;
    };

    var transactions : [Transaction] = [];
    var transactionId : Nat = 0;

    func recordTransactions(message : Text) {
        let transaction : Transaction = {
            id = transactionId;
            message = message;
            timeStamp = Time.now();
        };
        transactions := Array.append(transactions, [transaction]);
        transactionId += 1;
    };

    public func checkBalance() : async Text {
        let message = "Your balance is" # Float.toText(balance);
        recordTransactions(message);
        return message;
    };

    public func topUp(amount : Float) : async Text {
        balance := balance + amount;
        let message = "You deposited:" # Float.toText(amount);
        recordTransactions(message);
        return message;
    };

    public func withdrawBalance(amount : Float) : async Text {
        if (amount > balance) {
            return "You are a broke boy";
        };
        balance := balance - amount;
        let message = "You withdrew:" # Float.toText(amount);
        recordTransactions(message);
        return message;
    };

    public func getTransactions() : async [Transaction] {
        return transactions;
    };
};