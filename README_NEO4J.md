# 🚀 Neo4j + Docker Compose - Sistema ReservatiON

Sistema completo para executar o banco de dados de grafos Neo4j com todas as queries do EX02.

---

## 📋 Pré-requisitos

- Docker (versão 20.10+)
- Docker Compose (versão 2.0+)
- Mínimo 4GB de RAM disponível

---

## 🏃 Como usar

### 1. **Subir o Neo4j**

```bash
# No diretório onde está o docker-compose.yml
docker-compose up -d
```

Aguarde ~30 segundos para o Neo4j inicializar completamente.

### 2. **Verificar se está rodando**

```bash
docker-compose ps
```

Deve aparecer:
```
NAME                STATUS              PORTS
neo4j_reservaton    Up 30 seconds       0.0.0.0:7474->7474/tcp, 0.0.0.0:7687->7687/tcp
```

### 3. **Acessar o Neo4j Browser**

Abra no navegador:
```
http://localhost:7474
```

**Credenciais:**
- **Usuário:** `neo4j`
- **Senha:** `reservaton123`

### 4. **Executar o script de criação**

No Neo4j Browser, copie e cole o conteúdo do arquivo:
```
init-scripts/01-create-graph.cypher
```

Ou execute linha por linha conforme necessário.

### 5. **Executar queries individuais**

Todas as 10 queries estão documentadas no arquivo `.cypher`. Copie e execute no Neo4j Browser.

---

## 📁 Estrutura de Arquivos

```
.
├── docker-compose.yml                 # Configuração do Docker
├── init-scripts/
│   └── 01-create-graph.cypher        # Script completo de criação
└── README_NEO4J.md                   # Este arquivo
```

---

## 🔍 Queries Disponíveis

O script `01-create-graph.cypher` contém:

### **Queries de Análise:**

1. ✅ **Filtragem Colaborativa** - Recomendação por similaridade
2. ✅ **Recomendação Social** - Baseada em amigos
3. ✅ **Cross-Selling** - Produtos consumidos juntos
4. ✅ **Padrões Temporais** - Sazonalidade por região
5. ✅ **Oportunidade de Upgrade** - Histórico de evolução
6. ✅ **Análise de Avaliações** - Médias por acomodação
7. ✅ **Hóspedes Mais Ativos** - Ranking por gasto
8. ✅ **Consumo por Tipo** - Padrão por acomodação
9. ✅ **Rede Social** - Caminho entre hóspedes
10. ✅ **Produtos Lucrativos** - Ranking por receita

---

## 📊 Dados Criados

### **Nós (13 total):**
- 3 Hóspedes (João Silva, Maria Santos, Pedro Costa)
- 3 Reservas (R001, R002, R003)
- 3 Acomodações (Standard Duplo, Premium, Luxo)
- 3 Serviços (Lavanderia, Spa, Transfer)
- 3 Produtos (Cerveja, Picanha, Vinho)
- 1 Agência (TravelBrasil)
- 2 Cidades (São Paulo, Rio de Janeiro)

### **Relacionamentos (21 total):**
- 3x RESERVOU
- 3x TIPO
- 5x CONSUMIU
- 1x INTERMEDIOU
- 2x AMIGO_DE (bidirecional)
- 3x MORA_EM
- 3x AVALIOU
- 2x UPGRADE_PARA
- 2x SIMILAR_A (bidirecional)

---

## 🎨 Visualização

No Neo4j Browser, após executar o script, execute:

```cypher
MATCH (n) RETURN n LIMIT 100;
```

Você verá o grafo completo com todos os nós e relacionamentos!

---

## 🛠️ Comandos Úteis

### **Parar o Neo4j:**
```bash
docker-compose down
```

### **Parar e remover dados (limpar tudo):**
```bash
docker-compose down -v
```

### **Ver logs:**
```bash
docker-compose logs -f neo4j
```

### **Reiniciar:**
```bash
docker-compose restart
```

### **Ver status de saúde:**
```bash
docker-compose ps
```

---

## 🔧 Configurações

### **Memória:**

O Neo4j está configurado com:
- Heap inicial: 512MB
- Heap máximo: 2GB
- Page cache: 1GB

Para ajustar, edite no `docker-compose.yml`:
```yaml
- NEO4J_server_memory_heap_max__size=2G
- NEO4J_server_memory_pagecache_size=1G
```

### **Portas:**

- **7474:** Neo4j Browser (HTTP)
- **7687:** Bolt protocol (drivers)

