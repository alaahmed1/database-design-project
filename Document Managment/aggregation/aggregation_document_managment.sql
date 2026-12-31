USE document_management;

-- 1. All documents
SELECT COUNT(*) AS document_count
FROM document;

-- 2. Version number above 0
SELECT COUNT(*) AS document_count
FROM document
WHERE current_version_no > 0;

-- 3. Different creators
SELECT COUNT(DISTINCT created_by) AS creator_count
FROM document;

-- 4. Documents per folder
SELECT folder_id, COUNT(*) AS document_count
FROM document
GROUP BY folder_id
ORDER BY document_count, folder_id;

-- 5a. Lowest and highest version
SELECT MIN(current_version_no) AS min_version,
       MAX(current_version_no) AS max_version
FROM document;

-- 5b. Overall average
SELECT AVG(version_number * 1.0) AS average_version
FROM document_version;

-- 5c. Average per document
SELECT document_id, AVG(version_number * 1.0) AS average_version
FROM document_version
GROUP BY document_id
ORDER BY document_id;

-- 6. Average above 1
SELECT document_id, AVG(version_number * 1.0) AS average_version
FROM document_version
GROUP BY document_id
HAVING AVG(version_number * 1.0) > 1
ORDER BY document_id;

-- 7. Versions 2 and up
SELECT document_id, COUNT(*) AS version_count
FROM document_version
WHERE version_number >= 2
GROUP BY document_id
ORDER BY document_id;

-- 8. More than one version
SELECT document_id, COUNT(*) AS version_count
FROM document_version
GROUP BY document_id
HAVING COUNT(*) > 1
ORDER BY document_id;

-- 9. Order by the alias
SELECT folder_id, COUNT(*) AS document_count
FROM document
GROUP BY folder_id
ORDER BY document_count DESC, folder_id;

-- 10a. Filter in WHERE
SELECT f.folder_id, d.title AS document_title
FROM folder f
LEFT JOIN document d ON f.folder_id = d.folder_id
WHERE d.title LIKE 'A%'
ORDER BY f.folder_id;

-- 10b. Filter in ON
SELECT f.folder_id, d.title AS document_title
FROM folder f
LEFT JOIN document d
       ON f.folder_id = d.folder_id AND d.title LIKE 'A%'
ORDER BY f.folder_id;

-- 11. Top two folders
SELECT TOP 2 folder_id, COUNT(*) AS document_count
FROM document
GROUP BY folder_id
ORDER BY document_count DESC, folder_id;

-- 12a. Broken query: gives "Invalid column name"
SELECT d.folder_id, COUNT(*) AS document_count
FROM document d
WHERE document_count > 0
GROUP BY d.folder_id;

-- 12b. Fixed query
SELECT d.folder_id, COUNT(*) AS document_count
FROM document d
GROUP BY d.folder_id
HAVING COUNT(*) > 0
ORDER BY d.folder_id;