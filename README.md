# TCA · Plantillas para Xcode

**Español** · [English](README.en.md)

Crea una feature, su vista SwiftUI o sus pruebas desde **⌘N**. Para compilar el código generado, agrega [Composable Architecture](https://github.com/pointfreeco/swift-composable-architecture) a tu proyecto.

## Instalación

1. Cierra Xcode con **⌘Q** y clona el repositorio desde Bitbucket o descarga y descomprime el ZIP.
2. Abre Terminal en la raíz del repositorio, donde está `File Templates`, y pega este bloque:

```bash
dest="$HOME/Library/Developer/Xcode/Templates/File Templates/TCA"
mkdir -p "$(dirname "$dest")" &&
  mkdir "$dest" &&
  cp -R "File Templates/TCA/"*.xctemplate "$dest/"
```

3. Abre tu proyecto en Xcode, presiona **⌘N** y busca **TCA**.

> **¿Aparece `File exists`?** La instalación se detuvo sin sobrescribir nada. En Finder, pulsa **⇧⌘G** y abre `~/Library/Developer/Xcode/Templates/File Templates/`. Mueve la carpeta o el enlace `TCA` fuera de esa ubicación como respaldo y repite el paso 2.

## Elige una plantilla

En **Feature Name**, escribe `Counter` sin el sufijo `Feature`. Cada componente se guarda en una carpeta con su nombre, por ejemplo `CounterFeature/CounterFeature.swift`.

- **TCA FEATURE** → `CounterFeature/`
- **TCA FEATURE + View** → `CounterFeature/`, `CounterView/` y `CounterStore/`
- **TCA Parent + Child** → `CounterFeature/` (padre) y `CounterChildFeature/` (hijo)
- **TCA Test** → `CounterFeatureTests.swift` sin subcarpeta. Selecciona el target de pruebas y escribe el módulo de la app en **App Module Name**.

## Actualizar o desinstalar

Con Xcode cerrado, mueve fuera de `TCA` solo las cuatro plantillas de este repositorio. Para actualizar, copia las nuevas versiones en esa misma carpeta y vuelve a abrir Xcode.

Usa copias locales: `install.sh` crea un enlace que Xcode podría omitir y ambos scripts pueden borrar la carpeta `TCA` completa.

Creado por **Jael Ruvalcaba** · [Historial de cambios](CHANGELOG.md)
