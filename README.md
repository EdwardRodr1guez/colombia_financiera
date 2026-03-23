# Colombia Financiera — Gestión de Fondos (FPV / FIC)

Proyecto técnico: una aplicación web responsiva en Flutter para visualizar y
gestionar suscripciones a fondos (FPV/FIC). Implementa arquitectura feature-based
con capas `domain`, `application`, `infrastructure` y `presentation`. 

**El Manejo de estados se realiza con Riverpod y se incluyen tests unitarios, especialmente de value objects.**

## Objetivo

Permitir a un usuario visualizar fondos disponibles, suscribirse (si cumple
con el monto mínimo), cancelar suscripciones, ver el historial de
transacciones y seleccionar método de notificación (Email o SMS).

## Requisitos básicos

- Flutter SDK (estable) instalado y configurado.
- Habilitar soporte web en Flutter (usualmente parte del SDK moderno).
- Plataforma: macOS (probado), Chrome para ejecución web.

## Instalación y ejecución (Web)

1. Clona el repositorio o asegúrate de estar en la carpeta del proyecto:

```bash
cd /ruta/al/proyecto/colombia_financiera
```

2. Instala dependencias:

```bash
flutter pub get
```

3. Ejecuta la app en Chrome (modo desarrollo):

```bash
flutter run -d chrome
```

4. Para generar un build optimizado para web:

```bash
flutter build web --no-tree-shake-icons
```

5. Ejecuta la suite de pruebas unitarias:

```bash
flutter test
```



## Estructura principal del proyecto

La aplicación sigue una estructura feature-based centrada en la funcionalidad
de `funds` (fondos). Las capas principales son:

- `core/` — Value Objects, Result type, UI shared widgets y tema.
- `features/funds/` — Dominio, casos de uso, infraestructura mock y UI.

Ver el árbol completo en el repositorio para más detalle.

## Screenshots

Se pueden encontrar en `docs/screenshots/`. Nombres sugeridos:

- `01_funds_list_mobile.png` — Lista de fondos (mobile).
- `02_subscription_dialog.png` — Diálogo de suscripción.
- `03_my_subscriptions.png` — Vista de mis suscripciones.
- `04_transactions_history.png` — Historial de transacciones.
- `05_funds_list_desktop.png` — Lista de fondos (desktop/responsive).


 ## Fondos (vista móvil):
 ![Fondos - Mobile](docs/screenshots/01_funds_list_mobile.png)
 ## Diálogo de confirmación de suscripción:
![Diálogo de confirmación](docs/screenshots/02_subscription_dialog.png)
 ## Lista de los fondos a los que me he suscrito:
 ![Suscripciones](docs/screenshots/03_my_subscriptions.png)
 ## Historial de transacciones:
![Historial de transacciones](docs/screenshots/04_transactions_history.png)
 ## Fondos (vista escritorio/web):
 ![Fondos - Desktop](docs/screenshots/05_funds_list_desktop.png)






## Entregables

- Código fuente completo en Flutter (web-ready).
- Tests unitarios (28 tests pasando al momento de la entrega).
- Carpeta `docs/screenshots/` con imágenes de la UI.

## TODO: / Pendientes

- Implementar persistencia real para almacenar información sobre los fondos.
- Añadir más tests unitarios y pruebas de widgets.
- Internacionalización (i18n) completa si se requiere más locales.
- Mejorar accesibilidad (roles, contrastes, labels en inputs).
- Crear statenotifiers para manejo de estados.

---


