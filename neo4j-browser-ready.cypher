// ============================================================================
// EXECUTAR NO NEO4J BROWSER - COPIE E COLE ESTE ARQUIVO COMPLETO
// ============================================================================
// Neo4j ReservatiON - Sistema de Grafos para Hotel
// Hercules Freitas - PECE USP - eEDB-016
// ============================================================================

// PASSO 1: LIMPAR BANCO (CUIDADO: APAGA TUDO!)
MATCH (n) DETACH DELETE n;

// PASSO 2: CRIAR ÍNDICES
CREATE INDEX hospede_cpf IF NOT EXISTS FOR (h:Hospede) ON (h.cpf);
CREATE INDEX hospede_email IF NOT EXISTS FOR (h:Hospede) ON (h.email);
CREATE INDEX reserva_data_entrada IF NOT EXISTS FOR (r:Reserva) ON (r.dataEntrada);
CREATE INDEX reserva_status IF NOT EXISTS FOR (r:Reserva) ON (r.status);
CREATE INDEX acomodacao_tipo IF NOT EXISTS FOR (a:Acomodacao) ON (a.tipo);

// PASSO 3: CRIAR TODOS OS NÓS E RELACIONAMENTOS
CREATE
// Hóspedes
(h1:Hospede {id: 'H001', nome: 'João Silva', cpf: '111.111.111-11', endereco: 'Rua A, 100, São Paulo, SP', telefone: '(11) 91111-1111', email: 'joao.silva@email.com'}),
(h2:Hospede {id: 'H002', nome: 'Maria Santos', cpf: '222.222.222-22', endereco: 'Av. B, 200, Rio de Janeiro, RJ', telefone: '(21) 92222-2222', email: 'maria.santos@email.com'}),
(h3:Hospede {id: 'H003', nome: 'Pedro Costa', cpf: '333.333.333-33', endereco: 'Rua C, 300, São Paulo, SP', telefone: '(11) 93333-3333', email: 'pedro.costa@email.com'}),

// Acomodações
(a1:Acomodacao {tipo: 'Standard Duplo', precoDiaria: 250.00, capacidade: 2, descricao: 'Quarto padrão com cama de casal'}),
(a2:Acomodacao {tipo: 'Premium', precoDiaria: 450.00, capacidade: 3, descricao: 'Quarto premium com vista panorâmica'}),
(a3:Acomodacao {tipo: 'Luxo', precoDiaria: 800.00, capacidade: 4, descricao: 'Suíte de luxo com jacuzzi e varanda'}),

// Reservas
(r1:Reserva {id: 'R001', dataEntrada: date('2026-06-01'), dataSaida: date('2026-06-05'), status: 'finalizada', valorTotal: 1000.00, numeroDiarias: 4}),
(r2:Reserva {id: 'R002', dataEntrada: date('2026-06-10'), dataSaida: date('2026-06-12'), status: 'finalizada', valorTotal: 900.00, numeroDiarias: 2}),
(r3:Reserva {id: 'R003', dataEntrada: date('2026-07-15'), dataSaida: date('2026-07-20'), status: 'confirmada', valorTotal: 2250.00, numeroDiarias: 5}),

// Serviços
(s1:Servico {nome: 'Lavanderia', preco: 30.00, categoria: 'Utilidades'}),
(s2:Servico {nome: 'Spa', preco: 150.00, categoria: 'Bem-estar'}),
(s3:Servico {nome: 'Transfer', preco: 80.00, categoria: 'Transporte'}),

// Produtos
(p1:Produto {nome: 'Cerveja Heineken', preco: 15.00, categoria: 'Bebidas'}),
(p2:Produto {nome: 'Picanha 500g', preco: 85.00, categoria: 'Alimentos'}),
(p3:Produto {nome: 'Vinho Reservado', preco: 120.00, categoria: 'Bebidas'}),

// Agência
(ag1:AgenciaViagem {id: 'A001', razaoSocial: 'TravelBrasil Turismo Ltda', cnpj: '12.345.678/0001-99', responsavel: 'Carlos Mendes', telefone: '(11) 3000-0000'}),

