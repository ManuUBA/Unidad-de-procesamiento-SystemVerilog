# Sistemas I — Diseño de una unidad de procesamiento en SystemVerilog

Proyecto académico desarrollado para la materia **Sistemas I**, enfocado en el diseño, descripción e integración de componentes digitales utilizando **SystemVerilog**.

El trabajo consiste en implementar progresivamente los distintos bloques funcionales de una unidad de procesamiento, desde una ALU y un banco de registros hasta la integración de un sistema completo con camino de datos y unidad de control.

## Contenido

El proyecto está organizado en seis ejercicios que abordan distintos componentes del diseño digital:

| Ejercicio | Componente | Descripción |
|---|---|---|
| 1 | ALU | Unidad aritmético-lógica de 32 bits con operaciones ADD, SUB, AND y OR, y generación de flags. |
| 2 | Banco de registros | Análisis de lecturas y escrituras síncronas, incluyendo dos puertos de escritura y comportamiento de R0. |
| 3 | Datapath | Integración de la ALU y el banco de registros para implementar el camino de datos. |
| 4 | Registro de órdenes | Captura y retención de los campos de una instrucción mediante señales de control. |
| 5 | FSM | Implementación de la máquina de estados finitos encargada de generar las señales de control. |
| 6 | Unidad completa | Integración del datapath, registro de órdenes y FSM en un único sistema. |

## Tecnologías y herramientas

- **SystemVerilog:** descripción del hardware digital.
- **Verilator 5:** compilación y simulación de los diseños.
- **Make:** automatización de compilación, simulación y generación de entregas.
- **Surfer:** visualización de formas de onda VCD.
- **C++:** soporte de compilación utilizado por Verilator.

## Estructura del repositorio

```text
TP-Sistemas-I/
└── Trabajo Práctico 1 ALU, banco de registros y unidad de control/
    ├── README.md
    ├── Makefile
    ├── enunciado.pdf
    ├── ejercicios/
    │   ├── ej1/    # ALU
    │   ├── ej2/    # Banco de registros
    │   ├── ej3/    # Datapath
    │   ├── ej4/    # Registro de órdenes
    │   ├── ej5/    # Unidad de control (FSM)
    │   ├── ej6/    # Integración completa
    │   └── lib/    # Scripts y configuración de simulación
    └── respuestas/
        └── respuestas.pdf
```

## Simulación

### Requisitos

- Sistema con shell POSIX.
- GNU Make.
- Verilator 5.
- Compilador C++.

Opcionalmente, se puede instalar Surfer para visualizar las formas de onda generadas durante las simulaciones.

### Ejecutar un ejercicio

Desde la carpeta del ejercicio correspondiente:

```bash
cd "Trabajo Práctico 1 ALU, banco de registros y unidad de control/ejercicios/ej1"

make sim
```

### Ejecutar todos los ejercicios

Desde la carpeta `ejercicios/`:

```bash
make sim
```

El comando ejecuta las pruebas de los seis ejercicios y continúa con los siguientes aunque alguno falle.

### Visualizar formas de onda

```bash
make wave
```

Las simulaciones generan archivos VCD en `obj_dir/sim.vcd`, que pueden visualizarse con Surfer.

### Limpiar archivos generados

```bash
make clean
```

Elimina los directorios de compilación `obj_dir`, conservando los archivos fuente.

## Organización del desarrollo

Los componentes se implementan de manera incremental y se reutilizan en los ejercicios posteriores:

- La ALU y el banco de registros forman la base del datapath.
- El registro de órdenes y la FSM incorporan el almacenamiento de instrucciones y la lógica de control.
- Finalmente, el ejercicio 6 integra todos los componentes en una unidad funcional.

Cada ejercicio cuenta con su propio testbench para verificar el comportamiento de los módulos mediante simulación.

## Objetivos académicos

- Describir circuitos digitales mediante SystemVerilog.
- Comprender el funcionamiento de unidades aritmético-lógicas.
- Implementar y analizar bancos de registros.
- Diseñar caminos de datos y multiplexores.
- Comprender máquinas de estados finitos y señales de control.
- Integrar componentes digitales en sistemas de mayor complejidad.
- Verificar diseños mediante simulación y análisis de formas de onda.

---

**Materia:** Sistemas I  
**Área:** Diseño digital y arquitectura de computadoras  
**Lenguaje:** SystemVerilog
