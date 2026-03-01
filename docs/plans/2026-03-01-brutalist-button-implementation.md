# Sistema de Botões Brutalista - Implementation Plan

> **For Claude:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task.

**Goal:** Create a React + TypeScript button component system with CSS Modules in brutalist style (yellow #FFE500, black borders, 4px border, no border-radius) supporting small/medium/large sizes and default/hover/active/disabled/loading states.

**Architecture:** Single Button component with props for size and states. CSS Modules for scoped styling. Separate Spinner component for loading state. No external dependencies beyond React/TypeScript.

**Tech Stack:** React 18+, TypeScript, CSS Modules

---

## Prerequisites

### Task 0: Initialize React + TypeScript dependencies

**Files:**
- Create: `package.json`
- Create: `tsconfig.json`

**Step 1: Initialize package.json**

```bash
npm init -y
```

**Step 2: Install dependencies**

```bash
npm install react react-dom
npm install -D typescript @types/react @types/react-dom
```

**Step 3: Create tsconfig.json**

```json
{
  "compilerOptions": {
    "target": "ES2020",
    "lib": ["ES2020", "DOM", "DOM.Iterable"],
    "jsx": "react-jsx",
    "module": "ESNext",
    "moduleResolution": "bundler",
    "resolveJsonModule": true,
    "strict": true,
    "esModuleInterop": true,
    "skipLibCheck": true,
    "forceConsistentCasingInFileNames": true,
    "declaration": true,
    "declarationMap": true,
    "sourceMap": true
  },
  "include": ["src"],
  "exclude": ["node_modules"]
}
```

**Step 4: Commit**

```bash
git add package.json package-lock.json tsconfig.json
git commit -m "chore: init React + TypeScript setup"
```

---

## Component Implementation

### Task 1: Create types.ts

**Files:**
- Create: `src/components/Button/types.ts`

**Step 1: Write TypeScript types**

```typescript
export type ButtonSize = 'small' | 'medium' | 'large';

export interface ButtonProps {
  size?: ButtonSize;
  loading?: boolean;
  disabled?: boolean;
  children?: React.ReactNode;
  onClick?: () => void;
  type?: 'button' | 'submit' | 'reset';
  className?: string;
}
```

**Step 2: Commit**

```bash
git add src/components/Button/types.ts
git commit -m "feat(button): add TypeScript types"
```

---

### Task 2: Create Spinner component

**Files:**
- Create: `src/components/Button/Spinner.tsx`
- Create: `src/components/Button/Spinner.module.css`

**Step 1: Write Spinner component**

```tsx
import React from 'react';
import styles from './Spinner.module.css';

export const Spinner: React.FC<{ className?: string }> = ({ className }) => {
  return (
    <svg
      className={`${styles.spinner} ${className || ''}`}
      viewBox="0 0 24 24"
      xmlns="http://www.w3.org/2000/svg"
      aria-hidden="true"
      focusable="false"
    >
      <circle
        className={styles.circle}
        cx="12"
        cy="12"
        r="10"
        fill="none"
        strokeWidth="3"
      />
    </svg>
  );
};
```

**Step 2: Write Spinner styles**

```css
.spinner {
  display: inline-block;
  width: 1em;
  height: 1em;
  animation: spin 0.8s linear infinite;
}

.circle {
  stroke: #000000;
  stroke-dasharray: 60;
  stroke-dashoffset: 45;
}

@keyframes spin {
  to {
    transform: rotate(360deg);
  }
}
```

**Step 3: Commit**

```bash
git add src/components/Button/Spinner.tsx src/components/Button/Spinner.module.css
git commit -m "feat(button): add Spinner component for loading state"
```

---

### Task 3: Create Button CSS Module

**Files:**
- Create: `src/components/Button/Button.module.css`

**Step 1: Write CSS styles**

```css
/* Base styles */
.button {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  border: 4px solid #000000;
  background-color: #FFE500;
  color: #000000;
  font-weight: bold;
  text-transform: uppercase;
  border-radius: 0;
  cursor: pointer;
  transition: background-color 0.15s ease, color 0.15s ease, transform 0.05s ease;
  font-family: system-ui, -apple-system, sans-serif;
  box-sizing: border-box;
}

.button:focus-visible {
  outline: 3px solid #000000;
  outline-offset: 2px;
}

/* Sizes */
.small {
  padding: 8px 16px;
  font-size: 14px;
  min-height: 40px;
}

.medium {
  padding: 12px 24px;
  font-size: 16px;
  min-height: 48px;
}

.large {
  padding: 16px 32px;
  font-size: 18px;
  min-height: 56px;
}

/* States */
.button:hover:not(:disabled):not(.loading) {
  background-color: #000000;
  color: #FFE500;
}

.button:active:not(:disabled):not(.loading) {
  transform: translateY(2px);
}

.button:disabled,
.button.loading {
  opacity: 0.5;
  cursor: not-allowed;
  pointer-events: none;
}

/* Loading state */
.loading {
  position: relative;
}
```

**Step 2: Commit**

```bash
git add src/components/Button/Button.module.css
git commit -m "feat(button): add CSS Module with brutalist styles"
```

---

### Task 4: Create Button component

**Files:**
- Create: `src/components/Button/Button.tsx`

**Step 1: Write Button component**

```tsx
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
  ]
    .filter(Boolean)
    .join(' ');

  return (
    <button
      type={type}
      className={buttonClass}
      onClick={onClick}
      disabled={disabled || loading}
      aria-disabled={disabled || loading}
      aria-busy={loading}
    >
      {loading && <Spinner />}
      {children}
    </button>
  );
};
```

**Step 2: Commit**

```bash
git add src/components/Button/Button.tsx
git commit -m "feat(button): add main Button component"
```

---

### Task 5: Create index.ts exports

**Files:**
- Create: `src/components/Button/index.ts`

**Step 1: Write exports**

```typescript
export { Button } from './Button';
export { Spinner } from './Spinner';
export type { ButtonProps, ButtonSize } from './types';
```

**Step 2: Commit**

```bash
git add src/components/Button/index.ts
git commit -m "feat(button): add public exports"
```

---

## Documentation

### Task 6: Create usage examples

**Files:**
- Create: `src/components/Button/README.md`

**Step 1: Write documentation**

```markdown
# Brutalist Button Component

Sistema de botões no estilo brutalista para React + TypeScript.

## Installation

```tsx
import { Button } from '@/components/Button';
```

## Usage

### Basic

```tsx
<Button>Clique aqui</Button>
```

### Sizes

```tsx
<Button size="small">Small</Button>
<Button size="medium">Medium</Button>
<Button size="large">Large</Button>
```

### States

```tsx
<Button loading>Carregando...</Button>
<Button disabled>Desabilitado</Button>
```

### API

| Prop       | Type                        | Default   | Description              |
|------------|----------------------------|-----------|--------------------------|
| size       | `'small' \| 'medium' \| 'large'` | `'medium'` | Button size              |
| loading    | `boolean`                  | `false`   | Show loading spinner     |
| disabled   | `boolean`                  | `false`   | Disable button           |
| children   | `ReactNode`                | -         | Button content           |
| onClick    | `() => void`               | -         | Click handler            |
| type       | `'button' \| 'submit' \| 'reset'` | `'button'` | Button type              |
| className  | `string`                   | -         | Additional CSS classes   |
```

**Step 2: Commit**

```bash
git add src/components/Button/README.md
git commit -m "docs(button): add usage documentation"
```

---

### Task 7: Create demo/example file

**Files:**
- Create: `src/components/Button/demo.tsx`

**Step 1: Write demo**

```tsx
import React from 'react';
import { Button } from './index';

export const ButtonDemo: React.FC = () => {
  const [loading, setLoading] = React.useState(false);

  const handleClick = () => {
    setLoading(true);
    setTimeout(() => setLoading(false), 2000);
  };

  return (
    <div style={{ display: 'flex', flexDirection: 'column', gap: '16px', padding: '32px' }}>
      <h1>Brutalist Button System</h1>

      <section>
        <h2>Sizes</h2>
        <div style={{ display: 'flex', gap: '16px', alignItems: 'center' }}>
          <Button size="small">Small</Button>
          <Button size="medium">Medium</Button>
          <Button size="large">Large</Button>
        </div>
      </section>

      <section>
        <h2>States</h2>
        <div style={{ display: 'flex', gap: '16px', alignItems: 'center' }}>
          <Button>Default</Button>
          <Button loading>Loading</Button>
          <Button disabled>Disabled</Button>
        </div>
      </section>

      <section>
        <h2>Interactive</h2>
        <Button loading={loading} onClick={handleClick}>
          {loading ? 'Processando...' : 'Clique para testar'}
        </Button>
      </section>
    </div>
  );
};
```

**Step 2: Commit**

```bash
git add src/components/Button/demo.tsx
git commit -m "feat(button): add interactive demo"
```

---

## Final Steps

### Task 8: Final verification

**Step 1: Verify all files created**

```bash
ls -la src/components/Button/
```

Expected output:
```
Button.tsx
Button.module.css
Spinner.tsx
Spinner.module.css
index.ts
types.ts
README.md
demo.tsx
```

**Step 2: Verify TypeScript compiles**

```bash
npx tsc --noEmit
```

Expected: No errors

**Step 3: Final commit**

```bash
git add .
git commit -m "chore(button): finalize brutalist button system implementation"
```

**Step 4: Run system event**

```bash
openclaw system event --text "Done: Sistema de botões brutalista criado" --mode now
```
