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
- **Segundo relato do autor, todas as 24 views foram executadas e validadas durante o trabalho original.** O portfólio registra essa informação histórica, mas não inclui os resultados ou roteiros individuais dessa validação nem afirma que as views foram reexecutadas nesta revisão.
- A leitura da definição SQL da `pbi.atendimento` esclareceu a linhagem até `livechat.vw_atendimentos_bi_full`. O mapa de dependências publicado é uma representação estrutural; não substitui os resultados históricos de execução.

### Métricas e qualidade

- As capturas mostram famílias de medidas para volume, CSAT, resolução, TMA/TPR e comparação entre BOT e atendimento humano. Há também medidas com rótulo de teste e itens sem classificação; veja o [catálogo de métricas](metric-catalog.md).
- A análise separou CSAT por estrelas, resposta textual e satisfação, além de identificar a população elegível. Elegibilidade, resposta e avaliação positiva são etapas diferentes; a comparação depende de filtros e denominadores explícitos. Nenhuma resposta ou comentário real é reproduzido.
- A análise da fixture sintética mostrou que a inclusão de registros inválidos pode alterar médias de tempo. A política de validade precisa ser declarada e testada; a demonstração sintética não decide a regra de negócio original.
- A extração técnica encontrou 202 declarações DAX. A classificação completa entre medidas usadas, auxiliares, testes e rascunhos permanece pendente; a lista visível nas capturas é apenas uma parte do inventário.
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

1. Reconciliar os rótulos das capturas com as 202 declarações DAX e com as referências do relatório; classificar cada medida como usada, dependência, teste, rascunho ou não classificada.
2. Compilar no Power BI Desktop as medidas selecionadas, incluindo as quatro fórmulas segmentadas corrigidas na demonstração, e registrar os resultados por tipo. A documentação atual não afirma que essas quatro fórmulas corrigidas já foram compiladas.
3. Para cada KPI, registrar objetivo, grão, numerador, denominador, filtros, regras de elegibilidade, tratamento de nulos/inválidos, unidade e formato.
4. Confirmar critérios e denominadores de CSAT, resolução, encerramento e transferência. Se não houver responsável de negócio disponível, marcar decisões como hipóteses explícitas, não como regras aprovadas.
5. Documentar a tabela de decisão de responsabilidade por tipo e sequência de evento, incluindo notas internas, transições, chats sem interação observável, empates e sobreposições. Testar a regra com casos sintéticos e contabilizar ambiguidades sem dupla contagem.
6. Revalidar a regra de `missed_chats` com evidência histórica autorizada e sequências que tenham atividade do analista antes do encerramento. Preservar a view de origem, documentar inclusões/exclusões e comparar contagens distintas antes de criar uma camada de consumo. Se essa evidência não estiver disponível, manter o achado como limitação e não apresentar a taxa como KPI validado; cenários sintéticos testam a regra proposta, não confirmam o histórico de produção.
7. Completar e registrar o mapa `(casa, chave do operador) → ID global do analista → TL/supervisor`; testar colisões de chaves entre casas, aliases não mapeados, homônimos, mudanças de equipe e chaves órfãs usando dados sintéticos.
8. Definir o grão de cada medida e a atribuição de chats com mais de um agente. Testar joins de eventos e tags para evitar multiplicação de linhas e deixar explícito quando totais por agente não são aditivos.
9. Construir os dashboards sugeridos e revisar filtros, títulos, denominadores, acessibilidade e coerência visual com a fixture sintética.
10. Manter simultaneidade como item não concluído. Uma retomada exigiria nova fonte/escopo, definição de sobreposição temporal, tratamento de transferências e critérios de validação.
11. Em uma evolução futura, automatizar os contratos e verificações com dbt/Python, testes de qualidade e CI/CD, sem misturar essas propostas com funcionalidades já implementadas.

## English summary

The project demonstrates a non-destructive PostgreSQL-to-Power BI workflow, structural lineage, and a two-level analyst identity design: a house-scoped source key mapped to a stable global analyst ID, then to team-lead/supervisor dimensions. The local agent key appears across house-level rows and must be paired with the house key. Name normalization handles confirmed aliases; it does not merge people by name alone. The original issue was divergent name variants, not duplicate attendance rows. Uncertain identities should remain unallocated rather than being forced into a team. The analysis separated CSAT star ratings, text responses, satisfaction, and eligible populations; distinguished chat from thread grain; and identified the need to define attribution when a chat has multiple agents. Event sampling helped interpret transitions and responsibility changes, while event/tag joins can multiply rows if cardinality is ignored. The missed-chat review found candidate false positives where an analyst message preceded closure; the next version was paused for rule revalidation, and no production fix is claimed. The analysis also investigated records with no observable interaction and documented overlaps associated with internal notes as a responsibility-rule edge case. Sampling was qualitative, not a prevalence estimate. The original 24 views were executed and validated during the project according to the author; this package does not contain per-view evidence or claim to have rerun them. The screenshot metric names are a partial inventory, not validated KPI definitions. The concurrency metric was left unfinished when the company closed. Use synthetic data for demonstrations and keep all unresolved formulas and business definitions clearly labeled.
