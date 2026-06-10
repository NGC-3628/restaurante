import express from 'express';
import dotenv from 'dotenv';


// env reader
dotenv.config();

//start app
const app = express();

//port
const PORT = process.env.PORT || 8967;

app.get('/', (req, res) => {
  res.send('hola futuro restaurante');
});


app.listen(PORT, () => {
  console.log(`Servidor corriendo en puerto: ${PORT}`);
}); 








/*
import dotenv from 'dotenv';
import { Pool } from 'pg';
import { body, validationResult } from 'express-validator';

dotenv.config();

const app = express();
app.use(express.json());

const pool = new Pool({
  connectionString: process.env.DATABASE_URL,
});

app.post('/orders', [
  body('customer_name').notEmpty().withMessage('Customer name is required'),
  body('items').isArray({ min: 1 }).withMessage('At least one item is required'),
  body('items.*.name').notEmpty().withMessage('Item name is required'),
  body('items.*.quantity').isInt({ gt: 0 }).withMessage('Quantity must be a positive integer'),
], async (req, res) => {
  const errors = validationResult(req);
  if (!errors.isEmpty()) {
    return res.status(400).json({ errors: errors.array() });
  }

  const { customer_name, items } = req.body;

  try {
    const client = await pool.connect();
    try {
      await client.query('BEGIN');
      const orderResult = await client.query(
        'INSERT INTO orders (customer_name) VALUES ($1) RETURNING id',
        [customer_name]
      );
      const orderId = orderResult.rows[0].id;

      for (const item of items) {
        await client.query(
          'INSERT INTO order_items (order_id, name, quantity) VALUES ($1, $2, $3)',
          [orderId, item.name, item.quantity]
        );
      }

      await client.query('COMMIT');
      res.status(201).json({ message: 'Order created successfully', orderId });
    } catch (err) {
      await client.query('ROLLBACK');
      console.error(err);
      res.status(500).json({ error: 'Internal server error' });
    } finally {
      client.release();
    }
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Internal server error' });
  }
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`Server is running on port ${PORT}`);
});

*/

