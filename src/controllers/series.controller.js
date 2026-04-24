const pool = require('../config/db');
const { validateSeries, sanitizeSortField, sanitizeOrder } = require('../utils/validators');

async function getAllSeries(req, res, next) {
  try {
    const page = Math.max(1, parseInt(req.query.page, 10) || 1);
    const limit = Math.min(100, Math.max(1, parseInt(req.query.limit, 10) || 10));
    const offset = (page - 1) * limit;

    const { q, status, genre, sort, order } = req.query;
    const sortField = sanitizeSortField(sort);
    const sortOrder = sanitizeOrder(order);

    const conditions = [];
    const params = [];
    let idx = 1;

    if (q) {
      conditions.push(`title ILIKE $${idx++}`);
      params.push(`%${q}%`);
    }
    if (status) {
      conditions.push(`status = $${idx++}`);
      params.push(status);
    }
    if (genre) {
      conditions.push(`genre ILIKE $${idx++}`);
      params.push(`%${genre}%`);
    }

    const where = conditions.length > 0 ? `WHERE ${conditions.join(' AND ')}` : '';

    const countResult = await pool.query(
      `SELECT COUNT(*) FROM series ${where}`,
      params
    );
    const total = parseInt(countResult.rows[0].count, 10);

    const dataResult = await pool.query(
      `SELECT * FROM series ${where} ORDER BY ${sortField} ${sortOrder} LIMIT $${idx++} OFFSET $${idx++}`,
      [...params, limit, offset]
    );

    res.json({
      data: dataResult.rows,
      pagination: {
        page,
        limit,
        total,
        totalPages: Math.ceil(total / limit) || 1,
      },
    });
  } catch (err) {
    next(err);
  }
}

async function getSeriesById(req, res, next) {
  try {
    const result = await pool.query('SELECT * FROM series WHERE id = $1', [req.params.id]);

    if (result.rows.length === 0) {
      return res.status(404).json({ error: 'Series not found' });
    }

    res.json(result.rows[0]);
  } catch (err) {
    next(err);
  }
}

async function createSeries(req, res, next) {
  try {
    const { title, description, genre, status, rating, image_url, release_year } = req.body;

    const errors = validateSeries(req.body, false);
    if (errors.length > 0) {
      return res.status(400).json({ error: 'Validation error', details: errors });
    }

    const result = await pool.query(
      `INSERT INTO series (title, description, genre, status, rating, image_url, release_year)
       VALUES ($1, $2, $3, $4, $5, $6, $7)
       RETURNING *`,
      [
        title.trim(),
        description ? description.trim() : null,
        genre.trim(),
        status,
        rating !== undefined && rating !== null && rating !== '' ? parseFloat(rating) : null,
        image_url ? image_url.trim() : null,
        release_year !== undefined && release_year !== null && release_year !== ''
          ? parseInt(release_year, 10)
          : null,
      ]
    );

    res.status(201).json(result.rows[0]);
  } catch (err) {
    next(err);
  }
}

async function updateSeries(req, res, next) {
  try {
    const { id } = req.params;

    const existing = await pool.query('SELECT * FROM series WHERE id = $1', [id]);
    if (existing.rows.length === 0) {
      return res.status(404).json({ error: 'Series not found' });
    }

    const errors = validateSeries(req.body, true);
    if (errors.length > 0) {
      return res.status(400).json({ error: 'Validation error', details: errors });
    }

    const cur = existing.rows[0];
    const { title, description, genre, status, rating, image_url, release_year } = req.body;

    const newTitle = title !== undefined ? title.trim() : cur.title;
    const newDescription = description !== undefined
      ? (description ? description.trim() : null)
      : cur.description;
    const newGenre = genre !== undefined ? genre.trim() : cur.genre;
    const newStatus = status !== undefined ? status : cur.status;
    const newRating = rating !== undefined
      ? (rating === null || rating === '' ? null : parseFloat(rating))
      : cur.rating;
    const newImageUrl = image_url !== undefined
      ? (image_url ? image_url.trim() : null)
      : cur.image_url;
    const newReleaseYear = release_year !== undefined
      ? (release_year === null || release_year === '' ? null : parseInt(release_year, 10))
      : cur.release_year;

    const result = await pool.query(
      `UPDATE series
         SET title = $1, description = $2, genre = $3, status = $4,
             rating = $5, image_url = $6, release_year = $7
       WHERE id = $8
       RETURNING *`,
      [newTitle, newDescription, newGenre, newStatus, newRating, newImageUrl, newReleaseYear, id]
    );

    res.json(result.rows[0]);
  } catch (err) {
    next(err);
  }
}

async function deleteSeries(req, res, next) {
  try {
    const result = await pool.query(
      'DELETE FROM series WHERE id = $1 RETURNING id',
      [req.params.id]
    );

    if (result.rows.length === 0) {
      return res.status(404).json({ error: 'Series not found' });
    }

    res.status(204).send();
  } catch (err) {
    next(err);
  }
}

module.exports = { getAllSeries, getSeriesById, createSeries, updateSeries, deleteSeries };
