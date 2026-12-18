#!/usr/bin/env python3
"""Confere os limites de caracteres da copy de anúncios.

Uso: python3 limites.py COPY.json

COPY.json:
{
  "meta":   {"texto_principal": ["..."], "titulo": ["..."], "descricao": ["..."]},
  "google_rsa": {"titulo": ["..."], "descricao": ["..."], "caminho": ["...", "..."]},
  "google_rda": {"titulo_curto": ["..."], "titulo_longo": ["..."], "descricao": ["..."], "empresa": ["..."]}
}
Sai com código 1 se algo passar do limite rígido.
"""
import json
import sys

# (limite, rígido?) — rígido = a plataforma recusa; não rígido = aparece cortado
LIMITES = {
    "meta": {"texto_principal": (125, False), "titulo": (27, False), "descricao": (27, False)},
    "google_rsa": {"titulo": (30, True), "descricao": (90, True), "caminho": (15, True)},
    "google_rda": {"titulo_curto": (30, True), "titulo_longo": (90, True), "descricao": (90, True), "empresa": (25, True)},
}
QTDE = {("google_rsa", "titulo"): (3, 15), ("google_rsa", "descricao"): (2, 4), ("google_rsa", "caminho"): (0, 2),
        ("google_rda", "titulo_curto"): (1, 5), ("google_rda", "descricao"): (1, 5)}


def main(path: str) -> int:
    with open(path, encoding="utf-8") as f:
        copy = json.load(f)
    erros = avisos = 0
    for plat, campos in copy.items():
        regras = LIMITES.get(plat)
        if regras is None:
            print(f"? plataforma desconhecida: {plat}")
            continue
        for campo, textos in campos.items():
            if campo not in regras:
                print(f"? campo desconhecido: {plat}.{campo}")
                continue
            lim, rigido = regras[campo]
            faixa = QTDE.get((plat, campo))
            if faixa and not faixa[0] <= len(textos) <= faixa[1]:
                print(f"✗ {plat}.{campo}: {len(textos)} itens (esperado {faixa[0]}–{faixa[1]})")
                erros += 1
            vistos = set()
            for i, t in enumerate(textos, 1):
                n = len(t)
                if n > lim:
                    marca = "✗" if rigido else "⚠"
                    print(f"{marca} {plat}.{campo}[{i}] {n}/{lim}: {t}")
                    erros += rigido
                    avisos += not rigido
                if t.strip().lower() in vistos:
                    print(f"⚠ {plat}.{campo}[{i}] repetido: {t}")
                    avisos += 1
                vistos.add(t.strip().lower())
    print(f"\n{erros} erro(s), {avisos} aviso(s)")
    return 1 if erros else 0


if __name__ == "__main__":
    if len(sys.argv) != 2:
        print(__doc__)
        sys.exit(2)
    sys.exit(main(sys.argv[1]))
