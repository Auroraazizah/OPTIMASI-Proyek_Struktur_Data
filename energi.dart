class EnergiBiologis{
  final Map<int, int> _iramaSirkadian = {};

  EnergiBiologis(){
    _inisialisasiRitmeSirkadian();
  }

void _inisialisasiRitmeSirkadian(){
  for(int jam = 7; jam <= 11; jam++){
    _iramaSirkadian[jam] = 4;
  }

  _iramaSirkadian[12] = 3;
  _iramaSirkadian[13] = 2;
  _iramaSirkadian[14] = 2;

  for(int jam = 15; jam <= 18; jam++){
    _iramaSirkadian[jam] = 3;
  }

  for(int jam = 19; jam <= 23; jam++){
    _iramaSirkadian[jam] = 2;
  }

  for(int jam = 0; jam <= 6; jam++){
    _iramaSirkadian[jam] = 1;
  }
}

int HitungEnergiSaatIni(){
  int jamSekarang = DateTime.now().hour;
  return _iramaSirkadian[jamSekarang] ?? 3;
}
}