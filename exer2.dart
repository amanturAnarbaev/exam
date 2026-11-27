
class Subscription {
  String name;
  int _visits;

  // Count sold subscriptions
  static int sold = 0;

  // Regular constructor
  Subscription(this.name) : _visits = 12 {
    sold++;
  }

  // Named constructor for trial subscription
  Subscription.trial(this.name) : _visits = 1 {
    sold++;
  }

  // Getter to see remaining visits
  int get visits => _visits;

  // Training method
  void training() {
    if (_visits > 0) {
      _visits--;
      print('$name came to training');
    } else {
      print('$name: Subscription has ended');
    }
  }

  // Print subscription information
  @override
  String toString() {
    return 'Name: $name, Visits left: $_visits';
  }
}

void main() {
  Subscription sub1 = Subscription('Amantur');
  Subscription sub2 = Subscription.trial('Ali');

  sub1.training();

  sub2.training();
  sub2.training();

  print(sub1);
  print(sub2);

  print('Subscriptions sold: ${Subscription.sold}');
}
