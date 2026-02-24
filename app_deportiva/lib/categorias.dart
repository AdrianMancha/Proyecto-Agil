enum Categoria {
  a,
  b,
  c,
  d,
  e,
  empresarial,
  sabatina,
  dominical,
  femenil,
  infantil,
  juvenil,
}

extension CategoriaX on Categoria {
  String get label {
    switch (this) {
      case Categoria.a:
        return 'A';
      case Categoria.b:
        return 'B';
      case Categoria.c:
        return 'C';
      case Categoria.d:
        return 'D';
      case Categoria.e:
        return 'E';
      case Categoria.empresarial:
        return 'Empresarial';
      case Categoria.sabatina:
        return 'Sabatina';
      case Categoria.dominical:
        return 'Dominical';
      case Categoria.femenil:
        return 'Femenil';
      case Categoria.infantil:
        return 'Infantil';
      case Categoria.juvenil:
        return 'Juvenil';
    }
  }
}
