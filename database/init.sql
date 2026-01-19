CREATE TABLE IF NOT EXISTS data_produk (
    id SERIAL PRIMARY KEY,
    nama_produk VARCHAR(255) NOT NULL,
    deskripsi TEXT,
    is_public BOOLEAN DEFAULT true
);

INSERT INTO data_produk (nama_produk, deskripsi, is_public) VALUES 
('Dell PowerEdge R750', 'Server rackmount performa tinggi.', true),
('Cisco Catalyst 9200', 'Switch Managed Layer-3.', true),
('Root Credentials Vault', 'File password root (RAHASIA).', false),
('MacBook Pro M3 Max', 'Laptop Lead Developer.', true),
('AWS Production Keys', 'Kunci akses cloud AWS (RAHASIA).', false),
('Logitech MX Master 3S', 'Mouse wireless.', true);