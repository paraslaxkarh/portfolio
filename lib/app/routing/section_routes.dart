/// Navigation sections for PARAS.EXE.
enum PortfolioSection {
  awakening(0, '00', 'AWAKENING'),
  mind(1, '01', 'ENTER MY MIND'),
  dna(2, '02', 'ENGINEERING DNA'),
  products(3, '03', 'PRODUCTS'),
  evolution(4, '04', 'EVOLUTION'),
  philosophy(5, '05', 'HOW I THINK'),
  nextChapter(6, '06', 'NEXT CHAPTER');

  const PortfolioSection(this.sectionIndex, this.code, this.label);

  final int sectionIndex;
  final String code;
  final String label;
}
