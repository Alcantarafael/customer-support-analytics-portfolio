# Insights e próximos passos / Insights and next steps

Este documento reúne decisões e observações registradas nas conversas do projeto. Nomes pessoais, valores de registros, contatos e mapeamentos reais foram omitidos. Quando um ponto depende de relato do autor ou de leitura estática, isso é indicado.

This document summarizes decisions and observations recorded in project conversations. Personal names, record values, contact details, and real mappings are omitted. Points based on the author's report or static inspection are labeled accordingly.

## Insights do projeto

### Arquitetura e limpeza

- A decisão de preservar a fonte e trabalhar na camada analítica evita alterações diretas nas tabelas operacionais.
- `pbi.atendimento` é uma **view** no schema `pbi`, não um schema nem uma tabela de edição. A definição analisada usa `livechat.vw_atendimentos_bi_full` como origem, seleciona campos e cria aliases. Um alias muda o nome exposto pela view; não altera por si só o valor nem a fonte.
- A consulta de metadados da view identificou 80 colunas marcadas como capazes de aceitar `NULL`. Isso descreve a nulabilidade da saída da view, não a taxa de valores ausentes nos registros.
- A conversa também levantou correções de rótulos de colunas. Antes de renomear qualquer campo, é necessário confirmar a semântica dos valores e fazer a mudança numa camada controlada, mantendo a origem preservada.

### Identidade de analistas e hierarquia

- O desenho discutido identifica cada operador em dois níveis: uma chave de origem **no escopo da casa** (conceitualmente, `(house_key, source_operator_key)`) e um `global_analyst_id` estável para reconhecer a mesma pessoa entre casas. A conversa confirmou que o ID local de agente aparecia em várias linhas, uma por casa; sozinho, não identifica de forma única a conta na dimensão. A ligação para o ID global precisa vir de um mapeamento curado.
- O fluxo conceitual é `chave da casa + chave do operador → mapa curado → ID global do analista → relação com TL/supervisor`. Assim, os atendimentos apontam para a identidade estável, e a dimensão organizacional aponta para a liderança. Nenhum ID, nome de casa ou relacionamento real é publicado.
- A normalização de nomes é uma etapa de apresentação e resolução de aliases, não a chave de identidade. Variações de maiúsculas/minúsculas, abreviações, espaços ou grafia podem apontar para uma identidade já confirmada; homônimos devem permanecer como pessoas distintas quando a chave de origem assim indicar. Nome normalizado sozinho nunca deve unir pessoas.
- Na conversa, foi esclarecido que o problema observado não era duplicidade de linhas de atendimento: eram registros divergentes do mesmo analista sob formas diferentes do nome. Portanto, a correção proposta é resolver duplicidade de **identidade/alias** com uma referência, sem deduplicar atendimentos válidos.
- A referência de hierarquia tinha 84 linhas que precisavam de associação manual a um TL. O Power Query pode aplicar uma correspondência já definida por mesclagem; não consegue inferir a liderança. Casos não mapeados ou ambíguos devem ficar sinalizados para revisão, em vez de receber associação automática por nome.
- Quando não há evidência confiável para ligar contas ou escolher uma liderança, a atribuição deve continuar pendente ou em uma categoria operacional não alocada; forçar um TL pode distorcer a comparação entre equipes. Contas compartilhadas pela operação exigem essa cautela.
- As dimensões de agente, TL e supervisor e a proposta de identidade global são descritas aqui em nível conceitual. O pacote não contém a referência original, SQL de implementação ou evidência suficiente para afirmar que todo o mapeamento histórico esteja completo.

### PostgreSQL e validações

- A estrutura preservada contém 11 tabelas e 24 views, sem linhas empresariais exportadas.
- **Segundo relato do autor, todas as 24 views foram executadas e validadas durante o trabalho original.** Como a empresa encerrou as atividades, elas não serão reexecutadas nesta revisão. O portfólio apresenta isso como informação histórica, sem incluir resultados ou roteiros individuais e sem alegar uma nova verificação.
- A leitura da definição SQL da `pbi.atendimento` esclareceu a linhagem até `livechat.vw_atendimentos_bi_full`. O mapa de dependências publicado é uma representação estrutural; não substitui os resultados históricos de execução.

### Métricas e qualidade

