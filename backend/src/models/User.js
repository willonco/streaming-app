const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const User = sequelize.define('User', {
  id: {
    type: DataTypes.INTEGER,
    primaryKey: true,
    autoIncrement: true
  },
  email: {
    type: DataTypes.STRING,
    allowNull: false,
    unique: true
  },
  password: {
    type: DataTypes.STRING,
    allowNull: true // null for social login
  },
  name: {
    type: DataTypes.STRING
  },
  avatar: {
    type: DataTypes.STRING
  },
  subscription: {
    type: DataTypes.ENUM('free', 'premium'),
    defaultValue: 'free'
  },
  subscriptionExpires: {
    type: DataTypes.DATE
  },
  activationCode: {
    type: DataTypes.STRING,
    unique: true
  },
  provider: {
    type: DataTypes.ENUM('email', 'google', 'anonymous'),
    defaultValue: 'email'
  }
});

module.exports = User;
