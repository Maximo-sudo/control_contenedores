# Control de contenedores

App de **Flutter Web** para llevar el *check list* de los contenedores que llegan en un barco: cuáles se esperan,
cuáles han llegado, cuáles faltan y en qué estado llega cada uno (precinto, daños, observaciones y hora).

Cada contenedor se identifica por su **matrícula** (norma ISO 6346), por ejemplo `CSQU 305438 3`. La app comprueba
el **dígito de control** (el último número) para avisar si la matrícula está mal escrita.

Proyecto de **Desarrollo de Interfaces** (2º DAM). **Fase 1**: app funcional con datos de ejemplo en memoria (se
pierden al recargar la página). En la fase 2, datos reales, que se guarden y leer la matrícula con la cámara (OCR).

## Cómo ejecutarlo

```powershell
flutter pub get
flutter run -d edge
```

Comprobaciones: `flutter analyze` (sin avisos) y `flutter test`.

## Estructura

```
lib/
├─ main.dart                      Arranque de la app y tema
├─ models/                        Las clases de datos
│  ├─ contenedor.dart             El contenedor
│  ├─ tipo_contenedor.dart        Los tipos (seco, frigorífico…)
│  └─ estado_contenedor.dart      Los estados (pendiente, recibido, con incidencia)
├─ data/
│  └─ datos_locales.dart          Los contenedores de ejemplo
├─ screens/
│  ├─ inicio_screen.dart          Barra inferior: Pendientes, Recibidos y Resumen
│  ├─ detalle_screen.dart         Detalle de un contenedor
│  └─ formulario_screen.dart      Dar de alta un contenedor
├─ widgets/                       Trozos de pantalla que se reutilizan
│  ├─ tarjeta_contenedor.dart
│  ├─ lista_contenedores.dart
│  ├─ estado_vacio.dart           Mensaje de lista vacía
│  ├─ matricula_contenedor.dart   La matrícula dibujada como en el contenedor
│  └─ resumen.dart                Cuántos han llegado, cuántos faltan e incidencias
└─ utils/
   └─ matricula.dart              Dígito de control y formato de la matrícula
assets/
└─ images/          Imágenes (el logo)
test/               Pruebas
```

## Requisitos de la fase 1 y dónde están

| Requisito | Dónde |
| --- | --- |
| Modelo con 5+ atributos, uno nullable, constructor con nombre, getter calculado | — |
| Lista inicial de 8+ elementos en `lib/data/` | — |
| 3 pantallas con `Navigator` y paso del elemento al detalle | — |
| Menú de navegación | — |
| `ListView.builder` / `GridView.builder` con widget propio | — |
| Mensaje de lista vacía | — |
| `StatefulWidget` + `setState` | — |
| Añadir y borrar con `AlertDialog` de confirmación | — |
| `SnackBar` de confirmación | — |
| Formulario con 4+ campos de tipos distintos y validación | — |
| Tema propio | — |
| `Row`, `Column`, `Stack`, `Expanded`, `Padding`, imágenes, iconos | — |

## Registro de avances

| Vídeo | Concepto | Dónde lo uso en mi app | Commit |
| --- | --- | --- | --- |
| 35 | Crear un proyecto | `flutter create --platforms web --org com.dam` y la estructura de carpetas | — |

## Autor

Maximo-sudo · Proyecto de Desarrollo de Interfaces, 2º DAM.

## Licencia

Este proyecto se publica con la licencia [MIT](LICENSE): se puede usar, copiar y modificar siempre que se mantenga
el aviso de copyright y la licencia. Flutter y los paquetes que usa tienen sus propias licencias (Flutter, BSD-3-Clause).
