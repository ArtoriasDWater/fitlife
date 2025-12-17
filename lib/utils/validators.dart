class Validator {
  static String contrasena = '';

  // validar nombre
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'El nombre es obligatorio';
    }

    if (value.length < 4) {
      return 'El nombre debe tener al menos 4 caracteres';
    }

    final tieneNumeros = RegExp(r'^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]+$');
    if (!tieneNumeros.hasMatch(value)) {
      return 'El nombre solo puede tener letras.';
    }

    return null;
  }

  //Validar Edad
  static String? validateAge(String? value) {
    if (value == null || value.isEmpty) {
      return 'La edad es un dato obligtorio.';
    }

    if (int.parse(value) < 18) {
      return 'Debes tener mas de 18 años para poderte registrar';
    }

    return null;
  }

  //Validar contraseña (validacion cruzada)
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'La contraseña es obligatoria';
    }

    if (value.length < 6) {
      return 'La contraseña debe tener al menos 6 caracteres';
    }

    final hasUperCase = RegExp(r'[A-Z]');
    if (!hasUperCase.hasMatch(value)) {
      return 'La contraseña debe tener al menos una letra mayúscula';
    }

    contrasena = value;
    return null; //Todo esta correcto
  }

  //Validar contraseña (validacion cruzada)
  static String? validateConfirmPassword(String? valueToMatch) {
    if (valueToMatch == null || valueToMatch.isEmpty) {
      return 'La confirmación de la contraseña es obligatoria';
    }

    if (valueToMatch.length < 6) {
      return 'La confirmación de la contraseña debe tener al menos 6 caracteres';
    }

    final hasUperCase = RegExp(r'[A-Z]');
    if (!hasUperCase.hasMatch(valueToMatch)) {
      return 'La confirmación de la contraseña debe tener  al menos una letra mayúscula';
    }

    if (contrasena != valueToMatch) {
      return 'Las contraseñas no coinciden. Por favor valide';
    }
    return null; //Todo esta correcto
  }
}
