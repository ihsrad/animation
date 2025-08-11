Crea un mini-tool de Maya “Weight Hammer (Custom)” (Maya 2018–2025; Python 2.7/3.10; usa maya.cmds y API2 con fallback API1).
Función principal: apply_weight_hammer(iterations=1, min_influence=0.001, only_existing=True).
Flujo: convertir selección a vértices → encontrar skinCluster → obtener vecinos con MItMeshVertex → promediar pesos por influencia → normalizar → escribir con skinPercent. Preservar selección y undo chunk. Mensajes claros en errores. inViewMessage al terminar.

Estructura del repo:
- src/maya_weight_hammer/{__init__.py,weight_hammer.py,ui.py,shelf_install.py,utils.py}
- scripts/userSetup_example.py
- tests/{test_weight_hammer_mocked.py, maya_mocks/{__init__.py,cmds_mock.py,mel_mock.py}}
- README.md, LICENSE, .gitignore, .editorconfig, pyproject.toml

Requisitos:
- UI simple (window con intField/floatField/checkbox y botón Apply).
- install_shelf_button() para crear botón en Shelf.
- Tests con mocks (sin Maya) que validen conversión, promedio/normalización, selección preservada y ausencia de skinCluster.
- Código limpio, sin dependencias externas.
