const oneToNine = [
  "zero",
  "one",
  "two",
  "three",
  "four",
  "five",
  "six",
  "seven",
  "eight",
  "nine",
];

const tenToNineteen = [
  "ten",
  "eleven",
  "twelve",
  "thirteen",
  "fourteen",
  "fifteen",
  "sixteen",
  "seventeen",
  "eighteen",
  "nineteen",
];

const twentyToNinety = [
  "twenty",
  "thirty",
  "forty",
  "fifty",
  "sixty",
  "seventy",
  "eighty",
  "ninety",
];

String numToWord(int n) {
  if (n == 0) {
    return oneToNine[0];
  }

  int millions = n ~/ 1000000;
  int thousands = (n % 1000000) ~/ 1000;
  int hundreds = n % 1000;

  String res = "";
  if (millions > 0) {
    res += ("${helperThreeDigit(millions)} million ");
  }
  if (thousands > 0) {
    res += ("${helperThreeDigit(thousands)} thousand ");
  }
  if (hundreds > 0) {
    res += (helperThreeDigit(hundreds));
  }

  return res.trim();
}

String helperThreeDigit(int n) {
  int hundred = n ~/ 100;
  int rem = n % 100;
  String result = "";
  if (hundred != 0) {
    result = "${oneToNine[hundred]} hundred";
  }

  if (rem != 0) {
    if (hundred == 0) {
      result += " ";
    }
    result += helperTwoDigit(rem);
  }

  return result;
}

String helperTwoDigit(int n) {
  if (n < 10) {
    return oneToNine[n];
  }
  if (n < 20) {
    return tenToNineteen[n - 10];
  }
  int ten = n ~/ 10;
  int digit = n % 10;
  return twentyToNinety[ten - 2] + (digit != 0 ? " ${oneToNine[digit]}" : "");
}

void main() {
  List<int> nums = [0, 6, 42, 123, 900, 8379, 1234567, 1000000, 999999999];
  for (var num in nums) {
    print('$num - ${numToWord(num)}');
  }
}
