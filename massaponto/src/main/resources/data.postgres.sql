-- Dados iniciais do cardápio (protegidos contra duplicação com ON CONFLICT DO NOTHING)
-- 8 pizzas salgadas, 2 pizzas doces, 2 refrigerantes (350 ml)
-- Preços em centavos
-- Executa a cada restart após o schema.sql

-- Limpar dados existentes (ordem inversa das FKs)
DELETE FROM item_pedido;
DELETE FROM pedido;
DELETE FROM produto;

-- Inserir produtos padrão
INSERT INTO produto (categoria, nome, descricao, imagem_url, preco_centavos) VALUES
('PIZZA_SALGADA', 'Margherita', 'Molho de tomate, mussarela de búfala, manjericão fresco e azeite', '/img/produtos/margherita.webp', 4500),
('PIZZA_SALGADA', 'Calabresa', 'Molho de tomate, mussarela, calabresa fatiada, cebola roxa e orégano', '/img/produtos/calabresa.webp', 4800),
('PIZZA_SALGADA', 'Pepperoni', 'Molho de tomate, mussarela, pepperoni artesanal e orégano', '/img/produtos/pepperoni.webp', 5200),
('PIZZA_SALGADA', 'Quatro Queijos', 'Molho de tomate, mussarela, provolone, gorgonzola e parmesão', '/img/produtos/quatroqueijos.jpg', 5500),
('PIZZA_SALGADA', 'Frango com Catupiry', 'Molho de tomate, mussarela, frango desfiado, catupiry, milho e azeitona', '/img/produtos/frangocomcatupiry.jpg', 5000),
('PIZZA_SALGADA', 'Portuguesa', 'Molho de tomate, mussarela, presunto, ovos, cebola, azeitona, ervilha e tomate', '/img/produtos/portuguesa.webp', 5300),
('PIZZA_SALGADA', 'Vegetariana', 'Molho de tomate, mussarela, abobrinha, berinjela, pimentão, tomate seco e rúcula', '/img/produtos/vegetariana.jpg', 4900),
('PIZZA_SALGADA', 'Bacon com Cheddar', 'Molho de tomate, mussarela, bacon crocante, cheddar cremoso e cebola caramelizada', '/img/produtos/baconcomcheddar.jpg', 5400),
('PIZZA_DOCE', 'Romeu e Julieta', 'Mussarela, goiabada cascão derretida e canela', '/img/produtos/romeuejulieta.jpg', 4200),
('PIZZA_DOCE', 'Nutella com Morango', 'Creme de avelã artesanal, morangos frescos e açúcar de confeiteiro', '/img/produtos/nuttelacommorango.webp', 4800),
('BEBIDA', 'Coca-Cola 350ml', 'Refrigerante lata 350 ml', '/img/produtos/cocacola.webp', 600),
('BEBIDA', 'Guaraná Antarctica 350ml', 'Refrigerante lata 350 ml', '/img/produtos/guarana.webp', 550)
ON CONFLICT (nome) DO NOTHING;