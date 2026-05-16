# 🔍 Queries para Executar no Neo4j Browser

Copie e cole cada query **individualmente** no Neo4j Browser.

---

## ✅ PASSO 1: Limpar banco (opcional)

```cypher
MATCH (n) DETACH DELETE n;
```

⚠️ **ATENÇÃO:** Isso apaga TUDO! Use apenas se quiser recomeçar do zero.

---

## ✅ PASSO 2: Criar índices

Copie e cole **uma por vez**:

```cypher
CREATE INDEX hospede_cpf IF NOT EXISTS FOR (h:Hospede) ON (h.cpf);
```

```cypher
CREATE INDEX hospede_email IF NOT EXISTS FOR (h:Hospede) ON (h.email);
```

```cypher
CREATE INDEX reserva_data_entrada IF NOT EXISTS FOR (r:Reserva) ON (r.dataEntrada);
```

```cypher
CREATE INDEX reserva_status IF NOT EXISTS FOR (r:Reserva) ON (r.status);
```

```cypher
CREATE INDEX acomodacao_tipo IF NOT EXISTS FOR (a:Acomodacao) ON (a.tipo);
```

---

## ✅ PASSO 3: Criar todos os nós e relacionamentos

**Copie e cole o arquivo:** `neo4j-browser-ready.cypher` (a partir da linha com `CREATE`)

Ou use o comando abaixo (COMPLETO):

```cypher
CREATE
(h1:Hospede {id: 'H001', nome: 'João Silva', cpf: '111.111.111-11', endereco: 'Rua A, 100, São Paulo, SP', telefone: '(11) 91111-1111', email: 'joao.silva@email.com'}),
(h2:Hospede {id: 'H002', nome: 'Maria Santos', cpf: '222.222.222-22', endereco: 'Av. B, 200, Rio de Janeiro, RJ', telefone: '(21) 92222-2222', email: 'maria.santos@email.com'}),
(h3:Hospede {id: 'H003', nome: 'Pedro Costa', cpf: '333.333.333-33', endereco: 'Rua C, 300, São Paulo, SP', telefone: '(11) 93333-3333', email: 'pedro.costa@email.com'}),
(a1:Acomodacao {tipo: 'Standard Duplo', precoDiaria: 250.00, capacidade: 2}),
(a2:Acomodacao {tipo: 'Premium', precoDiaria: 450.00, capacidade: 3}),
(a3:Acomodacao {tipo: 'Luxo', precoDiaria: 800.00, capacidade: 4}),
(r1:Reserva {id: 'R001', dataEntrada: date('2026-06-01'), dataSaida: date('2026-06-05'), status: 'finalizada', valorTotal: 1000.00}),
(r2:Reserva {id: 'R002', dataEntrada: date('2026-06-10'), dataSaida: date('2026-06-12'), status: 'finalizada', valorTotal: 900.00}),
(r3:Reserva {id: 'R003', dataEntrada: date('2026-07-15'), dataSaida: date('2026-07-20'), status: 'confirmada', valorTotal: 2250.00}),
(s1:Servico {nome: 'Lavanderia', preco: 30.00}),
(s2:Servico {nome: 'Spa', preco: 150.00}),
(s3:Servico {nome: 'Transfer', preco: 80.00}),
(p1:Produto {nome: 'Cerveja Heineken', preco: 15.00}),
(p2:Produto {nome: 'Picanha 500g', preco: 85.00}),
(p3:Produto {nome: 'Vinho Reservado', preco: 120.00}),
(ag1:AgenciaViagem {id: 'A001', razaoSocial: 'TravelBrasil Turismo Ltda', cnpj: '12.345.678/0001-99'}),
(c1:Cidade {nome: 'São Paulo', uf: 'SP'}),
(c2:Cidade {nome: 'Rio de Janeiro', uf: 'RJ'}),
(h1)-[:RESERVOU {data: date('2026-05-15')}]->(r1),
(h2)-[:RESERVOU {data: date('2026-05-20')}]->(r2),
(h3)-[:RESERVOU {data: date('2026-06-01')}]->(r3),
(r1)-[:TIPO]->(a1),
(r2)-[:TIPO]->(a2),
(r3)-[:TIPO]->(a2),
(r1)-[:CONSUMIU {quantidade: 2, valorTotal: 60.00}]->(s1),
(r1)-[:CONSUMIU {quantidade: 4, valorTotal: 60.00}]->(p1),
(r2)-[:CONSUMIU {quantidade: 1, valorTotal: 150.00}]->(s2),
(r2)-[:CONSUMIU {quantidade: 1, valorTotal: 85.00}]->(p2),
(r3)-[:CONSUMIU {quantidade: 3, valorTotal: 90.00}]->(s1),
(ag1)-[:INTERMEDIOU {comissao: 90.00}]->(r2),
(h1)-[:AMIGO_DE]->(h3),
(h3)-[:AMIGO_DE]->(h1),
(h1)-[:MORA_EM]->(c1),
(h3)-[:MORA_EM]->(c1),
(h2)-[:MORA_EM]->(c2),
(h1)-[:AVALIOU {nota: 4, comentario: 'Ótimo custo-benefício'}]->(a1),
(h2)-[:AVALIOU {nota: 5, comentario: 'Excelente!'}]->(a2),
(h3)-[:AVALIOU {nota: 5, comentario: 'Perfeito'}]->(a2),
(a1)-[:UPGRADE_PARA {diferencaPreco: 200.00}]->(a2),
(a2)-[:UPGRADE_PARA {diferencaPreco: 350.00}]->(a3),
(c1)-[:SIMILAR_A {distanciaKm: 430}]->(c2),
(c2)-[:SIMILAR_A {distanciaKm: 430}]->(c1);
```

