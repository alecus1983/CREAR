"""Empareja usuarios de Google Workspace (CSV) con la tabla personas por nombre y apellido
y genera un .sql que actualiza personas.i_correo con el correo institucional."""
import csv
import json
import re
import sys
import unicodedata
from difflib import SequenceMatcher

csv_path, personas_path, salida_path = sys.argv[1:4]

UMBRAL_TOKEN = 0.85      # similitud minima entre dos palabras para considerarlas iguales
UMBRAL_SEGURO = 0.90     # puntaje minimo para generar el UPDATE
MARGEN = 0.05            # diferencia minima con el segundo mejor candidato
VACIAS = {"de", "del", "la", "las", "los", "y"}
# correos genericos que se pueden reemplazar sin revisar
GENERICOS = {"imcreativo@imcreativo.edu.co"}


def reparar(s):
    """Repara textos guardados con doble (o triple) codificacion (ej. 'BOLAÃ‘OS' -> 'BOLAÑOS')."""
    s = s or ""
    for _ in range(4):
        if "Ã" not in s and "Â" not in s:
            break
        try:
            s = s.encode("cp1252").decode("utf-8")
        except (UnicodeEncodeError, UnicodeDecodeError):
            break
    return s


def tokens(s):
    s = reparar(s)
    # si no se pudo reparar, se eliminan los caracteres basura (ej. 'AVENDAÃƑÂƑÃ‚Â‘O' -> 'AVENDAO')
    # y la comparacion aproximada se encarga del resto
    if "Ã" in s or "Â" in s:
        s = re.sub(r"[^A-Za-z\sáéíóúÁÉÍÓÚñÑüÜ]", "", s)
    s = unicodedata.normalize("NFKD", s).encode("ascii", "ignore").decode().lower()
    return [t for t in re.findall(r"[a-z]+", s) if t not in VACIAS]


def sim(a, b):
    return 1.0 if a == b else SequenceMatcher(None, a, b).ratio()


def mejor(tok, lista):
    return max((sim(tok, t) for t in lista), default=0.0)


def puntaje(nom_csv, ape_csv, nom_p, ape_p):
    """Puntaje 0..1+ entre los tokens del CSV y los de la persona, o None si no es candidato."""
    if not nom_csv or not ape_csv or not nom_p or not ape_p:
        return None
    # el primer nombre y el primer apellido del CSV deben aparecer en la persona
    if mejor(nom_csv[0], nom_p) < UMBRAL_TOKEN or mejor(ape_csv[0], ape_p) < UMBRAL_TOKEN:
        return None
    s_nom = sum(mejor(t, nom_p) for t in nom_csv) / len(nom_csv)
    s_ape = sum(mejor(t, ape_p) for t in ape_csv) / len(ape_csv)
    base = (s_nom + s_ape) / 2
    # desempate: preferir la persona cuyas palabras estan cubiertas por el CSV
    todos_csv = nom_csv + ape_csv
    cobertura = sum(1 for t in nom_p + ape_p if mejor(t, todos_csv) >= UMBRAL_TOKEN) / len(nom_p + ape_p)
    return base + 0.05 * cobertura


personas = json.load(open(personas_path, encoding="utf-8"))
for p in personas:
    p["_nom"] = tokens(p["nombres"])
    p["_ape"] = tokens(p["apellidos"])
    p["_nombre"] = (reparar(p["nombres"]).strip() + " " + reparar(p["apellidos"]).strip()).strip()

# correo actual -> persona (para detectar correos ya asignados a otra persona)
por_correo = {}
for p in personas:
    c = (p["i_correo"] or "").strip().lower()
    if c:
        por_correo.setdefault(c, []).append(p)

usuarios = list(csv.DictReader(open(csv_path, encoding="utf-8")))

seguros = []        # (puntaje, usuario, persona)
dudosos = []        # (usuario, [(puntaje, persona)], motivo)
sin_candidato = []  # usuario
ya_asignados = []   # (usuario, persona)

