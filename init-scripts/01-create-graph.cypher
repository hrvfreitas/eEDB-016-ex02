// ============================================================================
// SCRIPT COMPLETO - EX02 GRAFOS - SISTEMA RESERVATON
// Hercules Freitas - PECE USP - eEDB-016
// ============================================================================

// PASSO 1: LIMPAR BANCO (CUIDADO: APAGA TUDO!)
// ============================================================================
MATCH (n) DETACH DELETE n;

// PASSO 2: CRIAR ÍNDICES PARA PERFORMANCE
// ============================================================================
CREATE INDEX hospede_cpf IF NOT EXISTS FOR (h:Hospede) ON (h.cpf);
CREATE INDEX hospede_email IF NOT EXISTS FOR (h:Hospede) ON (h.email);
CREATE INDEX reserva_data_entrada IF NOT EXISTS FOR (r:Reserva) ON (r.dataEntrada);
CREATE INDEX reserva_status IF NOT EXISTS FOR (r:Reserva) ON (r.status);
CREATE INDEX acomodacao_tipo IF NOT EXISTS FOR (a:Acomodacao) ON (a.tipo);

// PASSO 3: CRIAR NÓS - HÓSPEDES
// ============================================================================
CREATE (h1:Hospede {
  id: 'H001',
  nome: 'João Silva',
  cpf: '111.111.111-11',
  endereco: 'Rua A, 100, São Paulo, SP',
  telefone: '(11) 91111-1111',
  email: 'joao.silva@email.com'
});

CREATE (h2:Hospede {
  id: 'H002',
  nome: 'Maria Santos',
  cpf: '222.222.222-22',
  endereco: 'Av. B, 200, Rio de Janeiro, RJ',
  telefone: '(21) 92222-2222',
  email: 'maria.santos@email.com'
});

CREATE (h3:Hospede {
  id: 'H003',
  nome: 'Pedro Costa',
  cpf: '333.333.333-33',
  endereco: 'Rua C, 300, São Paulo, SP',
  telefone: '(11) 93333-3333',
  email: 'pedro.costa@email.com'
});

// PASSO 4: CRIAR NÓS - ACOMODAÇÕES
// ============================================================================
CREATE (a1:Acomodacao {
  tipo: 'Standard Duplo',
  precoDiaria: 250.00,
  capacidade: 2,
  descricao: 'Quarto padrão com cama de casal'
});

CREATE (a2:Acomodacao {
  tipo: 'Premium',
  precoDiaria: 450.00,
  capacidade: 3,
  descricao: 'Quarto premium com vista panorâmica'
});

CREATE (a3:Acomodacao {
  tipo: 'Luxo',
  precoDiaria: 800.00,
  capacidade: 4,
  descricao: 'Suíte de luxo com jacuzzi e varanda'
});

// PASSO 5: CRIAR NÓS - RESERVAS
// ============================================================================
CREATE (r1:Reserva {
  id: 'R001',
  dataEntrada: date('2026-06-01'),
  dataSaida: date('2026-06-05'),
  status: 'finalizada',
  valorTotal: 1000.00,
  numeroDiarias: 4
});

CREATE (r2:Reserva {
  id: 'R002',
  dataEntrada: date('2026-06-10'),
  dataSaida: date('2026-06-12'),
  status: 'finalizada',
  valorTotal: 900.00,
  numeroDiarias: 2
});

CREATE (r3:Reserva {
  id: 'R003',
  dataEntrada: date('2026-07-15'),
  dataSaida: date('2026-07-20'),
  status: 'confirmada',
  valorTotal: 2250.00,
  numeroDiarias: 5
});

// PASSO 6: CRIAR NÓS - SERVIÇOS
// ============================================================================
CREATE (s1:Servico {
  nome: 'Lavanderia',
  preco: 30.00,
  categoria: 'Utilidades'
});

CREATE (s2:Servico {
  nome: 'Spa',
  preco: 150.00,
  categoria: 'Bem-estar'
});

CREATE (s3:Servico {
  nome: 'Transfer',
  preco: 80.00,
  categoria: 'Transporte'
});

