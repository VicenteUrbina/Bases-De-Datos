
# Tarea N°3 — Caso de Estudio: Capa de Inteligencia de Negocios

## INF-239 Bases de Datos — UTFSM

**Integrantes:**

* Vicente Urbina — ROL: 202310582-1
* Cristopher Villagra — ROL: 202310584-8

---

## Contenido del archivo entregado

```
CASO-202310582-202310584.zip
├── PDF/
│   └── Caso_BD_2026_1.pdf
├── PBI/
│   └── CasoBDFinal.pbix
├── BD/
│   └── tarea3_bd.sql
└── README.md
```

---

## 1. Restaurar la base de datos en XAMPP

1. Iniciar **XAMPP** y asegurarse de que el servicio **Apache** y **MySQL** estén activos.
2. Abrir el navegador y entrar a `http://localhost/phpmyadmin`.
3. Crear una base de datos nueva llamada exactamente `tarea3_bd`:
   * Clic en **Nueva** (panel izquierdo).
   * Nombre: `tarea3_bd`, cotejamiento: `utf8mb4_general_ci`.
   * Clic en  **Crear** .
4. Con la base de datos seleccionada, ir a la pestaña  **Importar** .
5. Seleccionar el archivo `BD/tarea3_bd.sql` y hacer clic en  **Importar** .
6. Verificar que no aparezcan errores y que las tablas queden creadas correctamente.

---

## 2. Parámetros de conexión

| Parámetro    | Valor         |
| ------------- | ------------- |
| Host          | `127.0.0.1` |
| Puerto        | `3306`      |
| Usuario       | `root`      |
| Contraseña   | *(vacía)*  |
| Base de datos | `tarea3_bd` |

> Estos son los valores por defecto de XAMPP. Si tu instalación tiene contraseña para `root`, deberás ingresarla en el paso de conexión de Power BI.

---

## 3. Refrescar el archivo .pbix

1. Abrir `PBI/CasoBDFinal.pbix` con  **Power BI Desktop** .
2. Si aparece un aviso de credenciales o conexión fallida:
   * Ir a  **Inicio > Transformar datos > Configuración del origen de datos** .
   * Seleccionar la fuente MySQL y hacer clic en  **Cambiar credenciales** .
   * Ingresar los parámetros de la tabla anterior.
3. Hacer clic en **Inicio > Actualizar** (o `Refresh`) para recargar los datos desde la BD.
4. Verificar que ambas páginas del reporte (Dashboard 1 y Dashboard 2) muestren datos correctamente.
