import pandas as pd

vendas = pd.read_csv("vendas.csv", parse_dates=["data_venda"])
vendas["mes"] = vendas["data_venda"].dt.to_period("M")
resumo = vendas.groupby("mes").agg(receita=("valor", "sum"), pedidos=("id", "count"))
print(resumo)
