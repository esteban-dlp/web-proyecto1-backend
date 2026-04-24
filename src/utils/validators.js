const VALID_STATUSES = ['watching', 'completed', 'planned', 'dropped'];
const VALID_SORT_FIELDS = ['title', 'genre', 'status', 'rating', 'release_year', 'created_at', 'updated_at'];
const VALID_ORDER_VALUES = ['asc', 'desc'];

/**
 * Validates series input data.
 * @param {object} data - The request body.
 * @param {boolean} isUpdate - If true, only validates fields that are present.
 * @returns {string[]} Array of error messages (empty if valid).
 */
function validateSeries(data, isUpdate = false) {
  const errors = [];

  if (!isUpdate || data.title !== undefined) {
    if (!data.title || typeof data.title !== 'string' || data.title.trim() === '') {
      errors.push('Title is required and cannot be empty');
    }
  }

  if (!isUpdate || data.genre !== undefined) {
    if (!data.genre || typeof data.genre !== 'string' || data.genre.trim() === '') {
      errors.push('Genre is required and cannot be empty');
    }
  }

  if (!isUpdate || data.status !== undefined) {
    if (!data.status) {
      errors.push('Status is required');
    } else if (!VALID_STATUSES.includes(data.status)) {
      errors.push(`Status must be one of: ${VALID_STATUSES.join(', ')}`);
    }
  }

  if (data.rating !== undefined && data.rating !== null && data.rating !== '') {
    const rating = parseFloat(data.rating);
    if (isNaN(rating) || rating < 0 || rating > 10) {
      errors.push('Rating must be a number between 0 and 10');
    }
  }

  if (data.release_year !== undefined && data.release_year !== null && data.release_year !== '') {
    const year = parseInt(data.release_year, 10);
    if (isNaN(year) || year < 1900 || year > 2100) {
      errors.push('Release year must be between 1900 and 2100');
    }
  }

  if (data.image_url !== undefined && data.image_url !== null && data.image_url !== '') {
    if (typeof data.image_url !== 'string' || data.image_url.trim() === '') {
      errors.push('Image URL cannot be empty');
    } else {
      try {
        const url = new URL(data.image_url);
        if (!['http:', 'https:'].includes(url.protocol)) {
          errors.push('Image URL must use http or https');
        }
      } catch {
        errors.push('Image URL must be a valid http or https URL');
      }
    }
  }

  return errors;
}

function sanitizeSortField(sort) {
  return VALID_SORT_FIELDS.includes(sort) ? sort : 'created_at';
}

function sanitizeOrder(order) {
  const normalized = (order || '').toLowerCase();
  return VALID_ORDER_VALUES.includes(normalized) ? normalized : 'desc';
}

module.exports = { validateSeries, sanitizeSortField, sanitizeOrder, VALID_STATUSES };
