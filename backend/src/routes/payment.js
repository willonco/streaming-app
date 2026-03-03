const express = require('express');
const router = express.Router();
const paymentService = require('../services/paymentService');

// Plans configuration
const PLANS = {
  monthly: {
    name: 'Mensal',
    price: 29.90,
    duration: 30, // days
  },
  quarterly: {
    name: 'Trimestral',
    price: 69.90,
    duration: 90,
  },
  yearly: {
    name: 'Anual',
    price: 199.90,
    duration: 365,
  },
};

// Create PIX payment
router.post('/pix', async (req, res) => {
  try {
    const { plan, email } = req.body;
    
    const planConfig = PLANS[plan];
    if (!planConfig) {
      return res.status(400).json({ error: 'Invalid plan' });
    }
    
    const payment = await paymentService.createPayment(
      planConfig.price,
      email,
      planConfig.name
    );
    
    res.json({
      success: true,
      paymentId: payment.id,
      status: payment.status,
      qrCode: payment.pixQrCode,
      qrCodeBase64: payment.pixCopyPaste,
    });
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

// Get payment status
router.get('/status/:paymentId', async (req, res) => {
  try {
    const status = await paymentService.getPaymentStatus(req.params.paymentId);
    res.json(status);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

// Get available plans
router.get('/plans', (req, res) => {
  res.json(PLANS);
});

module.exports = router;
