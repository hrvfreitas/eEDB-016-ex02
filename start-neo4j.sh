#!/bin/bash
# Script de inicialização rápida do Neo4j para o EX02
# Hercules Freitas - PECE USP

set -e

echo "=========================================="
echo "🚀 Neo4j ReservatiON - Inicialização"
echo "=========================================="
echo ""

# Verificar se Docker está instalado
if ! command -v docker &> /dev/null; then
    echo "❌ Docker não está instalado!"
    echo "   Instale: https://docs.docker.com/get-docker/"
    exit 1
fi

# Verificar se Docker Compose está instalado
if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose não está instalado!"
    echo "   Instale: https://docs.docker.com/compose/install/"
    exit 1
fi

echo "✅ Docker e Docker Compose encontrados"
echo ""

# Verificar se já existe container rodando
if docker ps -a | grep -q neo4j_reservaton; then
    echo "⚠️  Container Neo4j já existe!"
    echo ""
    read -p "Deseja remover e recriar? (s/n): " resposta
    if [ "$resposta" = "s" ] || [ "$resposta" = "S" ]; then
        echo "🗑️  Removendo container antigo..."
        docker-compose down -v
        echo "✅ Container removido"
        echo ""
    else
        echo "ℹ️  Usando container existente"
        echo ""
    fi
fi

# Subir o Neo4j
echo "🔧 Iniciando Neo4j..."
docker-compose up -d

echo ""
echo "⏳ Aguardando Neo4j inicializar (pode levar até 30s)..."
echo ""

# Aguardar healthcheck
count=0
max_attempts=30
while [ $count -lt $max_attempts ]; do
    if docker-compose ps | grep -q "healthy"; then
        echo "✅ Neo4j está pronto!"
        break
    fi
    
    if [ $((count % 5)) -eq 0 ]; then
        echo "   Tentativa $((count+1))/$max_attempts..."
    fi
    
    sleep 1
    count=$((count+1))
done

if [ $count -eq $max_attempts ]; then
    echo "⚠️  Timeout aguardando Neo4j. Verifique os logs:"
    echo "   docker-compose logs neo4j"
    exit 1
fi

echo ""
echo "=========================================="
echo "✅ Neo4j está PRONTO!"
echo "=========================================="
echo ""
echo "📊 Acesse o Neo4j Browser:"
echo "   URL: http://localhost:7474"
echo ""
echo "🔐 Credenciais:"
echo "   Usuário: neo4j"
echo "   Senha:   reservaton123"
echo ""
echo "📝 Próximos passos:"
echo "   1. Abra http://localhost:7474 no navegador"
echo "   2. Faça login com as credenciais acima"
echo "   3. Copie e cole o conteúdo de:"
echo "      init-scripts/01-create-graph.cypher"
echo "   4. Execute no Neo4j Browser"
echo ""
echo "📚 Comandos úteis:"
echo "   Ver logs:    docker-compose logs -f neo4j"
echo "   Parar:       docker-compose down"
echo "   Reiniciar:   docker-compose restart"
echo "   Limpar tudo: docker-compose down -v"
echo ""
echo "=========================================="
