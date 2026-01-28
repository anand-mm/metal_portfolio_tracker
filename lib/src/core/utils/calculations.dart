double calculateCurrentValue({required double quantity, required double ltp}) {
  return quantity * ltp;
}

double calculatePnL({required double quantity, required double avgPrice, required double ltp}) {
  return (ltp - avgPrice) * quantity;
}

double calculatePercentage({required double part, required double total}) {
  if (total == 0) return 0;
  return (part / total) * 100;
}
