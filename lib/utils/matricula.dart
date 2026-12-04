
const Map<String, int> valoresLetras = {
  "A": 10,
  "B": 12,
  "C": 13,
  "D": 14,
  "E": 15,
  "F": 16,
  "G": 17,
  "H": 18,
  "I": 19,
  "J": 20,
  "K": 21,
  "L": 23,
  "M": 24,
  "N": 25,
  "O": 26,
  "P": 27,
  "Q": 28,
  "R": 29,
  "S": 30,
  "T": 31,
  "U": 32,
  "V": 34,
  "W": 35,
  "X": 36,
  "Y": 37,
  "Z": 38,
};

String limpiarMatricula(String texto) =>
    texto.trim().toUpperCase().split(" ").join();

int? calcularDigitoControl(String diezPrimeros) {
  if (diezPrimeros.length != 10) return null;

  var suma = 0;
  var peso = 1;
  for (var i = 0; i < 10; i++) {
    final caracter = diezPrimeros[i];
    final valor = i < 4 ? valoresLetras[caracter] : int.tryParse(caracter);
    if (valor == null) return null;
    suma += valor * peso;
    peso *= 2;
  }

  final resto = suma % 11;
  return resto == 10 ? 0 : resto;
}

String? validarMatricula(String? texto) {
  if (texto == null || texto.trim().isEmpty) return "Escribe la matrícula";

  final m = limpiarMatricula(texto);
  if (m.length != 11) return "Son 11 caracteres: 4 letras y 7 números";

  for (var i = 0; i < 4; i++) {
    if (!valoresLetras.containsKey(m[i])) {
      return "Los 4 primeros caracteres son letras";
    }
  }
  for (var i = 4; i < 11; i++) {
    if (int.tryParse(m[i]) == null) {
      return "Los 7 últimos caracteres son números";
    }
  }

  final esperado = calcularDigitoControl(m.substring(0, 10));
  if (esperado != int.tryParse(m[10])) {
    return "El dígito de control no cuadra (debería ser $esperado)";
  }
  return null;
}

String formatearMatricula(String matricula) {
  if (matricula.length != 11) return matricula;
  return "${matricula.substring(0, 4)} ${matricula.substring(4, 10)} ${matricula.substring(10)}";
}