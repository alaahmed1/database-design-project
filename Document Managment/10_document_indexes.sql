-- Step 10. Document Management System indexes for SQL Server
-- Run section A once after creating the ten tables. Section B is read-only.
-- Keep the CREATE INDEX statements in the main DDL file.
USE [document_management];
GO

-- A. Create 12 foreign key indexes and 2 document search indexes.
-- Look up users by role or department.
CREATE INDEX idx_user_role_id ON dbo.[user](role_id);
CREATE INDEX idx_user_department_id ON dbo.[user](department_id);

-- Find groups in a department and memberships for a user.
-- UNIQUE (group_id, user_id) already supports searches by group_id.
CREATE INDEX idx_user_group_department_id ON dbo.user_group(department_id);
CREATE INDEX idx_group_member_user_id ON dbo.group_member(user_id);

-- Find folders by department or creator.
-- UNIQUE (parent_folder_id, folder_name) already supports browsing a folder.
CREATE INDEX idx_folder_department_id ON dbo.folder(department_id);
CREATE INDEX idx_folder_created_by ON dbo.folder(created_by);

-- Browse documents in a folder, find an author's documents, or filter by status or date.
CREATE INDEX idx_document_folder_id ON dbo.document(folder_id);
CREATE INDEX idx_document_created_by ON dbo.document(created_by);
CREATE INDEX idx_document_status ON dbo.document(status);
CREATE INDEX idx_document_created_at ON dbo.document(created_at);

-- Find uploads by user. UNIQUE (document_id, version_number) covers version lookup.
CREATE INDEX idx_document_version_uploaded_by ON dbo.document_version(uploaded_by);

-- Find documents received or shared by a user.
-- UNIQUE (document_id, user_id) already supports a document's share list.
CREATE INDEX idx_document_share_user_id ON dbo.document_share(user_id);
CREATE INDEX idx_document_share_shared_by ON dbo.document_share(shared_by);

-- Find locks held by a user. UNIQUE (document_id) already covers lock checks.
CREATE INDEX idx_document_lock_locked_by ON dbo.document_lock(locked_by);
GO

-- B. Read-only checks. You can rerun this section independently.
-- 1. Expect 14 rows if these are your only manually named idx_ indexes.
SELECT t.name AS table_name, i.name AS index_name, c.name AS first_column
FROM sys.tables AS t
JOIN sys.indexes AS i ON i.object_id = t.object_id
JOIN sys.index_columns AS ic
    ON ic.object_id = i.object_id AND ic.index_id = i.index_id
JOIN sys.columns AS c
    ON c.object_id = t.object_id AND c.column_id = ic.column_id
WHERE t.schema_id = SCHEMA_ID('dbo')
  AND i.name LIKE 'idx[_]%'
  AND ic.key_ordinal = 1
  AND i.is_disabled = 0
  AND i.is_hypothetical = 0
ORDER BY t.name, i.name;

-- 2. All foreign keys in this design are single-column keys.
-- Expect 17 rows. Each should show Covered, including the five UNIQUE cases.
SELECT t.name AS table_name, c.name AS fk_column, fk.name AS foreign_key_name,
       CASE WHEN EXISTS (
           SELECT 1 FROM sys.index_columns AS ic
           JOIN sys.indexes AS i
             ON i.object_id = ic.object_id AND i.index_id = ic.index_id
           WHERE ic.object_id = t.object_id
             AND ic.column_id = c.column_id
             AND ic.key_ordinal = 1
             AND i.is_disabled = 0 AND i.has_filter = 0
             AND i.is_hypothetical = 0
       ) THEN 'Covered' ELSE 'Missing index' END AS index_coverage
FROM sys.foreign_keys AS fk
JOIN sys.foreign_key_columns AS fc ON fc.constraint_object_id = fk.object_id
JOIN sys.tables AS t ON t.object_id = fc.parent_object_id
JOIN sys.columns AS c ON c.object_id = t.object_id AND c.column_id = fc.parent_column_id
WHERE t.schema_id = SCHEMA_ID('dbo')
ORDER BY t.name, c.name;
GO
