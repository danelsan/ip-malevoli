# BlockIPGenerator 

Generatore automatico di liste di IP malevoli

> **“Nel momento stesso in cui ti connetti, sei già esposto.”**  
> Per questo motivo la sicurezza non è mai un evento, ma un processo continuo.

BlockIPGenerator è una classe PHP progettata per scaricare, unificare e normalizzare diverse blacklist pubbliche di IP malevoli, creando un unico file finale pronto per firewall, WAF o sistemi di monitoraggio.

La classe:
- scarica automaticamente più liste da fonti affidabili
- estrae e pulisce i dati
- unisce tutte le liste in un unico file
- include anche gli IP già presenti da esecuzioni precedenti
- elimina i file temporanei
- genera una copia datata del file finale

---

## Funzionalità principali

- Download automatico di blacklist da più provider
- Parsing di file TXT, ZIP e JSON
- Rimozione duplicati
- Validazione IP
- Output finale:
  - `ip-malevoli.txt`
- Pulizia automatica dei file temporanei

---

## Utilizzo

### 1. Includi la classe

```php
require_once 'BlockIPGenerator.php';

$generator = new BlockIPGenerator(__DIR__ . '/malicious');
$generator->update();

echo "Blacklist aggiornata.\n";
```
--

## Fonte

Trovi l'articolo completo qui:

[Sicurezza – Rileva IP malevoli e proteggi il tuo sito web](https://www.newstechnology.eu/it/sicurezza/rileva-ip-malevoli-e-genera-sicurezza-proteggi-il-tuo-sito-web.html)
