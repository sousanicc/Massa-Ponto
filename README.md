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
| `GET /` | Cardápio por categoria (pizzas salgadas, doces e bebidas) |
| `GET /produto/{id}` | Detalhe do produto, com observações |
| `GET /sacola` | Sacola de compras (guardada na sessão) |
| `POST /sacola/adicionar` | Adiciona um item à sacola |
| `GET /sacola/editar/{indice}` | Formulário para editar observação e quantidade de um item |
| `POST /sacola/atualizar` | Salva a edição do item |
| `POST /sacola/remover` | Remove um item da sacola |
| `GET /checkout` | Dados do cliente e forma de pagamento |
| `POST /checkout` | Finaliza o pedido |
| `GET /pedido/{id}` | Confirmação do pedido |
| `GET /pedidos` | Histórico de pedidos |
| `GET /admin/produtos` | Lista de produtos (administração) |
| `GET /admin/produtos/novo` | Formulário de novo produto |
| `POST /admin/produtos` | Cadastra o produto |
| `GET /admin/produtos/{id}/editar` | Formulário de edição |
| `POST /admin/produtos/{id}` | Atualiza o produto |
| `GET /admin/produtos/{id}/excluir` | Confirmação de exclusão |
| `POST /admin/produtos/{id}/excluir` | Exclui o produto |
| `GET /uploads/produtos/**` | Imagens enviadas |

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