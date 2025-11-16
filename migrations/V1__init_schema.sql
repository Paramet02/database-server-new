-- ===================================================================
-- Flyway Migration สำหรับสร้าง Table Metadata ของไฟล์
-- ===================================================================

CREATE TABLE IF NOT EXISTS files_metadata (
    id SERIAL PRIMARY KEY,
    filename VARCHAR(255) NOT NULL,
    filesize BIGINT NOT NULL,
    owner_username VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- --- โค้ดที่แก้ไข ---
-- ให้สิทธิ์ (GRANT) กับ user ที่ใช้เชื่อมต่อ
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE files_metadata TO nextcloud_app;