-- Ajoute les colonnes job2 / job3 a une base existante
Core.Migrations = Core.Migrations or {}
Core.Migrations['v1.16.3'] = Core.Migrations['v1.16.3'] or {}

Core.Migrations['v1.16.3'].multiJob = function()
    local schema = xLib.schema

    schema.ensureColumn('users', 'job2', "VARCHAR(20) NULL DEFAULT 'unemployed' AFTER `job_grade`")
    schema.ensureColumn('users', 'job2_grade', 'INT NULL DEFAULT 0 AFTER `job2`')
    schema.ensureColumn('users', 'job3', "VARCHAR(20) NULL DEFAULT 'unemployed' AFTER `job2_grade`")
    schema.ensureColumn('users', 'job3_grade', 'INT NULL DEFAULT 0 AFTER `job3`')

    return false -- pas de redemarrage requis
end
