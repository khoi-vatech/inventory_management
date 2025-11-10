enum MainNav {
  login,
  home,
  report,
  create,
  createItem,
  createStore,
  createUser;

  String get path => switch (this) {
    MainNav.login => '/login',
    MainNav.home => '/home',
    MainNav.report => '/report',
    MainNav.create => '/create',
    MainNav.createItem => '/create/item',
    MainNav.createStore => '/create/store',
    MainNav.createUser => '/create/user',
  };

  String get name => switch (this) {
    MainNav.login => 'Login',
    MainNav.home => 'Home',
    MainNav.report => 'Report',
    MainNav.create => 'Create Data',
    MainNav.createItem => 'Hàng hoá (Item)',
    MainNav.createStore => 'Cửa hàng (Store)',
    MainNav.createUser => 'Người dùng (User)',
  };

  int get bodyIndex {
    Map<MainNav, int> indexMap = {
      MainNav.home: -1,
      MainNav.login: -1,
      MainNav.report: 0,
      MainNav.create: -1,
      MainNav.createItem: 1,
      MainNav.createStore: 2,
      MainNav.createUser: 3,
    };
    return indexMap[this] ?? -1;
  }

  static MainNav fromPath(String path) {
    return MainNav.values.firstWhere(
      (nav) => nav.path.startsWith(path),
      orElse: () => MainNav.login,
    );
  }
}

enum DialogNav {
  ok,
  confirm,
  comparing;

  String get path => switch (this) {
    DialogNav.ok => '/ok-dialog',
    DialogNav.confirm => '/confirm-dialog',
    DialogNav.comparing => '/comparing-dialog',
  };
}

enum ViewMode {
  detailed,
  summarriedByItem,
  summarriedByRegion;

  String get name => switch (this) {
    ViewMode.summarriedByItem => 'Sum by Item',
    ViewMode.summarriedByRegion => 'Sum by Region',
    ViewMode.detailed => 'Detailed',
  };
}

enum SamplingMode {
  byRegion,
  byItem;

  String get name => switch (this) {
    SamplingMode.byItem => 'By Item',
    SamplingMode.byRegion => 'By Region',
  };
}

enum PopupMenuOption {
  exportCsv,
  exportReport,
  exportDiscrepancyReport,
  exportPdf;

  String get name => switch (this) {
    PopupMenuOption.exportCsv => 'Export CSV',
    PopupMenuOption.exportReport => 'Export Report',
    PopupMenuOption.exportDiscrepancyReport => 'Export Discrepancy Report',
    PopupMenuOption.exportPdf => 'Export PDF',
  };
}

enum PageDirection { next, prev }
