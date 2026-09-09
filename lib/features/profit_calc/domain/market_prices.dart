enum WholesaleMarket { dambulla, pettah, keppetipola }

const Map<WholesaleMarket, double> marketPricePerKgLkr = <WholesaleMarket, double>{
  WholesaleMarket.dambulla: 140,
  WholesaleMarket.pettah: 155,
  WholesaleMarket.keppetipola: 132,
};

String marketLabel(WholesaleMarket market) {
  switch (market) {
    case WholesaleMarket.dambulla:
      return 'Dambulla';
    case WholesaleMarket.pettah:
      return 'Pettah';
    case WholesaleMarket.keppetipola:
      return 'Keppetipola';
  }
}
