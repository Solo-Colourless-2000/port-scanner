-- Create the lab events table.
CREATE TABLE lab_events (
    id INTEGER PRIMARY KEY,
    event_type TEXT NOT NULL,
    details TEXT NOT NULL
);

-- Insert sample event records.
INSERT INTO lab_events (id, event_type, details)
VALUES
  (1, 'startup', 'Service started')
  (2, 'shutdown', 'Service stopped')
  (3, 'maintenance', 'Maintenance completed')