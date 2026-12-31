USE lab_loan;

-- Uji kekangan (jangka ralat / error)
INSERT INTO categories (name) VALUES ('Multimedia');
UPDATE equipment SET quantity = -1 WHERE id = 1;
DELETE FROM categories WHERE id = 1;

-- Jadual ke-5: maintenance
CREATE TABLE maintenance (
  id INT AUTO_INCREMENT PRIMARY KEY,
  equipment_id INT NOT NULL,
  maintenance_date DATE NOT NULL,
  notes VARCHAR(255),
  cost DECIMAL(8,2) NOT NULL DEFAULT 0.00 CHECK (cost >= 0),
  FOREIGN KEY (equipment_id) REFERENCES equipment(id) ON DELETE RESTRICT
) ENGINE=InnoDB;

INSERT INTO maintenance (equipment_id, maintenance_date, notes, cost) VALUES
  (1, '2026-12-15', 'Kalibrasi penguji kabel', 45.00),
  (7, '2026-12-18', 'Tukar bateri dan bersihkan lensa', 120.50);