- As capturas mostram famílias de medidas para volume, CSAT, resolução, TMA/TPR e comparação entre BOT e atendimento humano. Há também medidas com rótulo de teste e itens sem classificação; veja o [catálogo de métricas](metric-catalog.md).
- A análise separou CSAT por estrelas, resposta textual e satisfação, além de identificar a população elegível. Elegibilidade, resposta e avaliação positiva são etapas diferentes; a comparação depende de filtros e denominadores explícitos. Nenhuma resposta ou comentário real é reproduzido.
- A análise da fixture sintética mostrou que a inclusão de registros inválidos pode alterar médias de tempo. A política de validade precisa ser declarada e testada; a demonstração sintética não decide a regra de negócio original.
- A extração técnica encontrou 202 declarações DAX. A classificação estática por referências identificou 29 medidas citadas no relatório e por outras fórmulas, 29 citadas somente no relatório, 71 usadas somente como dependências e 73 sem referência nos textos examinados. Esse último grupo não pode ser chamado de “sem uso”; as evidências não bastam para rotular todas como ativas, testes ou rascunhos. A lista das capturas também cobre apenas parte do inventário.
- `chat_id` e `thread_id` representam grãos distintos e aparecem como contagens separadas no modelo; uma análise não deve trocar um pelo outro nem somar contagens sem definir a unidade. Um atendimento também pode conter mais de um agente: antes de comparar volumes individuais, é preciso decidir se a atribuição é ao agente principal, a todos os participantes ou por intervalos de responsabilidade. Se um chat for creditado a dois agentes, os totais por agente podem não somar o total de chats distintos.

### Exploração de eventos e regras de responsabilidade

- A base de eventos foi cruzada com o contexto de chats/threads e dimensões analíticas para investigar diferentes sinais de atribuição, mensagens, transferências e mudanças de responsável. Essa combinação ajudou a analisar também casos de clientes/chats sem interação observável; o portfólio não publica registros nem quantidades de produção.
- A amostragem de sequências de eventos foi usada para entender situações cuja semântica não era óbvia apenas pelo nome do evento, incluindo eventos de transição entre responsáveis. Foi uma exploração qualitativa para formular interpretações, não uma amostra estatística que estime a frequência dos casos.
- As regras de responsabilidade precisaram considerar a cronologia e a natureza do evento, não somente o nome exibido ou um único campo do atendimento. A conversa registrou sobreposições associadas a notas internas; esse é um caso de borda que precisa de tratamento explícito para não atribuir ou contar o mesmo intervalo duas vezes.
- Para cada classe de evento, a regra deve dizer se ela inicia, transfere, encerra ou apenas documenta uma participação. Notas internas precisam ser distinguidas de mensagens ao cliente; sequências ambíguas ou sobrepostas devem ser sinalizadas e revisadas. O pacote descreve o aprendizado sem publicar conteúdo das notas, nomes ou identificadores reais.
- Eventos são mais granulares que chats/threads e podem ter várias linhas para a mesma conversa. Uma junção direta pode multiplicar atendimentos e inflar indicadores; a cardinalidade precisa ser verificada, agregando eventos ao grão correto ou usando contagens distintas. Tags multivaloradas também podem multiplicar linhas e pedem uma ponte/estrutura separada quando usadas para análise.
- Categorias raras de eventos não devem ser agrupadas automaticamente antes de se entender seu significado: elas podem distinguir ausência de agente, atribuição humana, atendimento por BOT ou outros fluxos. A falta de interação observável também precisa ser definida (por exemplo, sem mensagem do cliente, sem resposta humana ou sem evento registrado); esses estados não são equivalentes.

### Qualidade da classificação de missed chats

- A revisão exploratória da lista de chats perdidos encontrou candidatos que continham mensagem de analista antes do encerramento. Isso indicou possíveis falsos positivos na regra de classificação; a revisão da versão seguinte foi pausada para revalidar o critério.
- Esse achado não significa que a view de produção tenha sido corrigida. O portfólio registra o problema identificado e o próximo passo, sem publicar registros, SQL ou contagens reais.
- A camada de consumo recomendada preserva a origem e aplica a regra revisada numa projeção própria. Antes de publicar uma taxa de missed chats, é necessário definir o que conta como perdido, excluir/qualificar atividade anterior ao encerramento conforme a regra aprovada e validar o resultado sem multiplicação por joins de eventos.

### Simultaneidade

A métrica de simultaneidade **não foi concluída**. O desenvolvimento foi interrompido com o encerramento da empresa. Ela deve aparecer no portfólio como trabalho inacabado/limitação, sem indicador, resultado ou alegação de validação concluída.

## Sugestões de dashboards