---

## ✅ PASSO 4: Verificar criação

```cypher
MATCH (n) RETURN labels(n)[0] AS Tipo, count(n) AS Quantidade ORDER BY Tipo;
```

**Resultado esperado:**
- Hospede: 3
- Reserva: 3
- Acomodacao: 3
- Servico: 3
- Produto: 3
- Cidade: 2
- AgenciaViagem: 1

**Total:** 13 nós

---

## 📊 QUERIES DE ANÁLISE

### Query 1: Filtragem Colaborativa

```cypher
MATCH (joao:Hospede {nome:'João Silva'})-[:RESERVOU]->()-[:TIPO]->(a1:Acomodacao)
MATCH (outros:Hospede)-[:RESERVOU]->()-[:TIPO]->(a1)
WHERE joao <> outros
MATCH (outros)-[:RESERVOU]->()-[:TIPO]->(a2:Acomodacao)
WHERE NOT (joao)-[:RESERVOU]->()-[:TIPO]->(a2)
RETURN a2.tipo AS Recomendacao, 
       a2.precoDiaria AS Preco,
       COUNT(DISTINCT outros) AS UsuariosSimilares
ORDER BY UsuariosSimilares DESC
LIMIT 3;
```

---

### Query 2: Recomendação Social

```cypher
MATCH (joao:Hospede {nome:'João Silva'})-[:AMIGO_DE*1..2]-(amigo:Hospede)
MATCH (amigo)-[:RESERVOU]->()-[:TIPO]->(a:Acomodacao)
MATCH (amigo)-[av:AVALIOU]->(a)
WHERE av.nota >= 4 
  AND NOT (joao)-[:RESERVOU]->()-[:TIPO]->(a)
RETURN a.tipo AS Acomodacao,
       a.precoDiaria AS Preco,
       COLLECT(DISTINCT amigo.nome) AS RecomendadoPor,
       AVG(av.nota) AS NotaMedia
ORDER BY NotaMedia DESC
LIMIT 5;
```

---

### Query 3: Cross-Selling

```cypher
MATCH (r:Reserva)-[:CONSUMIU]->(p1:Produto {nome: 'Cerveja Heineken'})
MATCH (r)-[:CONSUMIU]->(p2)
WHERE p1 <> p2
RETURN p2.nome AS ProdutoComplementar,
       labels(p2)[0] AS Tipo,
       COUNT(r) AS FrequenciaJunta
ORDER BY FrequenciaJunta DESC;
```

---

### Query 4: Hóspedes Mais Ativos

```cypher
MATCH (h:Hospede)-[:RESERVOU]->(r:Reserva)
OPTIONAL MATCH (r)-[c:CONSUMIU]->()
RETURN h.nome AS Hospede,
       COUNT(DISTINCT r) AS TotalReservas,
       SUM(r.valorTotal) AS ValorDiarias,
       SUM(c.valorTotal) AS ValorConsumos,
       SUM(r.valorTotal) + COALESCE(SUM(c.valorTotal), 0) AS ValorTotalGasto
ORDER BY ValorTotalGasto DESC;
```

---

### Query 5: Análise de Avaliações

```cypher
MATCH (a:Acomodacao)<-[av:AVALIOU]-(h:Hospede)
RETURN a.tipo AS Acomodacao,
       a.precoDiaria AS Preco,
       AVG(av.nota) AS NotaMedia,
       COUNT(av) AS TotalAvaliacoes,
       COLLECT({hospede: h.nome, nota: av.nota, comentario: av.comentario}) AS Avaliacoes
ORDER BY NotaMedia DESC;
```

---

### Query 6: Visualizar Grafo Completo

```cypher
MATCH (n) RETURN n LIMIT 100;
```

---

## 🎨 VISUALIZAÇÕES ESPECIAIS

### Subgrafo: Um hóspede e suas conexões

```cypher
MATCH path = (h:Hospede {nome: 'João Silva'})-[*1..2]-(connected)
RETURN path;
```

---

### Subgrafo: Reservas e consumos

```cypher
MATCH path = (r:Reserva)-[:CONSUMIU]->(item)
RETURN path;
```

---

### Rede social de hóspedes

```cypher
MATCH path = (h1:Hospede)-[:AMIGO_DE]-(h2:Hospede)
RETURN path;
```

---

## ✅ Pronto!

Agora você tem o grafo completo funcionando no Neo4j Browser! 🚀
