// Sum Function Implementation
int sum(int s, int t) {
  return s + t;
}

// Factorial Function Implementation
int factorial(int number) {
  if ((number == 0) || (number == 1)) {
    return 1;
  } else {
    return number * factorial(number - 1);
  }
}

// IsPrime Function
bool isPrime(int l) {
  if (l <= 1) return false;
  for (int i = 2; i < l; i++) {
    if (l % i == 0) {
      return false;
    }
  }
  return true;
}

void main() {
  var a = 5;
  var b = 6;
  print(a);
  print(b);
  print("a=$a , b=$b");
  final c = DateTime.now();
  print("$c");
  const d = "Sattar";
  print("$d");
  int e = 3;
  print(e);
  double f = 3.32;
  print(f);
  String g = "Sattar Sultan";
  print(g);
  bool h = true;
  print(h);
  bool i = false;
  print(i);
  /* If-Else Implementation
   if (e > f) {
   print("$e is greater than f");
  } else {
   print("$f is greater than $e");
  
  //For Loop Implementation
  for (int x = 1; x <= 3; x++) {
    print("Count:$x");
  }
  // Multiplication Table
  int z = 4;
  print("The multiplication table of $z is:");
  for (int j = 1; j <= 5; j++) {
    int prod = z * j;
    print("$z x $j = $prod");
  }

  // While Loop Implementations
  int k = 0;
  while (k < 3) {
    print("Count:$k");
    k++;
  }
  // Multiplication Table.
  int n = 5;
  print("The multiplication table of $n is:");
  int o = 1;
  while (o <= 5) {
    int product = n * o;
    print("$n x $o = $product");
    o++;
  }*/
  //Functions Implementation
  print("The sum of two numbers is ${sum(5, 5)}");
  // Factorial Function Implementation
  int u = 4;
  print("The factorial of the number $u is ${factorial(u)} ");
  // IsPrime Function Implementation
  int q = 4;
  if (isPrime(q)) {
    print("The number $q is prime");
  } else {
    print("The number $q is not prime number");
  }
}
