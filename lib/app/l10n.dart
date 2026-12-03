class S {
  const S(this.rw);
  final bool rw;

  static const en = S(false);
  static const rwa = S(true);

  String get app => 'Guhuza';
  String get splashLine =>
      rw ? 'Twifatanye. Twishyure hamwe.' : 'Pool together. Pay wholesale.';
  String get splashPool => rw ? 'Sanga' : 'Pool';
  String get splashPay => rw ? 'Ishyura' : 'Pay';
  String get splashPickup => rw ? 'Akusanyirizo' : 'Pickup';
  String get onHeroNeighbours =>
      rw ? 'Abaturanyi 18 bari muri iyi dilu' : '18 neighbours in this dilu';
  String get onHeroUnlockLine => rw
      ? 'Ugeze ku mubare ntarengwa. Ikiranguzo kirafunga kuri bose.'
      : 'Hit the minimum. The bulk price locks for everyone.';
  String get onHeroPayExact => rw ? 'Wishyura amafaranga nyayo' : 'You pay exactly';
  String get onHeroTicked => rw ? 'Uracyurwa ku gace ko gufata' : 'Ticked off at pickup';
  String get onHeroRetail => rw ? 'Buryose RWF 28,000' : 'Retail RWF 28,000';
  String get onHeroBags =>
      rw ? 'Imifuka 2 · Akusanyirizo rya Nyamirambo' : '2 bags · Nyamirambo market gate';
  String get joined => rw ? 'Wajyemo' : 'Joined';
  String get saved => rw ? 'Byakijijwe' : 'Saved';
  String neighbours(int n) => rw ? 'abaturanyi $n' : '$n neighbours';
  String get on1Kicker => rw ? '1 kuri 3  ·  Sanga' : '1 of 3  ·  Pool';
  String get on1Title =>
      rw ? 'Abaturanyi bashyiramo icyo bakeneye.' : 'Neighbours add what they need.';
  String get on1Body => rw
      ? 'Buri wese yemeza umubare. Umurongo uhora uhagaze ukwerekana aho dilu rigeze. Nta nushyura ubu.'
      : 'Everyone commits a quantity. The live bar shows how close the group is to wholesale. Nobody pays yet.';
  String get on2Kicker => rw ? '2 kuri 3  ·  Fungura' : '2 of 3  ·  Unlock';
  String get on2Title => rw ? 'Ikiranguzo kirafunguka.' : 'Hit the minimum. Unlock the bulk price.';
  String get on2Body => rw
      ? "Niba itsinda rigeze ku mubare mbere y'igihe, dilu rirafunga kuri bose. Ntirigera, rirahagarara. Nta nishyura."
      : 'If the group reaches the number before the deadline, the deal locks for everyone. Miss it, and it cancels. Nobody is charged.';
  String get on3Kicker => rw ? '3 kuri 3  ·  Ishyura' : '3 of 3  ·  Pay & pickup';
  String get on3Title =>
      rw ? 'Ishyura amafaranga nyayo. Fata ibicuruzwa mu gace kawe.' : 'Pay the exact francs. Collect in your quartier.';
  String get on3Body => rw
      ? 'Ubona icyo ushaka kwishyura. Umuyobozi aragukura ku rutonde. Ni ko Guhuza ikora.'
      : 'You see what you owe. The organiser ticks you off at the pickup point. That is the whole system.';
  String get next => rw ? 'Komeza' : 'Next';
  String get getStarted => rw ? 'Tangira' : 'Get started';
  String get haveAccount => rw ? 'Mfite konti' : 'I already have an account';
  String get helloDot => rw ? 'Muraho.' : 'Hello.';
  String get loginBody => rw
      ? 'Injira kugira ngo ujye mu dilu, cyangwa utangire iryawe.'
      : 'Sign in to join a deal or start one for your street.';
  String get email => rw ? 'Imeri' : 'Email';
  String get password => rw ? "Ijambo ry'ibanga" : 'Password';
  String get forgot => rw ? "Wibagiwe ijambo ry'ibanga?" : 'Forgot password?';
  String get logIn => rw ? 'Injira' : 'Log in';
  String get createAccount => rw ? 'Fungura konti' : 'Create an account';
  String get signupTitle => rw ? 'Iyandikishe mu itsinda.' : 'Create your place in the pool.';
  String get fullName => rw ? 'Amazina yose' : 'Full name';
  String get quartier => rw ? 'Akagari' : 'Quartier';
  String get minChars => rw ? 'Byibuze inyuguti 8' : 'At least 8 characters';
  String get create => rw ? 'Fungura konti' : 'Create account';
  String hello(String name) => rw ? 'Muraho, $name' : 'Hello, $name';
  String get closing => rw ? 'Irihagarara vuba' : 'Closing';
  String get nearYou => rw ? 'Hafi yawe' : 'Near you';
  String get seeAll => rw ? 'Reba byose' : 'See all';
  String get liveDilus => rw ? 'Dilu ziriho' : 'Live dilus';
  String get tapProduct => rw ? 'Kanda ku gicuruzwa' : 'Tap a product to open it';
  String get home => rw ? 'Ahabanza' : 'Home';
  String get dilus => 'Dilus';
  String get mine => rw ? 'Zanjye' : 'Mine';
  String get you => rw ? 'Wowe' : 'You';
  String get myDilus => rw ? 'Dilu zanjye' : 'My dilus';
  String get myDilusSub =>
      rw ? 'Ibyo wateguye cyangwa wajyemo' : 'Everything you organised or joined';
  String get settings => rw ? 'Igenamiterere' : 'Settings';
  String get language => rw ? 'Ururimi' : 'Language';
  String get theme => rw ? 'Isura' : 'Theme';
  String get changePassword => rw ? "Hindura ijambo ry'ibanga" : 'Change password';
  String get logOut => rw ? 'Sohoka' : 'Log out';
  String get leaveTitle => rw ? 'Sohoka muri Guhuza?' : 'Leave Guhuza?';
  String get leaveBody => rw
      ? 'Uzosaba kwongera kwinjira kugira ngo usange dilu.'
      : 'You will need to sign in again to join or organise a deal.';
  String get stay => rw ? 'Guma' : 'Stay signed in';
  String get startDeal => rw ? 'Tangiza dilu' : 'Start a deal';
  String get startDealBody => rw
      ? "Shyiraho igiciro cy'ikiranguzo n'umubare ntarengwa. Abaturanyi barinjira kugeza rifunze."
      : 'Set the wholesale price and the minimum. Neighbours join until it locks.';
  String get product => rw ? 'Igicuruzwa' : 'Product';
  String get wholesalePrice => rw ? "Igiciro cy'ikiranguzo (RWF)" : 'Wholesale price (RWF)';
  String get retailPrice => rw ? 'Igiciro cya buryose (RWF)' : 'Retail price (RWF)';
  String get minQty => rw ? 'Umubare ntarengwa' : 'Minimum quantity';
  String get unitLabel => rw ? 'Igipimo' : 'Unit';
  String get pickupPoint => rw ? 'Ahantu ho gufata' : 'Pickup point';
  String get publish => rw ? 'Tangaza dilu' : 'Publish deal';
  String get wholesale => rw ? 'IKIRANGUZO' : 'WHOLESALE';
  String get retail => rw ? 'BURYOSE' : 'RETAIL';
  String get commit => rw ? 'Emeza' : 'Commit';
  String get organiser => rw ? 'Utegura' : 'Organiser';
  String get joining => rw ? 'Ujyamo' : 'Joining';
  String get organising => rw ? 'Uri gutegura' : 'You are organising';
  String get pickup => rw ? 'Akusanyirizo' : 'Pickup';
  String get notifications => rw ? 'Amatangazo' : 'Notifications';
  String get paid => rw ? 'Yarishyuye' : 'Paid';
  String get waiting => rw ? 'Ategereje' : 'Waiting';
  String get collected => rw ? 'Byakusanyijwe' : 'Collected';
  String get openPickup => rw ? 'Fungura urutonde rwo gufata' : 'Open pickup checklist';
  String get notifyAll => rw ? 'Menyesha bose' : 'Notify everyone';
  String get locked => rw ? 'Dilu irafunze' : 'Deal locked';
  String get cancelled => rw ? 'Dilu yahagaritswe' : 'Deal cancelled';
  String get almost => rw ? 'Hafi' : 'Almost there';
  String get emptyDeals => rw ? 'Nta dilu iri hafi.' : 'No live dilus near you yet.';
  String get emptyActivity => rw ? 'Nta dilu ufite.' : 'You have not joined or organised a dilu yet.';
  String get retry => rw ? 'Ongera ugerageze' : 'Try again';
  String get loading => rw ? 'Turategereza…' : 'Loading…';
  String get invalidEmail => rw ? 'Andika imeri nyayo.' : 'Enter a valid email.';
  String get invalidPassword => rw ? "Ijambo ry'ibanga rigomba kuba ririmo inyuguti 8." : 'Password must be at least 8 characters.';
  String get requiredField => rw ? 'Iki kazu kirakenewe.' : 'This field is required.';
  String get currentPassword => rw ? "Ijambo ry'ibanga rigezweho" : 'Current password';
  String get newPassword => rw ? "Ijambo ry'ibanga rishya" : 'New password';
  String get confirmPassword => rw ? 'Emeza ijambo rishya' : 'Confirm new password';
  String get savePassword => rw ? "Bika ijambo ry'ibanga" : 'Save password';
  String get passwordMismatch => rw ? 'Amagambo ntabwo ahuye.' : 'Passwords do not match.';
  String get bagsLeft => rw ? 'isigaye kugira ngo ikiranguzo gifunge' : 'left to unlock wholesale';
  String get ifYouTake => rw ? 'Niba ufata' : 'If you take';
  String get youPay => rw ? 'wishyura' : 'you pay';
  String get dealClosed => rw ? 'Iyi dilu irafunze cyangwa yarahagaritswe.' : 'This dilu is locked or cancelled.';
  String get deadlinePassed => rw ? 'Igihe cyarangiye. Dilu yahagaritswe.' : 'The deadline passed. The dilu cancelled.';
  String get qtyHint => rw ? 'Umubare' : 'Quantity';
  String get addPhoto => rw ? 'Ongeraho ifoto' : 'Add photo';
  String get profile => rw ? 'Umwirondoro' : 'You';
  String get live => rw ? 'ziriho' : 'live';
  String get needsYou => rw ? 'Bikwiriye uyu munsi' : 'Needs you today';
  String get unitBags => rw ? 'imifuka' : 'bags';
}
