String mapToYahooSymbol(String symbol) {
  switch (symbol.toUpperCase()) {
    case 'GOLDBEES':
      return 'GOLDBEES.NS';
    case 'TATASILVER':
      return 'TATASILVER.NS';
    default:
      return '$symbol.NS';
  }
}
