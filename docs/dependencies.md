# Dependências entre objetos / Object dependencies

Dependências inferidas das referências qualificadas nas definições das views. A ordem e as regras de negócio devem ser validadas antes de qualquer reconstrução. `pbi` pode depender de objetos de `livechat`.

Este mapa é uma leitura estática do DDL: as 24 views não foram executadas no PostgreSQL e as relações não foram confirmadas em runtime. Ele documenta nomes de objetos e dependências inferidas, sem definições SQL nem registros.

This map is a static reading of the DDL: the 24 views were not executed in PostgreSQL and the relationships were not confirmed at runtime. It documents object names and inferred dependencies, without SQL definitions or records.

## Chaves estrangeiras / Foreign keys

| Origem / Source | Destino / Target |
|---|---|
| `livechat.chats.casa` | `livechat.casas.casa` |
| `livechat.classificacoes.casa, thread_id` | `livechat.threads.casa, thread_id` |
| `livechat.eventos.casa, thread_id` | `livechat.threads.casa, thread_id` |
| `livechat.grupos.casa` | `livechat.casas.casa` |
| `livechat.threads.casa, chat_id` | `livechat.chats.casa, chat_id` |
| `pbi.dim_tl.supervisor_id` | `pbi.dim_supervisor.supervisor_id` |
| `pbi.dim_agente.tl_id` | `pbi.dim_tl.tl_id` |

## Dependências de views / View dependencies

| View | Depende de / Depends on |
|---|---|
| `livechat.vw_atendimentos` | livechat.aplicacoes, livechat.classificacoes, livechat.grupos, livechat.threads |
| `livechat.vw_atendimentos_bi` | livechat.vw_atendimentos |
| `livechat.vw_atendimentos_bi_full` | livechat.threads, livechat.vw_atendimentos_bi |
| `livechat.vw_chats_bi` | livechat.chats |
| `livechat.vw_eventos_bi` | livechat.eventos |
| `pbi.atendimento` | livechat.vw_atendimentos_bi_full |
| `pbi.vw_atendimento_agentes` | pbi.atendimento, pbi.dim_agente |
| `pbi.vw_autores_automatizados_teste` | livechat.eventos |
| `pbi.vw_eventos_atribuicao_automatica` | livechat.eventos |
| `pbi.vw_transferencias_manuais` | livechat.eventos |
| `pbi.vw_transferencias_entre_analistas` | pbi.vw_transferencias_manuais |
| `pbi.vw_eventos_transicao_agente` | livechat.eventos, pbi.vw_transferencias_entre_analistas |
| `pbi.vw_evidencias_mensagens_teste` | livechat.eventos |
| `pbi.vw_intervalos_cronologicos_teste` | livechat.eventos, pbi.dim_agente, pbi.vw_atendimento_agentes |
| `pbi.vw_intervalos_participacao_agente` | pbi.dim_agente, pbi.vw_atendimento_agentes, pbi.vw_eventos_atribuicao_automatica, pbi.vw_eventos_transicao_agente |
| `pbi.vw_intervalos_participacao_agente_teste` | pbi.dim_agente, pbi.vw_atendimento_agentes, pbi.vw_eventos_atribuicao_automatica, pbi.vw_eventos_transicao_agente |
| `pbi.vw_intervalos_responsabilidade_teste` | livechat.eventos, pbi.dim_agente, pbi.vw_atendimento_agentes |
| `pbi.vw_intervalos_responsabilidade_v2` | livechat.eventos, pbi.dim_agente, pbi.vw_atendimento_agentes |
| `pbi.vw_mensagens_agente` | livechat.eventos |
| `pbi.vw_missed_chats` | livechat.missed_chats |
| `pbi.vw_responsavel_publico_teste` | livechat.eventos, pbi.vw_atendimento_agentes, pbi.vw_autores_automatizados_teste |
| `pbi.vw_simultaneidade_agente` | pbi.vw_intervalos_participacao_agente |
| `pbi.vw_simultaneidade_agente_detalhe` | pbi.vw_intervalos_participacao_agente |
| `pbi.vw_simultaneidade_agente_humano` | pbi.vw_simultaneidade_agente |
