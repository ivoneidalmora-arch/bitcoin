# Bitcoin AI Trading Bot - Micro Capital (R$ 100)

Sistema profissional de trading automatizado para Bitcoin, otimizado para pequenos capitais e focado em preservação de banca através de segurança multinível.

## 🎯 Objetivo
Operar Bitcoin de forma real e segura com um capital inicial de **R$ 100,00**, utilizando Inteligência Artificial (Claude-3/Gemini) como motor de análise técnica e um gerenciador de risco institucional.

## 🛡️ Camadas de Segurança
1.  **Risk Manager Micro**: Limita ordens a R$ 20,00 e risco por trade a 1% (R$ 1,00).
2.  **Circuit Breaker**: Interrompe o robô automaticamente se o saldo cair abaixo de R$ 80,00 ou após 3 perdas consecutivas.
3.  **Bankroll Protection**: Monitora a saúde da banca e reserva mínima de 30%.
4.  **IP Restriction & Withdrawal Block**: Valida se a API Key da corretora tem permissão de saque (bloqueia se tiver).
5.  **Stop Loss & Take Profit Obrigatórios**: Nenhuma posição é aberta sem travas de saída.
6.  **Alavancagem Restrita**: Bloqueada por padrão; máxima de 2x em margem isolada se ativada.

## 🏗️ Fases de Implementação
- **Fase 1 (Atual)**: Paper Trading (Simulação) e Real Spot Micro (Conservador).
- **Fase 2**: Integração total com Binance e Coinbase Advanced Trade.
- **Fase 3**: Suporte a Futuros (Margem Isolada 2x).

## 🚀 Como Rodar
1.  **Dependências**: `npm install`
2.  **Ambiente**: Configure o `.env` baseado no `.env.example`.
3.  **Database**: Execute `supabase_schema.sql` no seu Supabase.
4.  **Desenvolvimento**: `npm run dev`
5.  **Build & Test**: `npm run build && npm run test`

## ⚠️ Aviso Legal
Este projeto envolve risco financeiro. O trading de criptomoedas pode causar perdas significativas. A IA não garante lucro. O sistema não promete rentabilidade. Você é o único responsável pelo uso deste software.

---
Desenvolvido com Antigravity (Google Deepmind).