1. **Visão operacional:** volume de chats, participação BOT, CSAT e resolução, com tendência temporal e filtros por período e tipo de atendimento. Mostrar denominadores junto às taxas.
2. **BOT e atendimento humano:** chats classificados, encerrados pelo BOT, transferidos para atendimento humano, encerrados por humanos e sem atendimento. Usar barras ou funil somente depois de confirmar que as categorias e o grão não se sobrepõem.
3. **CSAT e resolução:** respostas elegíveis, respondentes, avaliações positivas e taxas por estrelas/texto/satisfação. Exibir cada variante separadamente até aprovar uma definição comum.
4. **Tempos de atendimento:** TMA e TPR médios e medianos, em segundos, com formatação legível. Incluir tendência temporal e distribuição para que médias não escondam valores extremos.
5. **Qualidade e cobertura:** chaves não mapeadas, aliases sem identidade, registros inválidos, campos ausentes e diferenças de contagem entre camadas. A demonstração pública deve usar apenas dados sintéticos.
6. **Jornada de eventos e responsabilidade:** linha do tempo de atribuições, transições, transferências e mensagens; separar notas internas de mensagens ao cliente; sinalizar intervalos sobrepostos e casos sem interação observável para revisão. Usar dados sintéticos e não apresentar simultaneidade como concluída.
7. **Diagnóstico de missed chats:** chats candidatos, atividade do analista antes do encerramento, categorias raras e casos ambíguos, sempre com contagem distinta no grão definido. É uma visão de validação da regra, não um KPI final enquanto a definição não for revalidada.

## Próximos passos

1. A classificação estática das 202 declarações por referências já está documentada em [Inventário do Power BI](powerbi-inventory.md). Como refinamento, reconciliar rótulos visíveis nas capturas e atribuir status ativo/teste/rascunho somente quando houver evidência; ausência de referência textual não prova ausência de uso.
2. As quatro fórmulas segmentadas corrigidas da demonstração já foram compiladas e avaliadas no Power BI Desktop com dados sintéticos, e os resultados por tipo estão registrados em [synthetic-validation.md](synthetic-validation.md). Isso fecha a validação técnica dessas quatro fórmulas no fixture; não valida as 202 medidas originais nem aprova regras de negócio. O próximo trabalho DAX deve priorizar a classificação do inventário completo e fixtures para outras medidas selecionadas.
3. Para cada KPI, registrar objetivo, grão, numerador, denominador, filtros, regras de elegibilidade, tratamento de nulos/inválidos, unidade e formato.
4. Confirmar critérios e denominadores de CSAT, resolução, encerramento e transferência. Se não houver responsável de negócio disponível, marcar decisões como hipóteses explícitas, não como regras aprovadas.
5. Documentar a tabela de decisão de responsabilidade por tipo e sequência de evento, incluindo notas internas, transições, chats sem interação observável, empates e sobreposições. Testar a regra com casos sintéticos e contabilizar ambiguidades sem dupla contagem.
6. Revalidar a regra de `missed_chats` com evidência histórica autorizada e sequências que tenham atividade do analista antes do encerramento. Preservar a view de origem, documentar inclusões/exclusões e comparar contagens distintas antes de criar uma camada de consumo. Se essa evidência não estiver disponível, manter o achado como limitação e não apresentar a taxa como KPI validado; cenários sintéticos testam a regra proposta, não confirmam o histórico de produção.
7. Completar e registrar o mapa `(casa, chave do operador) → ID global do analista → TL/supervisor`; testar colisões de chaves entre casas, aliases não mapeados, homônimos, mudanças de equipe e chaves órfãs usando dados sintéticos.
8. Definir o grão de cada medida e a atribuição de chats com mais de um agente. Testar joins de eventos e tags para evitar multiplicação de linhas e deixar explícito quando totais por agente não são aditivos.
9. Construir os dashboards sugeridos e revisar filtros, títulos, denominadores, acessibilidade e coerência visual com a fixture sintética.
10. Manter simultaneidade como item não concluído. Uma retomada exigiria nova fonte/escopo, definição de sobreposição temporal, tratamento de transferências e critérios de validação.
11. Em uma evolução futura, automatizar os contratos e verificações com dbt/Python, testes de qualidade e CI/CD, sem misturar essas propostas com funcionalidades já implementadas.

## English version

## Project insights

### Architecture and data preparation

- Preserving the source and working in the analytics layer avoids direct changes to operational tables.
- `pbi.atendimento` is a **view** in the `pbi` schema, not a schema or an editable table. The reviewed definition uses `livechat.vw_atendimentos_bi_full` as its source, selects fields, and applies aliases. An alias changes the name exposed by the view; by itself, it does not change the value or its source.
- View metadata marked 80 output columns as nullable. This describes whether the view output can accept `NULL`; it does not report the actual rate of missing values in the records.
- The conversations also raised column-label corrections. Before renaming a field, confirm what its values mean and make the change in a controlled layer while preserving the source.

