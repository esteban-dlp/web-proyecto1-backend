-- ============================================================
-- SERIES TRACKER — Supabase PostgreSQL Schema
-- Compatible con el editor SQL de Supabase
-- ============================================================


-- ------------------------------------------------------------
-- SECTION 1: Suelte los objetos existentes de forma segura.
-- ------------------------------------------------------------

-- Primero, elimina la tabla (esto también elimina cualquier disparador asociado).
DROP TABLE IF EXISTS series CASCADE;

-- Elimina la función una vez que la tabla haya desaparecido.
DROP FUNCTION IF EXISTS fn_set_updated_at() CASCADE;


-- ------------------------------------------------------------
-- SECTION 2: Crear la tabla de series
-- ------------------------------------------------------------

CREATE TABLE series (
    id           UUID          PRIMARY KEY DEFAULT gen_random_uuid(),
    title        TEXT          NOT NULL,
    description  TEXT,
    genre        TEXT          NOT NULL,
    status       TEXT          NOT NULL,
    rating       NUMERIC(3, 1),
    image_url    TEXT,
    release_year INTEGER,
    created_at   TIMESTAMPTZ   NOT NULL DEFAULT now(),
    updated_at   TIMESTAMPTZ   NOT NULL DEFAULT now(),

    -- ------------------------------------------------------------
    -- SECTION 3: CHECK restricciones
    -- ------------------------------------------------------------

    CONSTRAINT chk_status
        CHECK (status IN ('watching', 'completed', 'planned', 'dropped')),

    CONSTRAINT chk_rating
        CHECK (rating IS NULL OR (rating >= 0 AND rating <= 10)),

    CONSTRAINT chk_release_year
        CHECK (release_year IS NULL OR (release_year >= 1900 AND release_year <= 2100))
);


-- ------------------------------------------------------------
-- SECTION 4: Actualizar automáticamente updated_at cuando haya cambios en la fila
-- ------------------------------------------------------------

-- Función que establece updated_at a la marca de tiempo actual.
CREATE OR REPLACE FUNCTION fn_set_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = now();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Disparador que activa la función antes de cualquier UPDATE en la serie
CREATE TRIGGER trg_series_updated_at
BEFORE UPDATE ON series
FOR EACH ROW
EXECUTE FUNCTION fn_set_updated_at();


-- ------------------------------------------------------------
-- SECTION 5: Índices para búsqueda y clasificación
-- ------------------------------------------------------------

CREATE INDEX idx_series_title       ON series (title);
CREATE INDEX idx_series_genre       ON series (genre);
CREATE INDEX idx_series_status      ON series (status);
CREATE INDEX idx_series_rating      ON series (rating DESC NULLS LAST);
CREATE INDEX idx_series_created_at  ON series (created_at DESC);


-- ------------------------------------------------------------
-- SECTION 6: Ejemplos - 25 Series 
-- ------------------------------------------------------------

