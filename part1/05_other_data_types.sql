DROP TABLE IF EXISTS basics.app_events;

CREATE TABLE basics.app_events(

    --UUID - random uuid
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    event_name TEXT NOT NULL,

    -- JSONB - stores json data in binary optimized data
    metadata JSONB DEFAULT '{}'::jsonb,
    created_at TIMESTAMP DEFAULT NOW()

);

INSERT INTO basics.app_events (event_name, metadata)
VALUES
('sign_up', '{"browser" : "chrome"}'),
('sign_in', '{"user" : "trent"}');

-- SELECT * FROM basics.app_events;

-- select metadata and return as text, where metadata is browser
SELECT 
event_name, 
metadata ->> 'browser' AS browser
FROM basics.app_events
WHERE metadata ? 'browser'