// PASSO 7: CRIAR NÓS - PRODUTOS
// ============================================================================
CREATE (p1:Produto {
  nome: 'Cerveja Heineken',
  preco: 15.00,
  categoria: 'Bebidas'
});

CREATE (p2:Produto {
  nome: 'Picanha 500g',
  preco: 85.00,
  categoria: 'Alimentos'
});

CREATE (p3:Produto {
  nome: 'Vinho Reservado',
  preco: 120.00,
  categoria: 'Bebidas'
});

// PASSO 8: CRIAR NÓS - AGÊNCIA
// ============================================================================
CREATE (ag1:AgenciaViagem {
  id: 'A001',
  razaoSocial: 'TravelBrasil Turismo Ltda',
  cnpj: '12.345.678/0001-99',
  responsavel: 'Carlos Mendes',
  telefone: '(11) 3000-0000'
});

// PASSO 9: CRIAR NÓS - CIDADES
// ============================================================================
CREATE (c1:Cidade {
  nome: 'São Paulo',
  uf: 'SP',
  regiao: 'Sudeste',
  populacao: 12300000
});

CREATE (c2:Cidade {
  nome: 'Rio de Janeiro',
  uf: 'RJ',
  regiao: 'Sudeste',
  populacao: 6700000
});

// PASSO 10: CRIAR RELACIONAMENTOS - HÓSPEDE → RESERVA (RESERVOU)
// ============================================================================
MATCH (h1:Hospede {id: 'H001'}), (r1:Reserva {id: 'R001'})
CREATE (h1)-[:RESERVOU {data: date('2026-05-15'), canal: 'Site'}]->(r1);

MATCH (h2:Hospede {id: 'H002'}), (r2:Reserva {id: 'R002'})
CREATE (h2)-[:RESERVOU {data: date('2026-05-20'), canal: 'Agência'}]->(r2);

MATCH (h3:Hospede {id: 'H003'}), (r3:Reserva {id: 'R003'})
CREATE (h3)-[:RESERVOU {data: date('2026-06-01'), canal: 'Telefone'}]->(r3);

// PASSO 11: CRIAR RELACIONAMENTOS - RESERVA → ACOMODAÇÃO (TIPO)
// ============================================================================
MATCH (r1:Reserva {id: 'R001'}), (a1:Acomodacao {tipo: 'Standard Duplo'})
CREATE (r1)-[:TIPO]->(a1);

MATCH (r2:Reserva {id: 'R002'}), (a2:Acomodacao {tipo: 'Premium'})
CREATE (r2)-[:TIPO]->(a2);

MATCH (r3:Reserva {id: 'R003'}), (a2:Acomodacao {tipo: 'Premium'})
CREATE (r3)-[:TIPO]->(a2);

// PASSO 12: CRIAR RELACIONAMENTOS - RESERVA → SERVIÇO/PRODUTO (CONSUMIU)
// ============================================================================
MATCH (r1:Reserva {id: 'R001'}), (s1:Servico {nome: 'Lavanderia'})
CREATE (r1)-[:CONSUMIU {
  quantidade: 2,
  valorUnitario: 30.00,
  valorTotal: 60.00,
  data: date('2026-06-02')
}]->(s1);

MATCH (r1:Reserva {id: 'R001'}), (p1:Produto {nome: 'Cerveja Heineken'})
CREATE (r1)-[:CONSUMIU {
  quantidade: 4,
  valorUnitario: 15.00,
  valorTotal: 60.00,
  data: date('2026-06-02')
}]->(p1);

MATCH (r2:Reserva {id: 'R002'}), (s2:Servico {nome: 'Spa'})
CREATE (r2)-[:CONSUMIU {
  quantidade: 1,
  valorUnitario: 150.00,
  valorTotal: 150.00,
  data: date('2026-06-11')
}]->(s2);

MATCH (r2:Reserva {id: 'R002'}), (p2:Produto {nome: 'Picanha 500g'})
CREATE (r2)-[:CONSUMIU {
  quantidade: 1,
  valorUnitario: 85.00,
  valorTotal: 85.00,
  data: date('2026-06-11')
}]->(p2);

