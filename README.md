# Ruleta Bíblica - Godot

Un juego de ruleta bíblica desarrollado con Godot Engine 4.x.

## Requisitos

- Godot Engine 4.0 o superior
- Recursos gráficos (imágenes de la ruleta, marcador, etc.)
- Efectos de sonido

## Estructura del Proyecto

```
ruleta-biblica-godot/
├── assets/               # Recursos del juego
│   ├── fonts/           # Fuentes
│   ├── images/          # Imágenes (ruleta, fondo, etc.)
│   └── sounds/         # Efectos de sonido
├── scenes/              # Escenas de Godot
└── scripts/             # Scripts GDScript
```

## Cómo Empezar

1. **Clona o descarga** este repositorio
2. **Abre Godot Engine**
3. Haz clic en **Importar** y selecciona la carpeta del proyecto
4. Abre la escena principal en `scenes/Main.tscn`
5. Presiona F5 o haz clic en **Reproducir Escena** para probar el juego

## Controles

- **Clic Izquierdo**: Girar la ruleta
- **Barra Espaciadora**: Girar la ruleta (alternativo)

## Configuración

### Personalizar la Ruleta

1. Reemplaza los archivos en `assets/images/` con tus propios gráficos
2. Ajusta el número de secciones en `scripts/Wheel.gd`
3. Modifica las físicas en la configuración del nodo RigidBody2D

### Ajustar la Dificultad

- En `scripts/Wheel.gd`, modifica:
  - `angular_damp`: Controla la velocidad de frenado
  - `spin_force`: Fuerza de giro inicial

## Exportación

Para exportar el juego:

1. Ve a **Proyecto → Exportar...**
2. Configura las plataformas objetivo
3. Haz clic en **Exportar Proyecto**

## Créditos

- Desarrollado con ❤️ usando Godot Engine
- Música y efectos de sonido: [Fuente]
- Gráficos: [Fuente]

## Licencia

Este proyecto está bajo la Licencia MIT. Consulta el archivo LICENSE para más información.
