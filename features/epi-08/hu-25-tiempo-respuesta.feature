Feature: Tiempo de respuesta de la evaluación
  Como usuario de obra
  Quiero que el sistema muestre los resultados de un evaluación en un máximo de tres segundos
  Para consultar las alternativas de aprovechamiento sin demoras inncesarias

  Background:
    Given la plataforma opera en un entorno de pruebas controlado
    And el dispositvo dispone de una conexión estable
    And el dispositivo dispone de una conexión estable
    And el catálogo de materiales y tarifas esta disponible

#---------------------------------------------------------------------------------------

  Scenario Outline: Tiempo de respuesta en condiciones normales
    Given el usuario ha completado los datos de <volumen> m3 de "<material>"
    When solicita los resutados de le evaluación
    Then el sistena muestra los resultados correspondientes
    And el tiempo desde la solicitud hasta su visualización no supera los 3000 milisegundos

    Examples:
      | materiales | volumen |
      | Concreto   | 4       |
      | Ladrillo   | 6       |
      | Madera     | 2       |
      | Metales    | 0.5     |

#---------------------------------------------------------------------------------------

  Scenario: Tiempo de respuesta en el límite permitido
    Given el usuario ha completado una evaluación válida
    When la médicion registra un tiempo de respuesta de 3000 milisegundoa
    Then la verificación considera cumplido el requisito de rendimiento
    
#---------------------------------------------------------------------------------------

  Scenario Outline: Incumpliemnto del tiempo máximo de respuesta 
    Given el usuario ha completado una evaluación válida
    When la medición registra un tiempo de respuesa de <tiempo> miisegundos
    Then la verificación identifica el incumplimiento del requisito de rendimiento

    Examples:
      | tiempo |
      | 3001   |
      | 4500   |
      | 6000   |