MATCH (r3:Reserva {id: 'R003'}), (s1:Servico {nome: 'Lavanderia'})
CREATE (r3)-[:CONSUMIU {
  quantidade: 3,
  valorUnitario: 30.00,
  valorTotal: 90.00,
  data: date('2026-07-16')
}]->(s1);

// PASSO 13: CRIAR RELACIONAMENTOS - AGÊNCIA → RESERVA (INTERMEDIOU)
// ============================================================================
MATCH (ag1:AgenciaViagem {id: 'A001'}), (r2:Reserva {id: 'R002'})
CREATE (ag1)-[:INTERMEDIOU {comissao: 90.00, percentual: 10.0}]->(r2);

// PASSO 14: CRIAR RELACIONAMENTOS - HÓSPEDE ↔ HÓSPEDE (AMIGO_DE)
// ============================================================================
MATCH (h1:Hospede {id: 'H001'}), (h3:Hospede {id: 'H003'})
CREATE (h1)-[:AMIGO_DE {desde: date('2020-01-15')}]->(h3);

MATCH (h3:Hospede {id: 'H003'}), (h1:Hospede {id: 'H001'})
CREATE (h3)-[:AMIGO_DE {desde: date('2020-01-15')}]->(h1);

// PASSO 15: CRIAR RELACIONAMENTOS - HÓSPEDE → CIDADE (MORA_EM)
// ============================================================================
MATCH (h1:Hospede {id: 'H001'}), (c1:Cidade {nome: 'São Paulo'})
CREATE (h1)-[:MORA_EM {desde: date('2015-03-01')}]->(c1);

MATCH (h3:Hospede {id: 'H003'}), (c1:Cidade {nome: 'São Paulo'})
CREATE (h3)-[:MORA_EM {desde: date('2018-07-10')}]->(c1);

MATCH (h2:Hospede {id: 'H002'}), (c2:Cidade {nome: 'Rio de Janeiro'})
CREATE (h2)-[:MORA_EM {desde: date('2010-05-20')}]->(c2);

// PASSO 16: CRIAR RELACIONAMENTOS - HÓSPEDE → ACOMODAÇÃO (AVALIOU)
// ============================================================================
MATCH (h1:Hospede {id: 'H001'}), (a1:Acomodacao {tipo: 'Standard Duplo'})
CREATE (h1)-[:AVALIOU {
  nota: 4,
  comentario: 'Ótimo custo-benefício, quarto limpo e confortável',
  data: date('2026-06-06')
}]->(a1);

MATCH (h2:Hospede {id: 'H002'}), (a2:Acomodacao {tipo: 'Premium'})
CREATE (h2)-[:AVALIOU {
  nota: 5,
  comentario: 'Excelente! Vista maravilhosa e atendimento impecável',
  data: date('2026-06-13')
}]->(a2);

MATCH (h3:Hospede {id: 'H003'}), (a2:Acomodacao {tipo: 'Premium'})
CREATE (h3)-[:AVALIOU {
  nota: 5,
  comentario: 'Perfeito para viagem a dois',
  data: date('2026-07-21')
}]->(a2);

// PASSO 17: CRIAR RELACIONAMENTOS - ACOMODAÇÃO → ACOMODAÇÃO (UPGRADE_PARA)
// ============================================================================
MATCH (a1:Acomodacao {tipo: 'Standard Duplo'}), (a2:Acomodacao {tipo: 'Premium'})
CREATE (a1)-[:UPGRADE_PARA {diferencaPreco: 200.00}]->(a2);

MATCH (a2:Acomodacao {tipo: 'Premium'}), (a3:Acomodacao {tipo: 'Luxo'})
CREATE (a2)-[:UPGRADE_PARA {diferencaPreco: 350.00}]->(a3);

// PASSO 18: CRIAR RELACIONAMENTOS - CIDADE ↔ CIDADE (SIMILAR_A)
// ============================================================================
MATCH (c1:Cidade {nome: 'São Paulo'}), (c2:Cidade {nome: 'Rio de Janeiro'})
CREATE (c1)-[:SIMILAR_A {distanciaKm: 430, tempoViagemHoras: 6.0}]->(c2);

