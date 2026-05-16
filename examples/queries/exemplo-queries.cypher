// ============================================================================
// QUERIES DE EXEMPLO - Neo4j ReservatiON
// ============================================================================
// Este arquivo contém queries de exemplo para exploração do grafo

// ============================================================================
// 1. QUERIES BÁSICAS
// ============================================================================

// Ver todos os hóspedes
MATCH (h:Hospede)
RETURN h.nome, h.email, h.cpf;

// Ver todas as reservas com valores
MATCH (r:Reserva)
RETURN r.id, r.dataEntrada, r.dataSaida, r.valorTotal
ORDER BY r.dataEntrada DESC;

// Ver todas as acomodações disponíveis
MATCH (a:Acomodacao)
RETURN a.tipo, a.precoDiaria, a.capacidade
ORDER BY a.precoDiaria;

// ============================================================================
// 2. QUERIES DE RELACIONAMENTO
// ============================================================================

// Quem reservou o quê?
MATCH (h:Hospede)-[:RESERVOU]->(r:Reserva)-[:TIPO]->(a:Acomodacao)
RETURN h.nome AS Hospede, 
       r.id AS Reserva, 
       a.tipo AS Acomodacao,
       r.valorTotal AS Valor;

// Quais produtos/serviços foram consumidos?
MATCH (r:Reserva)-[c:CONSUMIU]->(item)
RETURN r.id AS Reserva,
       labels(item)[0] AS TipoItem,
       item.nome AS Item,
       c.quantidade AS Quantidade,
       c.valorTotal AS ValorTotal;

// Rede social - quem conhece quem?
MATCH (h1:Hospede)-[:AMIGO_DE]-(h2:Hospede)
RETURN h1.nome, h2.nome;

// ============================================================================
// 3. QUERIES DE ANÁLISE
// ============================================================================

// Top 3 produtos mais consumidos
MATCH (r:Reserva)-[c:CONSUMIU]->(p:Produto)
RETURN p.nome AS Produto,
       SUM(c.quantidade) AS TotalVendido,
       SUM(c.valorTotal) AS ReceitaTotal
ORDER BY TotalVendido DESC
LIMIT 3;

// Top 3 serviços mais consumidos
MATCH (r:Reserva)-[c:CONSUMIU]->(s:Servico)
RETURN s.nome AS Servico,
       COUNT(r) AS VezesUsado,
       SUM(c.valorTotal) AS ReceitaTotal
ORDER BY VezesUsado DESC
LIMIT 3;

// Média de gasto por tipo de acomodação
MATCH (r:Reserva)-[:TIPO]->(a:Acomodacao)
OPTIONAL MATCH (r)-[c:CONSUMIU]->()
RETURN a.tipo AS Acomodacao,
       COUNT(r) AS TotalReservas,
       AVG(r.valorTotal) AS MediaDiarias,
       AVG(c.valorTotal) AS MediaConsumos;

// ============================================================================
// 4. QUERIES DE VISUALIZAÇÃO
// ============================================================================

// Grafo completo (pequeno)
MATCH (n)
RETURN n
LIMIT 50;

// Subgrafo: Um hóspede e suas conexões
MATCH path = (h:Hospede {nome: 'João Silva'})-[*1..2]-(connected)
RETURN path;

// Subgrafo: Reservas e o que foi consumido
MATCH path = (r:Reserva)-[:CONSUMIU]->(item)
RETURN path;

// ============================================================================
// 5. QUERIES AVANÇADAS
// ============================================================================

// Hóspedes que nunca avaliaram nenhuma acomodação
MATCH (h:Hospede)
WHERE NOT (h)-[:AVALIOU]->()
RETURN h.nome, h.email;

// Acomodações sem nenhuma avaliação
MATCH (a:Acomodacao)
WHERE NOT ()-[:AVALIOU]->(a)
RETURN a.tipo, a.precoDiaria;

// Reservas sem nenhum consumo adicional
MATCH (r:Reserva)
WHERE NOT (r)-[:CONSUMIU]->()
RETURN r.id, r.valorTotal;

// Encontrar ciclos na rede social (amigos em comum)
MATCH path = (h1:Hospede)-[:AMIGO_DE*2]-(h1)
WHERE h1.nome = 'João Silva'
RETURN path;

// ============================================================================
// 6. QUERIES DE AGREGAÇÃO
// ============================================================================

// Contagem por tipo de nó
MATCH (n)
RETURN labels(n)[0] AS Tipo, 
       COUNT(n) AS Quantidade
ORDER BY Quantidade DESC;

// Contagem por tipo de relacionamento
MATCH ()-[r]->()
RETURN type(r) AS Relacionamento, 
       COUNT(r) AS Quantidade
ORDER BY Quantidade DESC;

// Estatísticas de reservas por mês
MATCH (r:Reserva)
RETURN r.dataEntrada.year AS Ano,
       r.dataEntrada.month AS Mes,
       COUNT(r) AS TotalReservas,
       SUM(r.valorTotal) AS ReceitaTotal,
       AVG(r.valorTotal) AS TicketMedio
ORDER BY Ano, Mes;

// ============================================================================
// 7. QUERIES DE PERFORMANCE
// ============================================================================

// Ver índices criados
SHOW INDEXES;

// Ver constraints criados
SHOW CONSTRAINTS;

// Profile de uma query (análise de performance)
PROFILE
MATCH (h:Hospede {cpf: '111.111.111-11'})-[:RESERVOU]->(r:Reserva)
RETURN h.nome, COUNT(r) AS TotalReservas;

// Explain de uma query (plano de execução)
EXPLAIN
MATCH (h:Hospede)-[:RESERVOU]->(r:Reserva)-[:CONSUMIU]->(p:Produto)
RETURN h.nome, COUNT(p) AS TotalProdutos;

// ============================================================================
// FIM
// ============================================================================
