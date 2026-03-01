# Sistema de Botões Brutalista - Design Document

**Data:** 2026-03-01
**Autor:** Turing (DEV)
**Status:** Aprovado

## Overview

Sistema de botões React + TypeScript com CSS Modules no estilo brutalista, para uso em toda a aplicação ITCon.Cloud.

## Especificações Visuais

### Estilo Brutalista
- **Border:** 4px solid #000000
- **Background:** #FFE500 (amarelo)
- **Texto:** #000000, bold, uppercase
- **Border-radius:** 0
- **Transição:** hover inverte cores (background preto, texto amarelo)

### Tamanhos

| Size   | Padding   | Font-size | Height |
|--------|-----------|-----------|--------|
| small  | 8px 16px  | 14px      | ~40px  |
| medium | 12px 24px | 16px      | ~48px  |
| large  | 16px 32px | 18px      | ~56px  |

### Estados

| Estado    | Visual                                                                  |
|-----------|-------------------------------------------------------------------------|
| default   | Estilo base brutalista                                                  |
| hover     | Cores invertidas (bg: #000, color: #FFE500)                            |
| active    | Transform: translateY(2px) - efeito de "pressionado"                   |
| disabled  | Opacity: 0.5, cursor: not-allowed, pointer-events: none                |
| loading   | Spinner animado + texto, button disabled                                |

## API do Componente

```tsx
interface ButtonProps {
  size?: 'small' | 'medium' | 'large';
  loading?: boolean;
  disabled?: boolean;
  children?: React.ReactNode;
  onClick?: () => void;
  type?: 'button' | 'submit' | 'reset';
  className?: string;
}
```

## Estrutura de Arquivos

```
src/components/Button/
├── index.ts           # Re-export do componente
├── Button.tsx         # Componente principal
├── Button.module.css  # Estilos CSS Modules
├── types.ts           # TypeScript types (ButtonProps, ButtonSize)
└── Spinner.tsx        # Spinner component (loading state)
```

## Comportamentos

1. **Loading state:** Quando `loading={true}`, o botão:
   - Exibe spinner animado
   - Mantém o texto visível
   - Fica non-interactive (disabled)

2. **Disabled + Loading:** Se ambos `disabled` e `loading` são true, loading tem precedência visual

3. **Acessibilidade:**
   - `aria-disabled` para disabled state
   - `aria-busy` para loading state
   - Preserva keyboard navigation

## Exemplos de Uso

```tsx
// Default
<Button>Clique aqui</Button>

// Com tamanho
<Button size="large">Grande</Button>

// Loading
<Button loading>Processando...</Button>

// Disabled
<Button disabled>Indisponível</Button>
```

## Extensibilidade Futura

Possíveis expansões (não implementar agora):
- Variantes de cor (danger, success)
- Ícones
- Full width
- Button group