MATCH (c2:Cidade {nome: 'Rio de Janeiro'}), (c1:Cidade {nome: 'São Paulo'})
CREATE (c2)-[:SIMILAR_A {distanciaKm: 430, tempoViagemHoras: 6.0}]->(c1);

// ============================================================================
// VERIFICAÇÃO: CONTAR NÓS E RELACIONAMENTOS CRIADOS
// ============================================================================
MATCH (n) RETURN labels(n)[0] AS Tipo, count(n) AS Quantidade
ORDER BY Tipo;

MATCH ()-[r]->() RETURN type(r) AS Relacionamento, count(r) AS Quantidade
ORDER BY Relacionamento;

// ============================================================================
// QUERY 1: FILTRAGEM COLABORATIVA (RECOMENDAÇÃO POR SIMILARIDADE)
// ============================================================================
// Buscar hóspedes similares ao João e recomendar acomodações
MATCH (joao:Hospede {nome:'João Silva'})-[:RESERVOU]->()-[:TIPO]->(a1:Acomodacao)
MATCH (outros:Hospede)-[:RESERVOU]->()-[:TIPO]->(a1)
WHERE joao <> outros
MATCH (outros)-[:RESERVOU]->()-[:TIPO]->(a2:Acomodacao)
WHERE NOT (joao)-[:RESERVOU]->()-[:TIPO]->(a2)
RETURN a2.tipo AS Recomendacao, 
       a2.precoDiaria AS Preco,
       COUNT(DISTINCT outros) AS UsuariosSimilares
ORDER BY UsuariosSimilares DESC, Preco ASC
LIMIT 3;

// ============================================================================
// QUERY 2: RECOMENDAÇÃO SOCIAL (BASEADA EM AMIGOS)
// ============================================================================
// Buscar amigos do João (até 2 graus) e ver o que eles avaliaram bem
MATCH (joao:Hospede {nome:'João Silva'})-[:AMIGO_DE*1..2]-(amigo:Hospede)
MATCH (amigo)-[:RESERVOU]->()-[:TIPO]->(a:Acomodacao)
MATCH (amigo)-[av:AVALIOU]->(a)
WHERE av.nota >= 4 
  AND NOT (joao)-[:RESERVOU]->()-[:TIPO]->(a)
RETURN a.tipo AS Acomodacao,
       a.precoDiaria AS Preco,
       COLLECT(DISTINCT amigo.nome) AS RecomendadoPor,
       AVG(av.nota) AS NotaMedia,
       COLLECT(DISTINCT av.comentario) AS Comentarios
ORDER BY NotaMedia DESC, Preco ASC
LIMIT 5;

// ============================================================================
// QUERY 3: CROSS-SELLING (PRODUTOS FREQUENTEMENTE CONSUMIDOS JUNTOS)
// ============================================================================
// Descobrir produtos consumidos junto com Cerveja
MATCH (r:Reserva)-[:CONSUMIU]->(p1:Produto {nome: 'Cerveja Heineken'})
MATCH (r)-[:CONSUMIU]->(p2)
WHERE p1 <> p2
RETURN p2.nome AS ProdutoComplementar,
       labels(p2)[0] AS Tipo,
       p2.preco AS Preco,
       COUNT(r) AS FrequenciaJunta
ORDER BY FrequenciaJunta DESC
LIMIT 5;

// ============================================================================
// QUERY 4: PADRÕES TEMPORAIS (SAZONALIDADE POR REGIÃO)
// ============================================================================
// Descobrir quando hóspedes de cada cidade costumam reservar
MATCH (h:Hospede)-[:MORA_EM]->(c:Cidade)
MATCH (h)-[:RESERVOU]->(r:Reserva)
RETURN c.nome AS Cidade,
       r.dataEntrada.month AS Mes,
       COUNT(r) AS TotalReservas,
       AVG(r.valorTotal) AS TicketMedio
ORDER BY Cidade, Mes;

