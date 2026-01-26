-- Objetivo:
-- Listar as 5 faturas mais recentes realizadas no país Germany.

-- Aprendizados:
-- Uso de WHERE para filtro por país
-- ORDER BY com DESC para ordenação temporal
-- LIMIT para restringir o número de resultados

SELECT
    i.InvoiceId   AS Fatura_ID,
    i.InvoiceDate AS Data_Fatura
FROM Invoice i
WHERE i.BillingCountry = 'Germany'
ORDER BY i.InvoiceDate DESC
LIMIT 5;


-- Exercício 2
-- Listar os 10 clientes mais recentes, exibindo nome completo e país

SELECT 
	c.CustomerId AS Clientes_ID,
	CONCAT(c.FirstName, ' ', c.LastName) AS Clientes,
	c.Country AS País
FROM Customer c
ORDER BY c.CustomerId DESC
LIMIT 10;
