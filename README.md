# Blue Light

Videojuego de plataformas 2D desarrollado en Godot como proyecto académico colaborativo. Blue Light propone una aventura de tres mundos con dificultad progresiva y un enfoque terapéutico pensado para público de 10 a 15 años dentro del espectro autista.

![Menú principal de Blue Light](docs/blue-light-menu.png)

## Funcionalidades

- Tres niveles con ambientaciones, obstáculos y dificultad diferentes.
- Movimiento lateral, salto, animaciones y respuesta física mediante `CharacterBody2D`.
- Sistema de tres vidas, daño con invulnerabilidad temporal y reinicio del nivel.
- Enemigos con patrullaje, monedas coleccionables, peligros y proyectiles.
- Contador global con restauración del progreso del nivel después de perder una vida.
- Menú principal, selección de niveles, pausa, créditos e información.
- Configuración de volumen y resolución.
- Interfaz disponible en español, inglés, francés, italiano y portugués.
- Persistencia de preferencias mediante `ConfigFile`.

## Tecnologías

- Godot Engine 4.4
- GDScript
- Escenas 2D, señales, autoloads, animaciones y física integrada
- Sistema de traducciones de Godot

## Controles

- Movimiento: `A` / `D` o flechas izquierda y derecha.
- Salto: `W`, flecha arriba o barra espaciadora.
- Pausa: `Esc`.

## Ejecutar el proyecto

1. Instala Godot 4.4 o una versión compatible.
2. Importa el archivo `project.godot` desde el administrador de proyectos.
3. Espera a que Godot importe los recursos.
4. Ejecuta la escena principal con `F6` o el proyecto completo con `F5`.

La carpeta `.godot` no forma parte del repositorio porque Godot la reconstruye automáticamente.

## Estructura

- `Escenas/`: niveles, menús, HUD, personajes y objetos interactivos.
- `Script/`: lógica de movimiento, enemigos, vidas, monedas, audio, opciones e idiomas.
- `Translations/`: recursos de internacionalización.
- `Musica/`, `IMAGEN/`, `TILESETS/` y `assets_lvl3/`: recursos audiovisuales del prototipo.

## Equipo académico

- Fernando Hilberth
- Emanuel Gonzáles
- Orlando Vega
- Gulliermo Villalobos
- Anthony Torres
- Luz Mendieta
- Keila Pereira

Este repositorio presenta un trabajo colaborativo. No atribuye a una sola persona la totalidad del código, diseño o contenido.

## Recursos de terceros

El código y la integración del juego se presentan con fines de portafolio. Los recursos artísticos, tipográficos y sonoros de terceros conservan sus licencias originales y no quedan cubiertos por una licencia general del repositorio. Consulta [THIRD_PARTY_ASSETS.md](THIRD_PARTY_ASSETS.md).
