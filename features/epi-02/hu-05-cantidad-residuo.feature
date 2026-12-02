Feature: Estimación de la cantidad del residuo

  Como contratista independiente
  Quiero registrar la cantidad estimada de residuos
  Para evaluar sus opciones de aprovechamiento

Background:
 Given el contratista "Julio Quispe Huamán" registra un residuo de "Concreto"
 And el registro se encuentra en el paso "Cantidad"

#---------------------------------------------------------------

 Scenario Outline: Cantidad válida en metros cúbicos
  When el contratista ingresa <cantidad> en la unidad "m^3"
  And presiona "Continuar"
  Then el registro guarda la cantidad <cantidad> con la unidad "m^3"

   Examples:
   | cantidad |
   | 0.5      |
   | 4        |
   | 12.75    |

#---------------------------------------------------------------

 Scenario Outline: Cantidad en unidad alternativa
  Given el contratista no conoce el volumen en metros cúbicos
  When el contratista ingresa <cantidad> en la unidad "<unidad>"
  And presiona "Continuar"
  Then el registro guarda la cantidad <cantidad> con la unidad "<unidad>"

   Examples:
    | cantidad | unidad       |
    | 20       | bolsas       |
    | 8        | carretillas  |
    | 1        | carrretillas |

#---------------------------------------------------------------
  Scenario Outline: Cantidad no válida
   When el contratista ingresa <cantidad> en la unidad "m^3"
   And presiona "Continuar"
   Then el sistema muestra el mensaje "La cantidad debe ser mayor que cero"
   And el registro permanece en el paso "Cantidad"

  Examples:
   | cantidad |
   | 0        |
   | -0.5     |
   | -3       |
    
