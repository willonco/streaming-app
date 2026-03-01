# Claude Swarm Scripts

Scripts para gerenciar agentes de código em paralelo.

## Scripts

### spawn-agent.sh
Cria worktree isolado e inicia agente em tmux.

```bash
./spawn-agent.sh <branch-name> <claude|codex> "<prompt>"
```

Exemplo:
```bash
./spawn-agent.sh feat-login claude "Implement login page with brutalist style"
```

### run-agent.sh
Roda o agente com flags autônomas.

```bash
./run-agent.sh claude "<prompt>"
./run-agent.sh codex "<prompt>"
```

### check-agents.sh
Verifica status de todos os agentes.

```bash
./check-agents.sh
```

### agent-msg.sh
Envia mensagem para agente rodando.

```bash
./agent-msg.sh agent-feat-login "Stop. Focus on API first"
```

## Fluxo Completo

1. **Spawn agente:**
```bash
./spawn-agent.sh feat-button claude "Create button component"
```

2. **Monitor:**
```bash
./check-agents.sh
```

3. **Redirect se necessário:**
```bash
./agent-msg.sh agent-feat-button "The types are in src/types/"
```

4. **Agent cria PR automaticamente**

## Definição de Done

- ✅ PR criado
- ✅ Branch synced (no conflicts)
- ✅ CI passing
- ✅ Code review approved
- ✅ Screenshots (se UI)

## Requisitos

- tmux instalado
- jq instalado
- Claude Code ou Codex instalado
- Git worktree disponível
