class BankAccount {
  static int counter = 1;
  late int id;
  double balance;
  BankAccount({required this.balance}) {
    id = counter++;
  }
  BankAccount.zero() :balance=0 {
  id = counter++;
  }
  void withdraw(double amount){
  if(balance>=amount){
  balance-=amount;
  }
  else{
  print('balance not enought');
  }
  }
  void deposit(double amount){
  balance+=amount;
  }
}
void main(){
  BankAccount b1=BankAccount(balance: 500);
  print(b1.balance);
  print(b1.id);
}
