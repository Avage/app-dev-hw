int sumNested(dynamic obj) {
  switch (obj) {
    case int n:
      return n;
    case double d:
      return d.floor();
    case String s:
      return s.codeUnits.fold(0, (sum, i) => sum + i);
    case List l:
      return l.fold(0, (sum, i) => sum + sumNested(i));
    case Map m:
      return m.values.fold(0, (sum, i) => sum + sumNested(i));
    case (var a, var b):
      return sumNested(a) + sumNested(b);
    case (first: var a, second: var b):
      return sumNested(a) + sumNested(b);
    default:
      return 0;
  }
}

void main() {
  const d = [
    1,
    [2, 3, 4],
    {
      'a': 5,
      'b': ["ab", 7],
    },
    (first: 8, second: "c"),
    {
      'c': (first: 10, second: ["xy", 12]),
    },
    "z",
    13.5,
    [
      14,
      {'d': 15, 'e': (first: "p", second: 17)},
    ],
  ];

  print(sumNested(d));
}