### Analyst identity and team hierarchy

- The discussed design identifies each operator at two levels: a source key **scoped to a house** (conceptually, `(house_key, source_operator_key)`) and a stable `global_analyst_id` for recognizing the same person across houses. The conversation confirmed that the local agent ID appeared on multiple rows, one per house; by itself, it does not uniquely identify the account in the dimension. The link to the global ID must come from a curated mapping.
- The conceptual flow is `house key + operator key → curated map → global analyst ID → team-lead/supervisor relationship`. This lets attendance records point to a stable identity while organizational dimensions hold the leadership hierarchy. No real IDs, house names, or mappings are published.
- Name normalization is for display and alias resolution, not identity. Differences in capitalization, abbreviations, spacing, or spelling may map to an identity that has already been confirmed; people with the same name must remain separate when their source keys indicate different identities. A normalized name alone must never merge people.
- The conversation clarified that the observed issue was not duplicate attendance rows: the same analyst appeared under different name variants. The proposed correction is to resolve identity/alias duplicates through a reference map, without deduplicating valid attendance records.
- The hierarchy reference had 84 rows requiring manual team-lead assignment. Power Query can apply an established match through a merge; it cannot infer the leader. Unmapped or ambiguous cases should be flagged for review rather than assigned automatically by name.
- When there is no reliable evidence to link accounts or choose a leader, assignment should remain unresolved or in an unallocated operational category. Forcing a team-lead assignment can distort team comparisons. Accounts shared across the operation require the same caution.
- The agent, team-lead, and supervisor dimensions and the global-identity proposal are described here conceptually. This package does not contain the original mapping, implementation SQL, or enough evidence to claim that every historical mapping is complete.

### PostgreSQL and validation

- The preserved structure contains 11 tables and 24 views, with no enterprise rows exported.
- **According to the author, all 24 views were executed and validated during the original project.** Since the company closed, they will not be rerun in this review. The portfolio presents this as historical information, without per-view results or scripts and without claiming a new verification.
- Reviewing the SQL definition of `pbi.atendimento` clarified its lineage to `livechat.vw_atendimentos_bi_full`. The published dependency map is a structural representation; it does not replace the historical execution results.

### Metrics and data quality

- The screenshots show measure families for volume, CSAT, resolution, TMA/TPR, and BOT versus human service. They also show test-labeled measures and unclassified items; see the [metric catalog](metric-catalog.md).
- The analysis separated CSAT by stars, text response, and satisfaction, and identified the eligible population. Eligibility, response, and positive evaluation are distinct stages; comparisons depend on explicit filters and denominators. No real response or comment is reproduced.
- The synthetic fixture analysis showed that including invalid records can change average time measures. The validity policy must be stated and tested; the synthetic demo does not decide the original business rule.
- The technical extract contains 202 DAX declarations. Static reference classification found 29 measures referenced in both report text and formulas, 29 in report text only, 71 as formula dependencies only, and 73 with no reference in the examined text. The last group cannot be called “unused”; the evidence is insufficient to label every measure active, a test, or a draft. The screenshot labels also cover only part of the inventory.
- `chat_id` and `thread_id` represent different grains and appear as separate counts in the model. An analysis must not substitute one for the other or add their counts without defining the unit. An attendance can also involve more than one agent: before comparing agent-level volumes, decide whether to credit the primary agent, every participant, or responsibility intervals. If a chat is credited to two agents, agent totals may not add up to the distinct chat total.

### Event exploration and responsibility rules

- The event data was cross-referenced with chat/thread context and analytics dimensions to investigate assignment, messages, transfers, and changes in responsibility. This also helped investigate customers/chats with no observable interaction; the portfolio publishes no records or production counts.
- Sampling event sequences helped explain cases whose meaning was not obvious from the event name alone, including transitions between responsible agents. This was qualitative exploration to form interpretations, not a statistical sample for estimating how often cases occur.
- Responsibility rules had to consider event chronology and type, not only a display name or a single attendance field. The conversation recorded overlaps associated with internal notes; this is an edge case that needs explicit handling so the same interval is not assigned or counted twice.
- For each event class, the rule should state whether it starts, transfers, ends, or merely documents participation. Internal notes must be distinguished from customer messages; ambiguous or overlapping sequences should be flagged for review. The package describes the learning without publishing note content, names, or real identifiers.
- Events are more granular than chats/threads and may have multiple rows for one conversation. A direct join can multiply attendance rows and inflate metrics; check cardinality, aggregate events to the correct grain, or use distinct counts. Multi-valued tags can also multiply rows and may require a separate bridge structure for analysis.
- Rare event categories should not be grouped automatically before their meaning is understood: they may distinguish no agent, human assignment, BOT handling, or other flows. “No observable interaction” also needs a precise definition (for example, no customer message, no human response, or no recorded event); these states are not equivalent.

