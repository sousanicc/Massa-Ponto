# Massa & Ponto

Delivery de pizzaria.

## Stack
- **Spring Boot 4.1.2**
- **Thymeleaf** 
- **Java 17**
- **PostgreSQL**
- **JdbcTemplate**

## Telas e rotas

| Rota | Descrição |
|------|-----------|
| `GET /` | Home — lista de pizzas salgadas com botão Adicionar |
| `GET /produto/{id}` | Detalhe de um produto |
| `GET /sacola` | Itens da sacola de compras |
| `GET /sacola-editar/{id}` | Editar item da sacola |
| `GET /checkout` | Finalização de pedido |
| `GET /pedidos` | Histórico de pedidos |
| `GET /pedido/{id}` | Detalhe de um pedido |
| `GET /admin/produtos` | Listagem de produtos (admin) |
| `GET /admin/produtos/novo` | Formulário de novo produto |
| `POST /admin/produtos` | Salvar produto |
| `GET /admin/produtos/{id}/editar` | Formulário de edição |
| `POST /admin/produtos/{id}` | Atualizar produto |
| `POST /admin/produtos/{id}/excluir` | Excluir produto |

## Estrutura de packages (MVC)

```
com.massapontogrupo.massaponto
├── controller          # Camada de controle (MVC)
│   ├── ProdutoAdminController
│   ├── SacolaController
│   ├── CheckoutController
│   ├── PedidoController
│   └── GlobalExceptionHandler
├── model               # Entidades de domínio
│   ├── Produto
│   ├── Pedido
│   ├── ItemPedido
│   ├── Sacola
│   └── pagamento/      # Pagamento (abstrato), Pix, Cartao, Dinheiro
├── repository          # DAOs com JdbcTemplate
│   ├── ProdutoDAO
│   ├── PedidoDAO
│   └── ItemPedidoDAO
├── service             # Regras de negócio
│   ├── PedidoService
│   └── ImagemService
└── config              # WebConfig (ResourceHandler, MultipartResolver)
```

## Conceitos de OO aplicados

### Pagamento — abstração, herança, sobrescrita e polimorfismo
`Pagamento` é uma classe abstrata com subclasses `PagamentoPix`, `PagamentoCartao` e `PagamentoDinheiro`. Cada uma sobrescreve métodos de processamento, e o serviço trabalha com o tipo polimórfico `Pagamento` sem conhecer a subclasse concreta.

### Sacola — sobrecarga
A classe `Sacola` possui métodos `adicionar` sobrecarregados para aceitar diferentes combinações de parâmetros (produto, quantidade, observação). Define `QUANTIDADE_MAXIMA = 99`.

### CRUD de produtos
O admin permite criar, ler, atualizar e excluir produtos. A exclusão é física em cascata: pedidos e itens que referenciam o produto são removidos antes do próprio produto, respeitando as chaves estrangeiras.

## Imagens de produtos
As imagens são salvas em `uploads/produtos/` (arquivo físico) com nome UUID + extensão derivada do MIME. A URL pública é `/uploads/produtos/<arquivo>`, servida por um `ResourceHandler` no `WebConfig`.

## Observações
- Não há login nem autenticação.
- Preços são armazenados em centavos (inteiro) no banco.