Para alterar, mude no `docker-compose.yml`:
```yaml
ports:
  - "7474:7474"   # HTTP
  - "7687:7687"   # Bolt
```

---

## 📚 Plugins Instalados

- ✅ **APOC** - Procedimentos e funções extras
- ✅ **Graph Data Science** - Algoritmos de análise de grafos

### **Usar APOC:**
```cypher
RETURN apoc.version();
```

### **Usar GDS:**
```cypher
RETURN gds.version();
```

---

## 🐛 Troubleshooting

### **Neo4j não inicia:**

1. Verifique se as portas estão livres:
```bash
lsof -i :7474
lsof -i :7687
```

2. Veja os logs:
```bash
docker-compose logs neo4j
```

3. Aguarde mais tempo (primeiro start pode demorar 1-2 min)

### **Erro de memória:**

Aumente a memória disponível para Docker:
- Docker Desktop: Settings → Resources → Memory → 4GB+

### **Senha não funciona:**

Se já executou antes, os dados persistem. Para resetar:
```bash
docker-compose down -v
docker-compose up -d
```

### **Erro "database unavailable":**

Aguarde o healthcheck:
```bash
docker-compose ps
```

Quando aparecer `healthy` no STATUS, pode usar.

---

## 💾 Backup e Restore

### **Backup:**
```bash
docker exec neo4j_reservaton neo4j-admin database dump neo4j --to-path=/data/backups
docker cp neo4j_reservaton:/data/backups ./backups
```

### **Restore:**
```bash
docker cp ./backups/neo4j.dump neo4j_reservaton:/data/backups/
docker exec neo4j_reservaton neo4j-admin database load neo4j --from-path=/data/backups
```

---

## 📖 Recursos Adicionais

### **Documentação oficial:**
- Neo4j: https://neo4j.com/docs/
- Cypher: https://neo4j.com/docs/cypher-manual/
- APOC: https://neo4j.com/labs/apoc/
- GDS: https://neo4j.com/docs/graph-data-science/

### **Tutoriais:**
- Cypher básico: https://neo4j.com/graphacademy/online-training/introduction-to-neo4j/
- Graph Data Science: https://neo4j.com/graphacademy/online-training/graph-data-science/

---

## 🎯 Exemplos de Queries Rápidas

### **Ver todos os hóspedes:**
```cypher
MATCH (h:Hospede) RETURN h;
```

### **Ver todas as reservas com acomodações:**
```cypher
MATCH (h:Hospede)-[:RESERVOU]->(r:Reserva)-[:TIPO]->(a:Acomodacao)
RETURN h.nome, r.id, a.tipo, r.valorTotal;
```

### **Contar nós por tipo:**
```cypher
MATCH (n)
RETURN labels(n)[0] AS Tipo, count(n) AS Quantidade
ORDER BY Quantidade DESC;
```

### **Ver rede social:**
```cypher
MATCH (h1:Hospede)-[:AMIGO_DE]-(h2:Hospede)
RETURN h1.nome, h2.nome;
```

---

## ✅ Checklist de Validação

Após executar o script, verifique:

- [ ] 3 Hóspedes criados
- [ ] 3 Reservas criadas
- [ ] 3 Acomodações criadas
- [ ] 3 Serviços criados
- [ ] 3 Produtos criados
- [ ] 1 Agência criada
- [ ] 2 Cidades criadas
- [ ] Relacionamentos RESERVOU funcionando
- [ ] Relacionamentos CONSUMIU com valores
- [ ] Relacionamentos AMIGO_DE bidirecionais
- [ ] Índices criados

**Total esperado:** 13 nós, 21 relacionamentos

Para verificar:
```cypher
MATCH (n) RETURN count(n) AS TotalNos;
MATCH ()-[r]->() RETURN count(r) AS TotalRelacionamentos;
```

---

## 🎓 Para o Exercício EX02

Este ambiente Docker está pronto para:

✅ Demonstrar o modelo de grafos completo  
✅ Executar todas as 6 situações de aplicação do exercício  
✅ Gerar visualizações no Neo4j Browser  
✅ Testar queries de recomendação e padrões  
✅ Apresentar para os professores  

**Tudo funciona out-of-the-box!** 🚀

---

## 📧 Suporte

**Aluno:** Hercules Freitas  
**NUSP:** 5479786 / 3734509  
**Disciplina:** eEDB-016 - PECE USP