INSERT INTO series (
    title,
    description,
    genre,
    status,
    rating,
    image_url,
    release_year
) VALUES
(
    'Breaking Bad',
    'A chemistry teacher becomes involved in the criminal world after a life-changing diagnosis.',
    'Crime Drama',
    'completed',
    9.5,
    'https://image.tmdb.org/t/p/w500/ztkUQFLlC19CCMYHW9o1zWhJRNq.jpg',
    2008
),
(
    'Better Call Saul',
    'A struggling lawyer slowly transforms into the morally flexible attorney known as Saul Goodman.',
    'Crime Drama',
    'completed',
    8.9,
    'https://image.tmdb.org/t/p/w500/fC2HDm5t0kHl7mTm7jxMR31b7by.jpg',
    2015
),
(
    'Stranger Things',
    'A group of kids uncover supernatural events and government secrets in their small town.',
    'Sci-Fi Horror',
    'watching',
    8.7,
    'https://image.tmdb.org/t/p/w500/49WJfeN0moxb9IPfGn8AIqMGskD.jpg',
    2016
),
(
    'Dark',
    'A missing child reveals a complex mystery involving time travel and several connected families.',
    'Mystery Thriller',
    'completed',
    8.8,
    'https://image.tmdb.org/t/p/w500/apbrbWs8M9lyOpJYU5WXrpFbk1Z.jpg',
    2017
),
(
    'Chernobyl',
    'A dramatization of the nuclear disaster and the people who tried to uncover the truth.',
    'Historical Drama',
    'completed',
    9.4,
    'https://image.tmdb.org/t/p/w500/hlLXt2tOPT6RRnjiUmoxyG1LTFi.jpg',
    2019
),
(
    'The Last of Us',
    'A survivor escorts a young girl across a dangerous post-apocalyptic world.',
    'Post-Apocalyptic Drama',
    'completed',
    8.8,
    'https://image.tmdb.org/t/p/w500/uKvVjHNqB5VmOrdxqAt2F7J78ED.jpg',
    2023
),
(
    'Arcane',
    'Two sisters are separated by conflict between a wealthy city and an oppressed underground.',
    'Animation Action',
    'completed',
    9.0,
    'https://image.tmdb.org/t/p/w500/abf8tHznhSvl9BAElD2cQeRr7do.jpg',
    2021
),
(
    'Severance',
    'Office workers discover the disturbing truth behind a procedure that separates work and personal memories.',
    'Sci-Fi Thriller',
    'watching',
    8.7,
    'https://image.tmdb.org/t/p/w500/lFf6LLrQjYldcZItzOkGmMMigP7.jpg',
    2022
),
(
    'The Crown',
    'A historical drama following the reign of Queen Elizabeth II and the events surrounding the British monarchy.',
    'Historical Drama',
    'watching',
    8.6,
    'https://image.tmdb.org/t/p/w500/1M876KPjulVwppEpldhdc8V4o68.jpg',
    2016
),
(
    'Black Mirror',
    'An anthology series exploring technology, society, and the darker side of human behavior.',
    'Sci-Fi Anthology',
    'planned',
    8.8,
    'https://image.tmdb.org/t/p/w500/7PRddO7z7mcPi21nZTCMGShAyy1.jpg',
    2011
),
(
    'House of the Dragon',
    'A succession conflict within House Targaryen threatens to divide the realm.',
    'Fantasy Drama',
    'watching',
    8.4,
    'https://image.tmdb.org/t/p/w500/z2yahl2uefxDCl0nogcRBstwruJ.jpg',
    2022
),
(
    'Game of Thrones',
    'Noble families compete for control of the Iron Throne while a greater threat rises in the north.',
    'Fantasy Drama',
    'completed',
    9.2,
    'https://image.tmdb.org/t/p/w500/1XS1oqL89opfnbLl8WnZY1O1uJx.jpg',
    2011
),
(
    'The Boys',
    'A group of vigilantes exposes corrupt superheroes who abuse their fame and power.',
    'Action Superhero',
    'planned',
    8.6,
    'https://image.tmdb.org/t/p/w500/stTEycfG9928HYGEISBFaG1ngjM.jpg',
    2019
),
(
    'Invincible',
    'A teenager develops superpowers and discovers difficult truths about his father and his world.',
    'Animation Superhero',
    'watching',
    8.7,
    'https://image.tmdb.org/t/p/w500/dMOpdkrDC5dQxqNydgKxXjBKyAc.jpg',
    2021
),
(
    'Peaky Blinders',
    'A crime family in post-war Birmingham expands its power while facing enemies and political tension.',
    'Crime Drama',
    'completed',
    8.8,
    'https://image.tmdb.org/t/p/w500/vUUqzWa2LnHIVqkaKVlVGkVcZIW.jpg',
    2013
),
(
    'The Mandalorian',
    'A bounty hunter travels through the galaxy while protecting a mysterious child.',
    'Sci-Fi Adventure',
    'completed',
    8.7,
    'https://image.tmdb.org/t/p/w500/eU1i6eHXlzMOlEq0ku1Rzq7Y4wA.jpg',
    2019
),
(
    'Loki',
    'Loki is taken by an organization that monitors timelines after escaping with the Tesseract.',
    'Sci-Fi Fantasy',
    'watching',
    8.2,
    'https://image.tmdb.org/t/p/w500/kEl2t3OhXc3Zb9FBh1AuYzRTgZp.jpg',
    2021
),
(
    'Daredevil',
    'A blind lawyer fights crime in court by day and as a masked vigilante by night.',
    'Action Crime',
    'completed',
    8.6,
    'https://image.tmdb.org/t/p/w500/QWbPaDxiB6LW2LjASknzYBvjMj.jpg',
    2015
),
(
    'Fallout',
    'Survivors leave underground vaults and face the strange dangers of a post-nuclear world.',
    'Sci-Fi Adventure',
    'watching',
    8.4,
    'https://image.tmdb.org/t/p/w500/AnsSKR9LuK0T9bAOcPVA3PUvyWj.jpg',
    2024
),
(
    'The Queen''s Gambit',
    'A young chess prodigy rises through the competitive chess world while facing personal challenges.',
    'Drama',
    'completed',
    8.5,
    'https://image.tmdb.org/t/p/w500/zU0htwkhNvBQdVSIKB9s6hgVeFK.jpg',
    2020
),
(
    'Friends',
    'Six friends in New York navigate relationships, work, and everyday life.',
    'Comedy',
    'completed',
    8.9,
    'https://image.tmdb.org/t/p/w500/f496cm9enuEsZkSPzCwnTESEK5s.jpg',
    1994
),
(
    'The Walking Dead',
    'A group of survivors tries to stay alive after a zombie outbreak changes the world.',
    'Horror Drama',
    'dropped',
    8.1,
    'https://image.tmdb.org/t/p/w500/xf9wuDcqlUPWABZNeDKPbZUjWx0.jpg',
    2010
),
(
    'Squid Game',
    'Players in financial trouble enter a dangerous competition built around children''s games.',
    'Survival Thriller',
    'completed',
    8.0,
    'https://image.tmdb.org/t/p/w500/dDlEmu3EZ0Pgg93K2SVNLCjCSvE.jpg',
    2021
),
(
    'The Witcher',
    'A monster hunter struggles to find his place in a world where people can be more dangerous than beasts.',
    'Fantasy Adventure',
    'planned',
    8.0,
    'https://image.tmdb.org/t/p/w500/7vjaCdMw15FEbXyLQTVa04URsPm.jpg',
    2019
),
(
    'Mr. Robot',
    'A cybersecurity engineer becomes involved with a hacker group aiming to change the world.',
    'Psychological Thriller',
    'completed',
    8.5,
    'https://image.tmdb.org/t/p/w500/oKIBhzZzDX07SoE2bOLhq2EE8rf.jpg',
    2015
);

-- ------------------------------------------------------------
-- SECTION 7: Verificacion
-- ------------------------------------------------------------

SELECT
    id,
    title,
    genre,
    status,
    rating,
    release_year,
    created_at
FROM series
ORDER BY rating DESC NULLS LAST;