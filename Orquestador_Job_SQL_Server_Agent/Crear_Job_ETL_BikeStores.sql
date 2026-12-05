/*
Descripcion: Crea el Job_ETL_BikeStores en SQL Server Agent (orquestador).
Objetivo: Ejecutar automaticamente todos los dias el ETL y procesar el cubo.
Entrada: Proyecto ETL_BikeStores publicado en /SSISDB/BikeStores y cubo
        Cubo_BikeStores implementado en Analysis Services (ALICE_ARIAS).
Salida: Job con 2 pasos y un horario diario a las 2:00 a. m.
        Paso 1: Ejecutar Paquete Principal (actualiza BikeStoresDW).
        Paso 2: Procesar Cubo (actualiza el cubo con los datos nuevos).
Restricciones: SQL Server Agent debe estar encendido. NT SERVICE\SQLSERVERAGENT
            debe ser administrador de Analysis Services para el paso 2.
            Si el job ya existe, hay que borrarlo antes de correr este script.
*/
USE [msdb];


GO
BEGIN TRANSACTION;

DECLARE @ReturnCode AS INT;

SELECT	@ReturnCode = 0;

/* Crea la categoria del job si no existe. */
IF NOT EXISTS (SELECT	name
				FROM		msdb.dbo.syscategories
				WHERE	name = N'[Uncategorized (Local)]'
						AND category_class = 1)
	BEGIN
		EXECUTE @ReturnCode = msdb.dbo.sp_add_category @class = N'JOB', @type = N'LOCAL', @name = N'[Uncategorized (Local)]';
		IF (@@ERROR <> 0
			OR @ReturnCode <> 0)
			GOTO QuitWithRollback;
	END

/* Crea el job. */
DECLARE @jobId AS BINARY (16);

EXECUTE @ReturnCode = msdb.dbo.sp_add_job @job_name = N'Job_ETL_BikeStores', @enabled = 1, @notify_level_eventlog = 0, @notify_level_email = 0, @notify_level_netsend = 0, @notify_level_page = 0, @delete_level = 0, @description = N'Ejecuta todo el ETL de BikeStores hacia BikeStoresDW', @category_name = N'[Uncategorized (Local)]', @owner_login_name = N'Alice_Arias\arias', @job_id = @jobId OUTPUT;

IF (@@ERROR <> 0
	OR @ReturnCode <> 0)
	GOTO QuitWithRollback;

/* Paso 1: ejecuta el paquete principal del ETL desde el catalogo SSISDB.
   Si sale bien, sigue al paso 2 (on_success_action = 3).
   Si falla, detiene el job (on_fail_action = 2). */
EXECUTE @ReturnCode = msdb.dbo.sp_add_jobstep @job_id = @jobId, @step_name = N'Ejecutar Paquete Principal', @step_id = 1, @cmdexec_success_code = 0, @on_success_action = 3, @on_success_step_id = 0, @on_fail_action = 2, @on_fail_step_id = 0, @retry_attempts = 0, @retry_interval = 0, @os_run_priority = 0, @subsystem = N'SSIS', @command = N'/ISSERVER "\"\SSISDB\BikeStores\ETL_BikeStores\Paquete_Principal.dtsx\"" /SERVER "\"ALICE_ARIAS\"" /Par "\"$ServerOption::LOGGING_LEVEL(Int16)\"";1 /Par "\"$ServerOption::SYNCHRONIZED(Boolean)\"";True /CALLERINFO SQLAGENT /REPORTING E', @database_name = N'master', @flags = 0;

IF (@@ERROR <> 0
	OR @ReturnCode <> 0)
	GOTO QuitWithRollback;

/* Paso 2: procesa completo el cubo (ProcessFull) en Analysis Services.
   Al terminar, cierra el job reportando exito (on_success_action = 1). */
EXECUTE @ReturnCode = msdb.dbo.sp_add_jobstep @job_id = @jobId, @step_name = N'Procesar Cubo', @step_id = 2, @cmdexec_success_code = 0, @on_success_action = 1, @on_success_step_id = 0, @on_fail_action = 2, @on_fail_step_id = 0, @retry_attempts = 0, @retry_interval = 0, @os_run_priority = 0, @subsystem = N'ANALYSISCOMMAND', @command = N'<Process xmlns="http://schemas.microsoft.com/analysisservices/2003/engine">
  <Object>
    <DatabaseID>Cubo_BikeStores</DatabaseID>
  </Object>
  <Type>ProcessFull</Type>
</Process>', @server = N'ALICE_ARIAS', @database_name = N'master', @flags = 0;

IF (@@ERROR <> 0
	OR @ReturnCode <> 0)
	GOTO QuitWithRollback;

/* El job empieza siempre en el paso 1. */
EXECUTE @ReturnCode = msdb.dbo.sp_update_job @job_id = @jobId, @start_step_id = 1;

IF (@@ERROR <> 0
	OR @ReturnCode <> 0)
	GOTO QuitWithRollback;

/* Horario: todos los dias (freq_type = 4) a las 2:00:00 a. m. (active_start_time = 20000). */
EXECUTE @ReturnCode = msdb.dbo.sp_add_jobschedule @job_id = @jobId, @name = N'Diario 2 AM', @enabled = 1, @freq_type = 4, @freq_interval = 1, @freq_subday_type = 1, @freq_subday_interval = 0, @freq_relative_interval = 0, @freq_recurrence_factor = 0, @active_start_date = 20261129, @active_end_date = 99991231, @active_start_time = 20000, @active_end_time = 235959, @schedule_uid = N'c1c723fa-7b52-4774-abf4-ce74a50607bf';

IF (@@ERROR <> 0
	OR @ReturnCode <> 0)
	GOTO QuitWithRollback;

/* Asigna el job al servidor local. */
EXECUTE @ReturnCode = msdb.dbo.sp_add_jobserver @job_id = @jobId, @server_name = N'(local)';

IF (@@ERROR <> 0
	OR @ReturnCode <> 0)
	GOTO QuitWithRollback;

/* Si todo salio bien, guarda los cambios; si algo fallo, los deshace. */
COMMIT TRANSACTION;

GOTO EndSave;

QuitWithRollback:

IF (@@TRANCOUNT > 0)
	ROLLBACK;

EndSave: