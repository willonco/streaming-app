import React from 'react';
import styles from './Button.module.css';
import { Spinner } from './Spinner';
import type { ButtonProps, ButtonSize } from './types';

const sizeClasses: Record<ButtonSize, string> = {
  small: styles.small,
  medium: styles.medium,
  large: styles.large,
};

export const Button: React.FC<ButtonProps> = ({
  size = 'medium',
  loading = false,
  disabled = false,
  children,
  onClick,
  type = 'button',
  className = '',
}) => {
  const buttonClass = [
    styles.button,
    sizeClasses[size],
    loading ? styles.loading : '',
    className,
  ].filter(Boolean).join(' ');

  return (
    <button
      type={type}
      className={buttonClass}
      onClick={onClick}
      disabled={disabled || loading}
      aria-disabled={disabled || loading}
      aria-busy={loading}
    >
      {loading && <Spinner className={styles.spinner} />}
      {children}
    </button>
  );
};
