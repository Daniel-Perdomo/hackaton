Algoritmo hackaton
	Definir ticket, mantenimiento, categoria, dependencia, i, tom, decision Como Entero
	Definir descripcion, ubicacion, prioridad, estado, tecnico, contraseña Como Caracter
	
	
	Dimension categoria_ticket[100]
	Dimension descripcion_ticket[100]
	Dimension ubicacion_ticket[100]
	Dimension dependencia_ticket[100]
	Dimension prioridad_ticket[100]
	Dimension estado_ticket[100]
	
	
	Dimension categoria_mantenimiento[100]
	Dimension ubicacion_mantenimiento[100]
	Dimension tecnico_mantenimiento[100]
	Dimension estado_mantenimiento[100]
	
	i <- 1
	ticket <- 0
	mantenimiento <- 0
	continuar_programa <- 1
	
	Mientras continuar_programa = 1 Hacer
		Escribir "Desea crear un ticket o pedir un mantenimiento a la oficina de mantenimiento?"
		Escribir "1 = Ticket      2 = Mantenimiento      3 = Ir a panel de operario"
		Leer tom
		
		Si tom = 1 Entonces
			i <- 1
			Mientras (i = 1) Hacer
				Escribir "-----------------------------------"
				Escribir "        CREACIÓN DE TICKET         "
				Escribir "-----------------------------------"
				
				
				cat_valida <- 0
				Mientras cat_valida = 0 Hacer
					Escribir "¿A qué categoría representa la falla?" 
					Escribir "|-----------------------------------------------------------------------------------------------------------------|"
					Escribir "| 1. Aire acondicionado | 2. Redes eléctricas | 3. Tomas de corriente | 4. Luminarias | 5. Infraestructura física |"
					Escribir "|-----------------------------------------------------------------------------------------------------------------|"
					Leer cat
					
					Si cat >= 1 Y cat <= 5 Entonces
						cat_valida <- 1
					SiNo
						Escribir ""
						Escribir "************************************************"
						Escribir "    Esta opción está fuera de los parámetros    "
						Escribir "    Por favor, seleccione una opción del 1 al 5  "
						Escribir "************************************************"
						Escribir ""
					FinSi
				FinMientras
				
				Escribir "----------------------------------------"
				Escribir "Digite una breve descripción de la falla"
				Escribir "----------------------------------------"
				Leer desc
				
				Escribir "----------------------------------------------------------------------------------------------------"
				Escribir "Describa la ubicación en donde se presenta la falla siguiendo el orden (SEDE - BLOQUE - PISO - AULA)"
				Escribir "----------------------------------------------------------------------------------------------------"
				Leer ubi
				
				
				dep_valida <- 0
				Mientras dep_valida = 0 Hacer
					Escribir "----------------------------------"
					Escribir "¿A qué tipo de dependencia pertenece?"
					Escribir "|-----------------------------------------------------------------------------------------------------------------------------|"
					Escribir "| 1. Consejo superior             | 2. Consejo Académico       | 3. Comisión Universitaria de Carrera Administrativa Especial |"
					Escribir "|---------------------------------|----------------------------|--------------------------------------------------------------|"
					Escribir "| 4. Rectoria                     | 5. Vicerrectoría Académica | 6. Vicerrectoría de Investigación y Proyección Social        |"
					Escribir "|---------------------------------|----------------------------|--------------------------------------------------------------|"
					Escribir "| 7. Vicerrectoría Administrativa |"
					Escribir "|---------------------------------|"
					Leer dep
					
					Si dep >= 1 Y dep <= 7 Entonces
						dep_valida <- 1
					SiNo
						Escribir ""
						Escribir "************************************************"
						Escribir "    Esta opción está fuera de los parámetros    "
						Escribir "    Por favor, seleccione una opción del 1 al 7  "
						Escribir "************************************************"
						Escribir ""
					FinSi
				FinMientras
				
				
				Si cat = 1 Entonces
					prioridad <- "Baja"
					estado <- "Pendiente"
				SiNo
					Si cat = 2 Entonces
						prioridad <- "Alta"
						estado <- "Pendiente"
					SiNo
						Si cat = 3 Entonces
							prioridad <- "Media"
							estado <- "Pendiente"
						SiNo
							Si cat = 4 Entonces
								prioridad <- "Media"
								estado <- "Pendiente"
							SiNo
								prioridad <- "Crítica"
								estado <- "Pendiente"
							FinSi
						FinSi
					FinSi
				FinSi
				
				
				ticket <- ticket + 1
				categoria_ticket[ticket] <- ConvertirATexto(cat)
				descripcion_ticket[ticket] <- desc
				ubicacion_ticket[ticket] <- ubi
				dependencia_ticket[ticket] <- ConvertirATexto(dep)
				prioridad_ticket[ticket] <- prioridad
				estado_ticket[ticket] <- estado
				
				
				Escribir "------------------------------------------"
				Escribir "                   TICKET                 "
				Escribir "------------------------------------------"
				Escribir "CATEGORÍA: ", categoria_ticket[ticket]
				Escribir "------------------------------------------"
				Escribir "DESCRIPCIÓN: ", descripcion_ticket[ticket]
				Escribir "------------------------------------------"
				Escribir "UBICACIÓN: ", ubicacion_ticket[ticket]
				Escribir "------------------------------------------"
				Escribir "DEPENDENCIA: ", dependencia_ticket[ticket]
				Escribir "------------------------------------------"
				Escribir "PRIORIDAD DEL TICKET: ", prioridad_ticket[ticket]
				Escribir "------------------------------------------"
				Escribir "ESTADO DEL TICKET: ", estado_ticket[ticket]
				Escribir "------------------------------------------"
				Escribir "NÚMERO DEL TICKET: ", ticket
				Escribir "------------------------------------------"
				
				Escribir "El ticket ha sido creado exitosamente y asignado a un operario."
				estado <- "Acabado"
				
				Escribir "¿Desea crear otro ticket? 1 = Sí        2 = No"
				Leer i
			FinMientras
			
			
			Escribir "--------------------------------------"
			Escribir "       LISTADO DE TODOS LOS TICKETS   "
			Escribir "--------------------------------------"
			Para j <- 1 Hasta ticket Hacer
				Escribir "Ticket número: ", j
				Escribir "Categoría: ", categoria_ticket[j]
				Escribir "Descripción: ", descripcion_ticket[j]
				Escribir "Ubicación: ", ubicacion_ticket[j]
				Escribir "Dependencia: ", dependencia_ticket[j]
				Escribir "Prioridad: ", prioridad_ticket[j]
				Escribir "Estado: ", estado_ticket[j]
				Escribir "--------------------------------------"
			FinPara
			
		SiNo
			Si tom = 2 Entonces
				
				Escribir "-----------------------------------"
				Escribir "    ACCESO A MANTENIMIENTO         "
				Escribir "-----------------------------------"
				Escribir "¿Usted es miembro de alguna dependencia?"
				Escribir "1 = Sí        2 = No"
				Leer es_miembro
				
				Si es_miembro = 1 Entonces
					intentos_mant <- 1
					acceso_mant <- 0
					
					Mientras intentos_mant <= 3 Y acceso_mant = 0 Hacer
						Escribir "-----------------------------------"
						Escribir "Digite la contraseña de dependencia:"
						Escribir "-----------------------------------"
						Leer contraseña_dependencia
						
						Si contraseña_dependencia = "12345" Entonces
							Escribir "-----------------------------------"
							Escribir "? Acceso concedido"
							Escribir "-----------------------------------"
							acceso_mant <- 1
						SiNo
							Escribir "-----------------------------------"
							Escribir "? Contraseña incorrecta"
							Escribir "-----------------------------------"
							intentos_mant <- intentos_mant + 1
							
							Si intentos_mant > 3 Entonces
								Escribir "-----------------------------------"
								Escribir "Límite de intentos superado."
								Escribir "Regresando al menú principal..."
								Escribir "-----------------------------------"
							FinSi
						FinSi
					FinMientras
					
					
					Si acceso_mant = 1 Entonces
						i <- 1
						Mientras (i = 1) Hacer
							Escribir "-----------------------------------"
							Escribir "        OFICINA DE MANTENIMIENTO   "
							Escribir "-----------------------------------"
							
							
							cat_mant_valida <- 0
							Mientras cat_mant_valida = 0 Hacer
								Escribir "¿A qué categoría representa el mantenimiento?" 
								Escribir "|-----------------------------------------------------------------------------------------------------------------|"
								Escribir "| 1. Aire acondicionado | 2. Redes eléctricas | 3. Tomas de corriente | 4. Luminarias | 5. Infraestructura física |"
								Escribir "|-----------------------------------------------------------------------------------------------------------------|"
								Leer categoria 
								
								Si categoria >= 1 Y categoria <= 5 Entonces
									cat_mant_valida <- 1
								SiNo
									Escribir ""
									Escribir "************************************************"
									Escribir "    Esta opción está fuera de los parámetros    "
									Escribir "    Por favor, seleccione una opción del 1 al 5  "
									Escribir "************************************************"
									Escribir ""
								FinSi
							FinMientras
							
							Escribir "------------------------------------------------------------------------------------------------------------"
							Escribir "Describa la ubicación en donde se requiere el mantenimiento siguiendo el orden (SEDE - BLOQUE - PISO - AULA)"
							Escribir "------------------------------------------------------------------------------------------------------------"
							Leer ubicacion
							
							Si categoria = 1 Entonces
								tecnico <- "Juan técnico en sistemas"
								estado <- "Pendiente"
							SiNo
								Si categoria = 2 Entonces
									tecnico <- "Sebastian técnico eléctrico"
									estado <- "Pendiente"
								SiNo
									Si categoria = 3 Entonces
										tecnico <- "José técnico eléctrico"
										estado <- "Pendiente"
									SiNo
										Si categoria = 4 Entonces
											tecnico <- "Sofía técnica eléctrica"
											estado <- "Pendiente"
										SiNo
											tecnico <- "Isabella ingeniera civil"
											estado <- "Pendiente"
										FinSi
									FinSi
								FinSi
							FinSi
							
							mantenimiento <- mantenimiento + 1
							
							
							categoria_mantenimiento[mantenimiento] <- ConvertirATexto(categoria)
							ubicacion_mantenimiento[mantenimiento] <- ubicacion
							tecnico_mantenimiento[mantenimiento] <- tecnico
							estado_mantenimiento[mantenimiento] <- estado
							
							Escribir "------------------------------------------"
							Escribir "               MANTENIMIENTO              "
							Escribir "------------------------------------------"
							Escribir "CATEGORÍA: ", categoria
							Escribir "------------------------------------------"
							Escribir "UBICACIÓN: ", ubicacion
							Escribir "------------------------------------------"
							Escribir "TÉCNICO ASIGNADO: ", tecnico
							Escribir "------------------------------------------"
							Escribir "ESTADO DEL MANTENIMIENTO: ", estado
							Escribir "------------------------------------------"
							Escribir "NÚMERO DEL MANTENIMIENTO: ", mantenimiento
							Escribir "------------------------------------------"
							
							Escribir "¿Desea registrar otro mantenimiento? 1 = Sí        2 = No"
							Leer i
						FinMientras
						
						
						Escribir "--------------------------------------"
						Escribir "   LISTADO DE TODOS LOS MANTENIMIENTOS"
						Escribir "--------------------------------------"
						Para j <- 1 Hasta mantenimiento Hacer
							Escribir "Mantenimiento número: ", j
							Escribir "Categoría: ", categoria_mantenimiento[j]
							Escribir "Ubicación: ", ubicacion_mantenimiento[j]
							Escribir "Técnico asignado: ", tecnico_mantenimiento[j]
							Escribir "Estado: ", estado_mantenimiento[j]
							Escribir "--------------------------------------"
						FinPara
					FinSi
				SiNo
					Escribir "-----------------------------------"
					Escribir "No tiene autorización para solicitar"
					Escribir "mantenimiento. Debe ser miembro de"
					Escribir "una dependencia."
					Escribir "-----------------------------------"
					Escribir ""
					Escribir "Regresando al menú principal..."
					Escribir ""
				FinSi
			SiNo
				Si tom = 3 Entonces
					
					continuar_programa <- 0
				SiNo
					
					Escribir ""
					Escribir "************************************************"
					Escribir "    Esta opción está fuera de los parámetros    "
					Escribir "       Regresando al menú principal...          "
					Escribir "************************************************"
					Escribir ""
				FinSi
			FinSi
		FinSi
	FinMientras
	
	
	contraseña <- "1234"
	Escribir ""
	Escribir "-----------------------------------------------"
	Escribir "¿Usted es operario? | 1.SI | 2. NO |"
	Escribir "-----------------------------------------------"
	Leer decision
	
	Si decision = 1 Entonces
		intentos <- 1
		acceso_concedido <- 0
		
		Mientras intentos <= 3 Y acceso_concedido = 0 Hacer
			Escribir "-----------------------------------------------"
			Escribir "Digite la contraseña: "
			Escribir "-----------------------------------------------"
			Leer contraseña_ingresada
			
			Si contraseña_ingresada = "1234" Entonces
				Escribir "----------------------------------------------"
				Escribir " Bienvenido Operario..."
				Escribir "----------------------------------------------"
				
				acceso_concedido <- 1
				
				
				menu_operario <- 1
				Mientras menu_operario = 1 Hacer
					Escribir ""
					Escribir "==============================================="
					Escribir "           PANEL DEL OPERARIO"
					Escribir "==============================================="
					Escribir "1. Actualizar estado de un ticket"
					Escribir "2. Actualizar estado de un mantenimiento"
					Escribir "3. Salir"
					Escribir "==============================================="
					Leer opcion_operario
					
					Segun opcion_operario Hacer
						1:
							
							Si ticket > 0 Entonces
								Escribir ""
								Escribir "==============================================="
								Escribir "       ACTUALIZAR ESTADO DE TICKET"
								Escribir "==============================================="
								Escribir "Ingrese el número del ticket a actualizar (1-", ticket, "):"
								Leer num_ticket
								
								Si num_ticket >= 1 Y num_ticket <= ticket Entonces
									Escribir ""
									Escribir "TICKET #", num_ticket
									Escribir "Descripción: ", descripcion_ticket[num_ticket]
									Escribir "Ubicación: ", ubicacion_ticket[num_ticket]
									Escribir "Estado actual: ", estado_ticket[num_ticket]
									Escribir "-----------------------------------------------"
									Escribir "Seleccione el nuevo estado:"
									Escribir "1. Pendiente"
									Escribir "2. Solucionado"
									Escribir "-----------------------------------------------"
									Leer nuevo_estado
									
									Si nuevo_estado = 1 Entonces
										estado_ticket[num_ticket] <- "Pendiente"
										Escribir "? Estado actualizado a: Pendiente"
									SiNo
										Si nuevo_estado = 2 Entonces
											estado_ticket[num_ticket] <- "Solucionado"
											Escribir "? Estado actualizado a: Solucionado"
										SiNo
											Escribir "Opción no válida."
										FinSi
									FinSi
								SiNo
									Escribir "Número de ticket no válido."
								FinSi
							SiNo
								Escribir "No hay tickets registrados."
							FinSi
							
						2:
							
							Si mantenimiento > 0 Entonces
								Escribir ""
								Escribir "==============================================="
								Escribir "    ACTUALIZAR ESTADO DE MANTENIMIENTO"
								Escribir "==============================================="
								Escribir "Ingrese el número del mantenimiento a actualizar (1-", mantenimiento, "):"
								Leer num_mantenimiento
								
								Si num_mantenimiento >= 1 Y num_mantenimiento <= mantenimiento Entonces
									Escribir ""
									Escribir "MANTENIMIENTO #", num_mantenimiento
									Escribir "Categoría: ", categoria_mantenimiento[num_mantenimiento]
									Escribir "Ubicación: ", ubicacion_mantenimiento[num_mantenimiento]
									Escribir "Técnico asignado: ", tecnico_mantenimiento[num_mantenimiento]
									Escribir "Estado actual: ", estado_mantenimiento[num_mantenimiento]
									Escribir "-----------------------------------------------"
									Escribir "Seleccione el nuevo estado:"
									Escribir "1. Pendiente"
									Escribir "2. Completado"
									Escribir "-----------------------------------------------"
									Leer nuevo_estado_mant
									
									Si nuevo_estado_mant = 1 Entonces
										estado_mantenimiento[num_mantenimiento] <- "Pendiente"
										Escribir "? Estado actualizado a: Pendiente"
									SiNo
										Si nuevo_estado_mant = 2 Entonces
											estado_mantenimiento[num_mantenimiento] <- "Completado"
											Escribir "? Estado actualizado a: Completado"
										SiNo
											Escribir "Opción no válida."
										FinSi
									FinSi
								SiNo
									Escribir "Número de mantenimiento no válido."
								FinSi
							SiNo
								Escribir "No hay mantenimientos registrados."
							FinSi
							
						3:
							
							Escribir ""
							Escribir "==============================================="
							Escribir "    RESUMEN FINAL - TICKETS ACTUALIZADOS"
							Escribir "==============================================="
							
							Si ticket > 0 Entonces
								Para j <- 1 Hasta ticket Hacer
									Escribir ""
									Escribir "TICKET #", j
									Escribir "Categoría: ", categoria_ticket[j]
									Escribir "Descripción: ", descripcion_ticket[j]
									Escribir "Ubicación: ", ubicacion_ticket[j]
									Escribir "Dependencia: ", dependencia_ticket[j]
									Escribir "Prioridad: ", prioridad_ticket[j]
									Escribir "Estado: ", estado_ticket[j]
									Escribir "-----------------------------------------------"
								FinPara
							SiNo
								Escribir "No hay tickets registrados."
							FinSi
							
							Escribir ""
							Escribir "==============================================="
							Escribir "  RESUMEN FINAL - MANTENIMIENTOS ACTUALIZADOS"
							Escribir "==============================================="
							
							Si mantenimiento > 0 Entonces
								Para j <- 1 Hasta mantenimiento Hacer
									Escribir ""
									Escribir "MANTENIMIENTO #", j
									Escribir "Categoría: ", categoria_mantenimiento[j]
									Escribir "Ubicación: ", ubicacion_mantenimiento[j]
									Escribir "Técnico asignado: ", tecnico_mantenimiento[j]
									Escribir "Estado: ", estado_mantenimiento[j]
									Escribir "-----------------------------------------------"
								FinPara
							SiNo
								Escribir "No hay mantenimientos registrados."
							FinSi
							
							Escribir ""
							Escribir "Cerrando sesión del operario..."
							Escribir "==============================================="
							menu_operario <- 0
							
						De Otro Modo:
							Escribir "Opción no válida. Intente nuevamente."
					FinSegun
				FinMientras
				
			SiNo
				Escribir "-La contraseña es incorrecta-"
				Escribir ""
				intentos <- intentos + 1
				
				Si intentos > 3 Entonces
					Escribir "-----------------------------------------"
					Escribir "Los límites de intentos fueron superados..."
					Escribir "-----------------------------------------"
				FinSi
			FinSi
		FinMientras
	FinSi
FinAlgoritmo
