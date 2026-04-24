// eslint-disable-next-line no-unused-vars
function errorMiddleware(err, req, res, next) {
  console.error('[Error]', err.stack || err.message || err);

  const status = err.status || err.statusCode || 500;
  const message = status === 500 ? 'Internal server error' : err.message;

  res.status(status).json({ error: message });
}

module.exports = errorMiddleware;