// ============================================================================
// QUERY 5: OPORTUNIDADE DE UPGRADE
// ============================================================================
// Identificar hóspedes que já fizeram upgrade no passado
MATCH (h:Hospede)-[:RESERVOU]->(r1:Reserva)-[:TIPO]->(a1:Acomodacao)
MATCH (h)-[:RESERVOU]->(r2:Reserva)-[:TIPO]->(a2:Acomodacao)
WHERE r2.dataEntrada > r1.dataEntrada
  AND a2.precoDiaria > a1.precoDiaria * 1.5
RETURN h.nome AS Hospede,
       a1.tipo AS PrimeiraReserva,
       a2.tipo AS UpgradePara,
       (a2.precoDiaria - a1.precoDiaria) AS DiferencaPreco
ORDER BY DiferencaPreco DESC;

// ============================================================================
// QUERY 6: ANÁLISE DE AVALIAÇÕES
// ============================================================================
// Ver todas as avaliações e médias por acomodação
MATCH (a:Acomodacao)<-[av:AVALIOU]-(h:Hospede)
RETURN a.tipo AS Acomodacao,
       a.precoDiaria AS Preco,
       AVG(av.nota) AS NotaMedia,
       COUNT(av) AS TotalAvaliacoes,
       COLLECT({hospede: h.nome, nota: av.nota, comentario: av.comentario}) AS Avaliacoes
ORDER BY NotaMedia DESC, TotalAvaliacoes DESC;

// ============================================================================
// QUERY 7: HÓSPEDES MAIS ATIVOS
// ============================================================================
// Ranking de hóspedes por número de reservas e valor total gasto
MATCH (h:Hospede)-[:RESERVOU]->(r:Reserva)
OPTIONAL MATCH (r)-[c:CONSUMIU]->()
RETURN h.nome AS Hospede,
       h.email AS Email,
       COUNT(DISTINCT r) AS TotalReservas,
       SUM(r.valorTotal) AS ValorDiarias,
       SUM(c.valorTotal) AS ValorConsumos,
       SUM(r.valorTotal) + COALESCE(SUM(c.valorTotal), 0) AS ValorTotalGasto
ORDER BY ValorTotalGasto DESC;

// ============================================================================
// QUERY 8: ANÁLISE DE CONSUMO POR TIPO DE ACOMODAÇÃO
// ============================================================================
// Ver padrão de consumo de cada tipo de acomodação
MATCH (r:Reserva)-[:TIPO]->(a:Acomodacao)
OPTIONAL MATCH (r)-[c:CONSUMIU]->(item)
RETURN a.tipo AS TipoAcomodacao,
       COUNT(DISTINCT r) AS TotalReservas,
       COLLECT(DISTINCT item.nome) AS ItensConsumidos,
       SUM(c.valorTotal) AS ConsumoTotal,
       AVG(c.valorTotal) AS ConsumoMedioPorReserva
ORDER BY ConsumoTotal DESC;

// ============================================================================
// QUERY 9: CAMINHO MAIS CURTO ENTRE DOIS HÓSPEDES (REDE SOCIAL)
// ============================================================================
// Encontrar conexão social entre João e Maria
MATCH path = shortestPath(
  (h1:Hospede {nome: 'João Silva'})-[:AMIGO_DE*]-(h2:Hospede {nome: 'Maria Santos'})
)
RETURN [node IN nodes(path) | node.nome] AS CaminhoSocial,
       length(path) AS GrausSeparacao;

// ============================================================================
// QUERY 10: PRODUTOS/SERVIÇOS MAIS LUCRATIVOS
// ============================================================================
// Ranking de produtos e serviços por receita
MATCH (r:Reserva)-[c:CONSUMIU]->(item)
RETURN item.nome AS Item,
       labels(item)[0] AS Tipo,
       item.preco AS PrecoUnitario,
       SUM(c.quantidade) AS QuantidadeTotal,
       SUM(c.valorTotal) AS ReceitaTotal
ORDER BY ReceitaTotal DESC
LIMIT 10;

// ============================================================================
// FIM DO SCRIPT
// ============================================================================