for u in usuarios:
    correo = u["Email Address [Required]"].strip().lower()
    nom_csv = tokens(u["First Name [Required]"])
    ape_csv = tokens(u["Last Name [Required]"])
    u["_nombre"] = (u["First Name [Required]"].strip() + " " + u["Last Name [Required]"].strip()).strip()
    u["_correo"] = correo

    candidatos = []
    for p in personas:
        s = puntaje(nom_csv, ape_csv, p["_nom"], p["_ape"])
        # tambien se prueba con nombre y apellido invertidos (con una pequena penalizacion)
        s_inv = puntaje(ape_csv, nom_csv, p["_nom"], p["_ape"])
        s = max(x for x in (s, s_inv * 0.95 if s_inv else None, -1) if x is not None)
        if s > 0:
            candidatos.append((s, p))
    candidatos.sort(key=lambda x: -x[0])

    if not candidatos:
        sin_candidato.append(u)
        continue

    s1, p1 = candidatos[0]
    s2 = candidatos[1][0] if len(candidatos) > 1 else 0
    antes = (p1["i_correo"] or "").strip().lower()
    todos_p = p1["_nom"] + p1["_ape"]
    # todas las palabras del CSV deben estar en la persona (con nombre y apellido normales o invertidos)
    completo = (all(mejor(t, p1["_nom"]) >= UMBRAL_TOKEN for t in nom_csv) and all(mejor(t, p1["_ape"]) >= UMBRAL_TOKEN for t in ape_csv)) \
        or (all(mejor(t, p1["_nom"]) >= UMBRAL_TOKEN for t in ape_csv) and all(mejor(t, p1["_ape"]) >= UMBRAL_TOKEN for t in nom_csv))
    otro = [o for o in por_correo.get(correo, []) if o["id_personas"] != p1["id_personas"]]

    if antes == correo:
        ya_asignados.append((u, p1))
        continue
    if s1 < UMBRAL_SEGURO:
        motivo = "similitud baja"
    elif s1 - s2 < MARGEN:
        motivo = "varias personas con nombre parecido"
    elif not completo:
        motivo = "algun nombre o apellido del CSV no coincide"
    elif len(nom_csv) + len(ape_csv) <= 2 and len(todos_p) > 2:
        motivo = "el CSV solo tiene un nombre y un apellido"
    elif antes.endswith("@imcreativo.edu.co") and antes not in GENERICOS:
        motivo = "la persona ya tiene otro correo institucional"
    elif otro:
        motivo = "el correo ya lo tiene la persona id " + ", ".join(str(o["id_personas"]) for o in otro)
    else:
        seguros.append((s1, u, p1))
        continue
    dudosos.append((u, candidatos[:3], motivo))

# una persona solo puede recibir un correo: si varios usuarios caen en la misma persona,
# se conserva el de mayor puntaje y los demas pasan a dudosos
seguros.sort(key=lambda x: -x[0])
asignadas = {}
finales = []
for s, u, p in seguros:
    if p["id_personas"] in asignadas:
        dudosos.append((u, [(s, p)], "la persona ya recibio el correo " + asignadas[p["id_personas"]]))
        continue
    asignadas[p["id_personas"]] = u["_correo"]
    finales.append((s, u, p))


def q(s):
    return s.replace("\\", "\\\\").replace("'", "''")


lineas = []
lineas.append("-- Actualiza personas.i_correo con el correo institucional de Google Workspace (tmp/usuarios.csv)")
lineas.append("-- emparejando por nombre y apellido. Generado automaticamente: REVISAR ANTES DE EJECUTAR.")
lineas.append("--")
lineas.append(f"-- usuarios en el CSV           : {len(usuarios)}")
lineas.append(f"-- actualizaciones seguras      : {len(finales)}")
lineas.append(f"-- ya tenian ese correo         : {len(ya_asignados)}")
lineas.append(f"-- dudosos (comentados abajo)   : {len(dudosos)}")
lineas.append(f"-- sin ninguna persona parecida : {len(sin_candidato)}")
lineas.append("--")
lineas.append("-- Cada UPDATE indica: nombre en el CSV -> nombre en personas, similitud y correo anterior.")
lineas.append("")
lineas.append("START TRANSACTION;")
lineas.append("")
lineas.append("-- ===================== ACTUALIZACIONES SEGURAS =====================")
for s, u, p in sorted(finales, key=lambda x: x[2]["_nombre"].lower()):
    antes = (p["i_correo"] or "").strip()
    lineas.append(f"-- {u['_nombre']} -> {p['_nombre']} (similitud {s:.2f}) | antes: {antes or 'vacio'}")
    lineas.append(f"UPDATE imcreati_datam.personas SET i_correo = '{q(u['_correo'])}' WHERE id_personas = {int(p['id_personas'])};")
lineas.append("")
lineas.append("COMMIT;")
lineas.append("")
lineas.append("-- ===================== DUDOSOS: revisar y descomentar a mano =====================")
for u, cands, motivo in sorted(dudosos, key=lambda x: x[0]["_nombre"].lower()):
    lineas.append(f"-- [{motivo}] {u['_nombre']} <{u['_correo']}>")
    for s, p in cands:
        lineas.append(f"--   UPDATE imcreati_datam.personas SET i_correo = '{q(u['_correo'])}' WHERE id_personas = {int(p['id_personas'])};"
                      f"  -- {p['_nombre']} (similitud {s:.2f}) | antes: {(p['i_correo'] or '').strip() or 'vacio'}")
lineas.append("")
lineas.append("-- ===================== SIN NINGUNA PERSONA PARECIDA =====================")
for u in sorted(sin_candidato, key=lambda x: x["_nombre"].lower()):
    lineas.append(f"-- {u['_nombre']} <{u['_correo']}> ({u['Org Unit Path [Required]']})")

open(salida_path, "w", encoding="utf-8").write("\n".join(lineas) + "\n")
print(f"usuarios={len(usuarios)} seguros={len(finales)} ya={len(ya_asignados)} dudosos={len(dudosos)} sin={len(sin_candidato)}")
