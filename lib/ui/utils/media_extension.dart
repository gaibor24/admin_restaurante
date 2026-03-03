enum MediaExtension {
  // Imagen
  jpg,
  jpeg,
  png,
  gif,
  tif,
  bmp;

  // Funcion para parsear la enum a cadena
  String toValue() {
    switch (this) {
      // Imagen
      case MediaExtension.jpg:
        return "jpg";
      case MediaExtension.jpeg:
        return "jpeg";
      case MediaExtension.png:
        return "png";
      case MediaExtension.gif:
        return "gif";
      case MediaExtension.tif:
        return "tif";
      case MediaExtension.bmp:
        return "bmp";
    }
  }
}
