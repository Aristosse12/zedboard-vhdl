# Exercices VHDL sur ZedBoard

| Fichier | Rôle | Contraintes |
|---|---|---|
| `blink_led.vhd` | clignotement d'une LED par division de l'horloge 100 MHz | à adapter |
| `compt_generic.vhd` | compteur générique sur N bits affiché sur les LED | `cons_gene.xdc` |
| `led_controller.vhd` | LED pilotées par les interrupteurs, avec clignotement | `zedboard_pins.xdc` |
| `tb_led_controller.vhd` | banc de test de `led_controller` | |

**Outils :** VHDL, Xilinx Vivado

![Zedboard](images/zedboard.jpg)
