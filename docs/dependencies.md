# Dependências entre objetos / Object dependencies

Dependências inferidas das referências qualificadas nas definições das views. A ordem e as regras de negócio devem ser validadas antes de qualquer reconstrução. `pbi` pode depender de objetos de `livechat`.

Este mapa é uma leitura estática do DDL e documenta nomes de objetos e dependências inferidas, sem definições SQL nem registros. Segundo relato do autor, as 24 views foram executadas e validadas durante o trabalho original; este mapa não reproduz os resultados individuais dessas validações.

Dependencies are inferred from qualified references in the view definitions. Validate ordering and business rules before any reconstruction; `pbi` may depend on objects in `livechat`.

This map is a static reading of the DDL and documents object names and inferred dependencies, without SQL definitions or records. According to the author, all 24 views were executed and validated during the original work; this map does not reproduce the individual validation results.

## Chaves estrangeiras / Foreign keys

Relações de chave estrangeira / Foreign-key relationships:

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

Cada linha lista uma view e os objetos referenciados em sua definição. Object names are preserved exactly as identifiers from the source DDL.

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
