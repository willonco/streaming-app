const axios = require('axios');

/**
 * Payment Service - PIX via MercadoPago
 */
class PaymentService {
  
  constructor() {
    this.mercadoPagoUrl = 'https://api.mercadopago.com/v1';
    this.accessToken = process.env.MERCADO_PAGO_ACCESS_TOKEN;
  }
  
  /**
   * Create PIX payment
   */
  async createPayment(amount, email, plan) {
    try {
      const response = await axios.post(
        `${this.mercadoPagoUrl}/payments`,
        {
          transaction_amount: amount,
          description: `Assinatura ${plan}`,
          payment_method_id: 'pix',
          payer: {
            email: email,
          },
        },
        {
          headers: {
            'Authorization': `Bearer ${this.accessToken}`,
            'Content-Type': 'application/json',
          },
        }
      );
      
      return {
        id: response.data.id,
        status: response.data.status,
        pixQrCode: response.data.point_of_interaction?.transaction_data?.qr_code,
        pixCopyPaste: response.data.point_of_interaction?.transaction_data?.qr_code_base64,
      };
    } catch (error) {
      throw new Error(`Payment error: ${error.response?.data?.message || error.message}`);
    }
  }
  
  /**
   * Check payment status
   */
  async getPaymentStatus(paymentId) {
    try {
      const response = await axios.get(
        `${this.mercadoPagoUrl}/payments/${paymentId}`,
        {
          headers: {
            'Authorization': `Bearer ${this.accessToken}`,
          },
        }
      );
      
      return {
        status: response.data.status,
        statusDetail: response.data.status_detail,
      };
    } catch (error) {
      throw new Error(`Payment check error: ${error.message}`);
    }
  }
  
  /**
   * Create subscription (for recurring payments)
   */
  async createSubscription(email, planId) {
    // Implement if using MercadoPago subscriptions
    throw new Error('Not implemented yet');
  }
  
  /**
   * Get payment methods available
   */
  async getPaymentMethods() {
    try {
      const response = await axios.get(
        `${this.mercadoPagoUrl}/payment_methods`,
        {
          headers: {
            'Authorization': `Bearer ${this.accessToken}`,
          },
        }
      );
      return response.data;
    } catch (error) {
      throw new Error(`Payment methods error: ${error.message}`);
    }
  }
}

module.exports = new PaymentService();
