# 🍳 Vařilka AI

Mobilní aplikace vyvíjená ve Flutteru, která pomocí umělé inteligence generuje recepty na základě ingrediencí, které má uživatel k dispozici.

Cílem projektu není pouze vytvořit aplikaci na generování receptů, ale především prakticky vyzkoušet návrh moderní AI aplikace využívající mobilního klienta, backendové služby a Large Language Models (LLM). Projekt vznikl jako osobní vývojová laboratoř pro experimentování s architekturou, bezpečností API a integrací AI služeb.

---

# 🚀 Hlavní funkce

- 🥕 Generování receptů z dostupných ingrediencí
- 🤖 Integrace OpenAI API
- 📱 Mobilní aplikace vytvořená ve Flutteru
- ☁️ Backend postavený na Supabase Edge Functions
- 🔒 Bezpečné uložení API klíče mimo mobilní aplikaci
- ⚡ REST API komunikace pomocí JSON payloadů
- 📦 Připravená architektura pro další rozšiřování

---

# 🏗 Architektura aplikace

```
+---------------------+
| Flutter Application |
+----------+----------+
           |
           | HTTPS / REST
           ▼
+----------------------+
| Supabase Edge Func.  |
+----------+-----------+
           |
           | OpenAI SDK
           ▼
+----------------------+
|     OpenAI API       |
+----------+-----------+
           |
           ▼
+----------------------+
| Generated Recipe     |
+----------------------+
```

Aplikace využívá architekturu, ve které mobilní klient nikdy nekomunikuje přímo s OpenAI API. Veškerá logika zpracování požadavků probíhá na backendové vrstvě pomocí Supabase Edge Functions.

Tím je zajištěno:

- bezpečné uložení API klíčů,
- možnost validace vstupních dat,
- jednotná komunikace s AI modelem,
- jednoduché rozšiřování backendu bez aktualizace mobilní aplikace.

---

# 🔄 Tok dat (Payload)

Po zadání ingrediencí vytvoří Flutter aplikace JSON payload obsahující seznam surovin. Tento payload je prostřednictvím REST API odeslán na Supabase Edge Function.

Backend následně:

1. Ověří příchozí data.
2. Vytvoří prompt pro OpenAI API.
3. Odešle požadavek AI modelu.
4. Zpracuje odpověď.
5. Vrátí klientovi strukturovaný JSON.

### Request

```json
{
  "ingredients": [
    "kuřecí maso",
    "rýže",
    "paprika",
    "cibule"
  ]
}
```

### Response

```json
{
  "title": "Kuřecí směs s rýží",
  "ingredients": [
    "400 g kuřecího masa",
    "200 g rýže",
    "1 paprika",
    "1 cibule"
  ],
  "steps": [
    "Nakrájej maso.",
    "Orestuj cibuli.",
    "Přidej maso a papriku.",
    "Podávej s uvařenou rýží."
  ]
}
```

Komunikace mezi klientem a backendem probíhá pomocí REST API a JSON payloadů. Díky tomu lze backend v budoucnu jednoduše rozšířit například o autentizaci uživatelů, ukládání historie receptů nebo další AI funkce.

---

# 🏛 Architektonické rozhodnutí

Jedním z hlavních cílů projektu bylo navrhnout aplikaci tak, aby byla bezpečná, snadno rozšiřitelná a oddělovala jednotlivé vrstvy systému.

Mobilní aplikace proto neobsahuje žádné citlivé údaje ani API klíče. Veškerá komunikace s OpenAI probíhá prostřednictvím backendové vrstvy.

Tento přístup přináší několik výhod:

- 🔒 API klíče nejsou součástí mobilní aplikace.
- ✅ Backend může validovat vstupní data.
- 🤖 Prompt je generován serverovou částí.
- 📦 Odpovědi AI jsou sjednoceny do vlastního datového modelu.
- 🚀 Backend lze rozšiřovat bez nutnosti vydávat novou verzi aplikace.

Projekt je navržen tak, aby bylo možné v budoucnu jednoduše přidat databázi, uživatelské účty, historii receptů nebo více AI modelů.

---

# 🛠 Použité technologie

## Frontend

- Flutter
- Dart

## Backend

- Supabase
- Edge Functions
- REST API

## AI

- OpenAI API
- GPT modely
- Prompt Engineering

## Datové formáty

- JSON
- HTTPS

---

# 📌 Plánované funkce

- ❤️ Oblíbené recepty
- 📖 Historie generovaných receptů
- 🛒 Automatické vytváření nákupního seznamu
- 🥫 Evidence surovin ve spíži
- 👤 Uživatelské účty
- 📅 Plánování jídelníčku
- 🥗 Nutriční analýza receptů
- 📷 Rozpoznávání ingrediencí z fotografie
- 🎙️ Hlasové zadávání ingrediencí

---

# 📚 Co mi projekt přinesl

Vývoj projektu mi umožnil prakticky si vyzkoušet návrh moderní AI aplikace využívající mobilního klienta, backendové služby a cloudové technologie.

Během vývoje jsem získal zkušenosti zejména s:

- návrhem architektury mobilních aplikací,
- Flutter a Dart,
- návrhem REST API komunikace,
- Supabase Edge Functions,
- OpenAI API,
- Prompt Engineeringem,
- návrhem JSON payloadů,
- bezpečným ukládáním API klíčů,
- návrhem datových modelů,
- zpracováním odpovědí AI modelů,
- návrhem uživatelského rozhraní.

---

# 🎯 Cíl projektu

Vařilka vznikla jako můj první větší AI projekt, jehož cílem bylo pochopit celý proces vývoje aplikace využívající Large Language Models – od návrhu architektury přes implementaci backendu až po vytvoření mobilního klienta.

Projekt slouží nejen jako praktická ukázka práce s AI technologiemi, ale také jako prostor pro experimentování s moderním vývojem aplikací a osvojování principů čisté architektury, bezpečnosti a škálovatelnosti.

---

# 📈 Aktuální stav

🟡 Projekt je ve fázi aktivního vývoje.

Průběžně přidávám nové funkce, zlepšuji architekturu aplikace a experimentuji s možnostmi využití AI při tvorbě personalizovaných receptů.

---

## 📄 Licence

Tento projekt vznikl jako osobní vzdělávací a vývojový projekt sloužící k experimentování s moderními AI technologiemi a mobilním vývojem.
