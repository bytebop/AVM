double allowableBloodLossMl({
  required double ebvMl,
  required double hbStart,
  required double hbTarget,
}) {
  if (hbStart <= 0) return 0;
  if (hbTarget >= hbStart) return 0;
  return ebvMl * ((hbStart - hbTarget) / hbStart);
}