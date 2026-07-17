enum GarmentCategory {
  top,
  bottom,
  dress,
  outerwear,
  shoe,
  accessory,
  jewelry,
  bag;

  String get label {
    switch (this) {
      case GarmentCategory.top: return 'Top';
      case GarmentCategory.bottom: return 'Bottom';
      case GarmentCategory.dress: return 'Dress';
      case GarmentCategory.outerwear: return 'Outerwear';
      case GarmentCategory.shoe: return 'Shoes';
      case GarmentCategory.accessory: return 'Accessory';
      case GarmentCategory.jewelry: return 'Jewelry';
      case GarmentCategory.bag: return 'Bag';
    }
  }
}

enum OccasionType {
  casual,
  formal,
  sport,
  party,
  work,
  sleep,
  ethnic;

  String get label {
    switch (this) {
      case OccasionType.casual: return 'Casual';
      case OccasionType.formal: return 'Formal';
      case OccasionType.sport: return 'Sport';
      case OccasionType.party: return 'Party';
      case OccasionType.work: return 'Work';
      case OccasionType.sleep: return 'Sleep';
      case OccasionType.ethnic: return 'Ethnic';
    }
  }
}

enum SeasonType {
  summer,
  winter,
  spring,
  autumn,
  all;

  String get label {
    switch (this) {
      case SeasonType.summer: return 'Summer';
      case SeasonType.winter: return 'Winter';
      case SeasonType.spring: return 'Spring';
      case SeasonType.autumn: return 'Autumn';
      case SeasonType.all: return 'All Seasons';
    }
  }
}

enum MoodType {
  professional,
  casual,
  bold,
  cozy,
  party,
  minimal;

  String get label {
    switch (this) {
      case MoodType.professional: return 'Professional';
      case MoodType.casual: return 'Casual';
      case MoodType.bold: return 'Bold';
      case MoodType.cozy: return 'Cozy';
      case MoodType.party: return 'Party';
      case MoodType.minimal: return 'Minimal';
    }
  }
}

enum RelationshipType {
  self,
  child,
  partner,
  other;

  String get label {
    switch (this) {
      case RelationshipType.self: return 'Self';
      case RelationshipType.child: return 'Child';
      case RelationshipType.partner: return 'Partner';
      case RelationshipType.other: return 'Other';
    }
  }
}

enum LaundryStatus {
  clean,
  dirty,
  washing,
  ironing;

  String get label {
    switch (this) {
      case LaundryStatus.clean: return 'Clean';
      case LaundryStatus.dirty: return 'Dirty';
      case LaundryStatus.washing: return 'Washing';
      case LaundryStatus.ironing: return 'Ironing';
    }
  }
}

enum AlertType {
  unused,
  growth,
  laundry,
  lendReturn,
  handMeDown,
  expiry,
  sale,
  ootd;

  String get label {
    switch (this) {
      case AlertType.unused: return 'Unused';
      case AlertType.growth: return 'Growth';
      case AlertType.laundry: return 'Laundry';
      case AlertType.lendReturn: return 'Lend/Return';
      case AlertType.handMeDown: return 'Hand-me-down';
      case AlertType.expiry: return 'Expiry';
      case AlertType.sale: return 'Sale';
      case AlertType.ootd: return 'OOTD';
    }
  }
}