### Missed-chat classification quality

- An exploratory review of the missed-chat list found candidate records with an analyst message before the chat closed. This indicated possible false positives in the classification rule; work on the next version was paused to revalidate the criterion.
- This finding does not mean the production view was fixed. The portfolio records the identified issue and the next step without publishing records, SQL, or real counts.
- The recommended consumption layer preserves the source and applies the revised rule in a separate projection. Before publishing a missed-chat rate, define what qualifies as missed, exclude or qualify activity before closure according to the approved rule, and validate the result without row multiplication from event joins.

### Concurrency

The concurrency metric **was not completed**. Work stopped when the company closed. It must be presented as unfinished work and a limitation, without a metric, result, or claim of completed validation.

## Dashboard suggestions

1. **Operations overview:** chat volume, BOT share, CSAT, and resolution, with time trends and filters by period and service type. Show denominators alongside rates.
2. **BOT and human service:** classified chats, BOT closures, transfers to human service, human closures, and unattended chats. Use bars or a funnel only after confirming that categories and grain do not overlap.
3. **CSAT and resolution:** eligible responses, respondents, positive evaluations, and rates by stars/text/satisfaction. Show each variant separately until a common definition is approved.
4. **Service times:** average and median TMA/TPR in seconds, with readable formatting. Include trends and distributions so averages do not hide outliers.
5. **Quality and coverage:** unmapped keys, aliases without identity, invalid records, missing fields, and count differences between layers. The public demo should use synthetic data only.
6. **Event journey and responsibility:** a timeline of assignments, transitions, transfers, and messages; separate internal notes from customer messages; flag overlapping intervals and cases with no observable interaction for review. Use synthetic data and do not present concurrency as completed.
7. **Missed-chat diagnostics:** candidate chats, analyst activity before closure, rare categories, and ambiguous cases, using distinct counts at the defined grain. This is a rule-validation view, not a final KPI while the definition remains unvalidated.

## Next steps

1. The static reference classification of the 202 declarations is documented in the [Power BI inventory](powerbi-inventory.md). As a refinement, reconcile visible screenshot labels and assign active/test/draft status only where evidence supports it; no textual reference does not prove lack of use.
2. The four corrected segmented demo formulas have now been compiled and evaluated in Power BI Desktop using synthetic data, with by-type results recorded in [synthetic-validation.md](synthetic-validation.md). This closes technical validation of those four formulas in the fixture; it does not validate the 202 original measures or approve business rules. The next DAX work should focus on classifying the full inventory and building fixtures for other selected measures.
3. For every KPI, document its purpose, grain, numerator, denominator, filters, eligibility rules, treatment of null/invalid records, unit, and format.
4. Confirm CSAT, resolution, closure, and transfer criteria and denominators. If no business owner is available, label decisions as explicit assumptions rather than approved rules.
5. Document the responsibility decision table by event type and sequence, including internal notes, transitions, chats with no observable interaction, ties, and overlaps. Test the rules with synthetic cases and count ambiguities without double counting.
6. Revalidate the `missed_chats` rule using authorized historical evidence and sequences with analyst activity before closure. Preserve the source view, document inclusions/exclusions, and compare distinct chat counts before creating a consumption layer. If that evidence is unavailable, keep the finding as a limitation and do not present the rate as a validated KPI; synthetic scenarios test the proposed rule but do not confirm production history.
7. Complete and document the map `(house, operator key) → global analyst ID → team lead/supervisor`; test cross-house key collisions, unmapped aliases, homonyms, team changes, and orphan keys with synthetic data.
8. Define each measure's grain and the attribution rule for chats with multiple agents. Test event and tag joins to prevent row multiplication, and make clear when agent totals are non-additive.
9. Build the suggested dashboards and review filters, titles, denominators, accessibility, and consistency with the synthetic fixture.
10. Keep concurrency marked as unfinished. Resuming it would require a new source/scope, definitions for temporal overlap, transfer handling, and validation criteria.
11. In a future iteration, automate metric contracts and checks with dbt/Python, data-quality tests, and CI/CD, keeping these proposals separate from implemented features.

