const express = require('express');
const router = express.Router();
const {
  getAllSeries,
  getSeriesById,
  createSeries,
  updateSeries,
  deleteSeries,
} = require('../controllers/series.controller');

router.get('/', getAllSeries);
router.get('/:id', getSeriesById);
router.post('/', createSeries);
router.put('/:id', updateSeries);
router.delete('/:id', deleteSeries);

module.exports = router;
