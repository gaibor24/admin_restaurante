import 'package:flutter/material.dart';

import '../../presentation/presentation.dart';
import '../core/constants/icons_constants.dart';
import 'dialog_utils.dart';

class ResponseUtils {
  /// Textos ya sin AppLocalizations
  static const Map<String, String> _texts = {
    "defaultDynamicErrorTitle": "Error inesperado",
    "errorConnectionTitle": "Sin conexión a Internet",
    "errorConnectionMessage":
        "No se pudo establecer conexión. Verifica tu red e inténtalo nuevamente.",
    "unexpectedResponseTitle": "Respuesta inesperada",
    "unexpectedResponseMessage":
        "El servidor respondió con datos no válidos. Intente otra vez.",
    "serverErrorTitle": "Error del servidor",
    "serverErrorMessage":
        "Ocurrió un problema en el servidor. Por favor inténtelo más tarde.",
    "timeoutTitle": "Tiempo de espera agotado",
    "timeoutMessage":
        "La solicitud tardó demasiado. Revisa tu conexión e inténtalo nuevamente.",
    "unknownErrorTitle": "Error desconocido",
    "unknownErrorMessage":
        "Ha ocurrido un error inesperado. Inténtalo nuevamente.",
  };

  /// Configuración solo para errores reconocidos
  static final Map<String, Map<String, dynamic>> _errorConfig = {
    "connection_error": {
      "title": "errorConnectionTitle",
      "message": "errorConnectionMessage",
      "icon": IconsConstants.noWifi,
    },
    "unexpected_response": {
      "title": "unexpectedResponseTitle",
      "message": "unexpectedResponseMessage",
      "icon": IconsConstants.errorCircle,
    },
    "server_error": {
      "title": "serverErrorTitle",
      "message": "serverErrorMessage",
      "icon": IconsConstants.errorCircle,
    },
    "unknown_dio_error": {
      "title": "serverErrorTitle",
      "message": "serverErrorMessage",
      "icon": IconsConstants.errorCircle,
    },
    "timeout": {
      "title": "timeoutTitle",
      "message": "timeoutMessage",
      "icon": IconsConstants.errorCircle,
    },
    "unknown_error": {
      "title": "unknownErrorTitle",
      "message": "unknownErrorMessage",
      "icon": IconsConstants.errorCircle,
    },
  };

  static Future<void> response(
    BuildContext context, {
    required StatusPage status,
    String? icon,
    String titleMessage = '',
    String textError = '',
    Color? imageColor,
    VoidCallback? onComplete,
  }) async {
    // Si es error de conexión agregamos un estado especial
    if (textError == 'connection_error') {
      status = StatusPage.errorConnectionInternet;
    }

    switch (status) {
      case StatusPage.loading:
        await DialogUtils.dialogLoading(context);
        break;

      case StatusPage.error:
        _safePop(context);

        final bool isKnownError = _errorConfig.containsKey(textError);
        final fallbackTitle = _texts["defaultDynamicErrorTitle"]!;

        if (isKnownError) {
          // ► Error conocido
          final config = _errorConfig[textError]!;

          final mappedTitle = _texts[config["title"]]!;
          final mappedMessage = _texts[config["message"]]!;
          final iconPath = config["icon"];

          await ModalsUtils.genericModal(
            context,
            image: iconPath,
            imageColor: Colors.red,
            title: mappedTitle.isNotEmpty ? mappedTitle : fallbackTitle,
            subtitle: mappedMessage,
            showCancelButton: false,
          );
        } else {
          // ► Error dinámico enviado desde backend
          final String finalTitle = titleMessage.isNotEmpty
              ? titleMessage
              : fallbackTitle;

          await ModalsUtils.genericModal(
            context,
            image: IconsConstants.errorCircle,
            imageColor: Colors.red,
            title: finalTitle,
            subtitle: textError,
            showCancelButton: false,
          );
        }
        break;

      case StatusPage.complete:
        _safePop(context);
        onComplete?.call();
        break;

      case StatusPage.errorConnectionInternet:
        _safePop(context);

        await ModalsUtils.genericModal(
          context,
          image: IconsConstants.errorCircle,
          imageColor: Colors.red,
          title: _texts["errorConnectionTitle"]!,
          subtitle: _texts["errorConnectionMessage"]!,
          showCancelButton: false,
        );
        break;

      default:
        break;
    }
  }

  static void _safePop(BuildContext context) {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }
}