// Cidades
(c1:Cidade {nome: 'São Paulo', uf: 'SP', regiao: 'Sudeste', populacao: 12300000}),
(c2:Cidade {nome: 'Rio de Janeiro', uf: 'RJ', regiao: 'Sudeste', populacao: 6700000}),

// Relacionamentos: Hóspede → Reserva
(h1)-[:RESERVOU {data: date('2026-05-15'), canal: 'Site'}]->(r1),
(h2)-[:RESERVOU {data: date('2026-05-20'), canal: 'Agência'}]->(r2),
(h3)-[:RESERVOU {data: date('2026-06-01'), canal: 'Telefone'}]->(r3),

// Relacionamentos: Reserva → Acomodação
(r1)-[:TIPO]->(a1),
(r2)-[:TIPO]->(a2),
(r3)-[:TIPO]->(a2),

// Relacionamentos: Reserva → Serviço/Produto (CONSUMIU)
(r1)-[:CONSUMIU {quantidade: 2, valorUnitario: 30.00, valorTotal: 60.00, data: date('2026-06-02')}]->(s1),
(r1)-[:CONSUMIU {quantidade: 4, valorUnitario: 15.00, valorTotal: 60.00, data: date('2026-06-02')}]->(p1),
(r2)-[:CONSUMIU {quantidade: 1, valorUnitario: 150.00, valorTotal: 150.00, data: date('2026-06-11')}]->(s2),
(r2)-[:CONSUMIU {quantidade: 1, valorUnitario: 85.00, valorTotal: 85.00, data: date('2026-06-11')}]->(p2),
(r3)-[:CONSUMIU {quantidade: 3, valorUnitario: 30.00, valorTotal: 90.00, data: date('2026-07-16')}]->(s1),

// Relacionamentos: Agência → Reserva
(ag1)-[:INTERMEDIOU {comissao: 90.00, percentual: 10.0}]->(r2),

// Relacionamentos: Hóspede ↔ Hóspede (AMIGO_DE - bidirecional)
(h1)-[:AMIGO_DE {desde: date('2020-01-15')}]->(h3),
(h3)-[:AMIGO_DE {desde: date('2020-01-15')}]->(h1),

// Relacionamentos: Hóspede → Cidade
(h1)-[:MORA_EM {desde: date('2015-03-01')}]->(c1),
(h3)-[:MORA_EM {desde: date('2018-07-10')}]->(c1),
(h2)-[:MORA_EM {desde: date('2010-05-20')}]->(c2),

// Relacionamentos: Hóspede → Acomodação (AVALIOU)
(h1)-[:AVALIOU {nota: 4, comentario: 'Ótimo custo-benefício, quarto limpo e confortável', data: date('2026-06-06')}]->(a1),
(h2)-[:AVALIOU {nota: 5, comentario: 'Excelente! Vista maravilhosa e atendimento impecável', data: date('2026-06-13')}]->(a2),
(h3)-[:AVALIOU {nota: 5, comentario: 'Perfeito para viagem a dois', data: date('2026-07-21')}]->(a2),

// Relacionamentos: Acomodação → Acomodação (UPGRADE_PARA)
(a1)-[:UPGRADE_PARA {diferencaPreco: 200.00}]->(a2),
(a2)-[:UPGRADE_PARA {diferencaPreco: 350.00}]->(a3),

// Relacionamentos: Cidade ↔ Cidade (SIMILAR_A - bidirecional)
(c1)-[:SIMILAR_A {distanciaKm: 430, tempoViagemHoras: 6.0}]->(c2),
(c2)-[:SIMILAR_A {distanciaKm: 430, tempoViagemHoras: 6.0}]->(c1);

// PASSO 4: VERIFICAR CRIAÇÃO
MATCH (n) RETURN labels(n)[0] AS Tipo, count(n) AS Quantidade ORDER BY Tipo;
