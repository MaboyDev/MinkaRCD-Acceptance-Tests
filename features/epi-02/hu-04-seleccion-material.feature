Feature: Selección del tipo de material

 Como usuario de obra
 Quiero seleccionar el tipo de material
 Para registrar correctamente mis residuos

Background:
 Given el usuario "Julio Quispe Huamán" ha iniciado sesión
 And la obra "Remodelación Surquillo 01" está en su lista de proyectos
 And el usuario ha iniciado el registro de un residuo en esa obra
 
#-----------------------------------------------------------------

 Scenario: Concreto como material seleccionado
  When el usuario selecciona "Concreto" en la lista de materiales
  Then el registro muestra "Concreto" como material seleccionado

#-----------------------------------------------------------------

  Scenario Outline: Cambio del material seleccionado
   Given el registro tiene "<material_inicial>" como material seleccionado
   When el usuario selecciona "<material_nuevo>" en la lista de materiales
   Then el registro muestra "<material_Nuevo>" como material seleccionado
   And el registro ya no contiene "<material_inicial>"

    Examples:
      | material_inicial | material_nuevo |
      | Concreto         | Madera         |
      | Concreto         | Ladrillo       |
      | Madera           | Metales        |
      | Ladrillo         | Cerámicos      |
      
#-----------------------------------------------------------------

    Scenario: Avance sin material seleccionado
     Given el registro no tiene un material seleccionado
     When el usuario presiona "Continuar"
     Then el sistema muestra el mensaje "Selecciona un tipo de material"
     And el registro permanece en el paso "Material"
      
      
