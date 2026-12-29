-- 1. All user columns (4 rows)
SELECT * FROM [user];

-- 2. Folder names, A to Z
SELECT folder_name AS folder_name
FROM folder
ORDER BY folder_name ASC;

-- 3. Root folders
SELECT * FROM folder
WHERE parent_folder_id IS NULL;

-- 4. Folders in department 1
SELECT * FROM folder
WHERE department_id = 1;

-- 5. Documents by user 2, sorted by title
SELECT * FROM document
WHERE created_by = 2
ORDER BY title ASC;

-- 6. Version number above 0
SELECT * FROM document
WHERE current_version_no > 0;

-- 7. Titles that start with A
SELECT * FROM document
WHERE title LIKE 'A%';

-- 8. Titles that contain o
SELECT * FROM document
WHERE title LIKE '%o%';

-- 9. Names that end with n
SELECT * FROM [user]
WHERE first_name LIKE '%n';

-- 10. View shares, sorted by document
SELECT * FROM document_share
WHERE permission_level = 'View'
ORDER BY document_id ASC;

-- 11. Top 2 documents by version number
SELECT TOP 2 * FROM document
ORDER BY current_version_no DESC;

-- 12. Latest version of document 200
SELECT TOP 1 * FROM document_version
WHERE document_id = 200
ORDER BY version_number DESC;