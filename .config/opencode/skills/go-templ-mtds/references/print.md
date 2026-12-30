# Print

Print brukes for å lage PDF eller utskriftsvennlige rapporter og dokumenter med Mattilsynets designprofil.

## Kode
- All HTML du lager, kan sendes til Mattilsynets [HTML-til-PDF-tjeneste](https://github.com/Mattilsynet/html-to-pdf)
- Koden legges automatisk i `<body>`, så du trenger ikke lage head, meta osv selv.
- Tjenesten bruker headless Chrome, så bruk Chromes print-preview ved lokal testing
- Alle bilder må inlines som `base64`-urler så de blir en del av HTML-strengen
- All CSS og fonter må også inlines, dette hjelper designsystemet med slik:

```
// Import CSS as text if using Vite

// ...or import css with pure Node:

const cssPath = path.resolve(process.cwd(), 'node_modules/@mattilsynet/design/mtds/styles.css');
const css = fs.readFileSync(cssPath, 'utf8');


--mtdsc-print-office: 'ditt kontor'; /* Required */
--mtdsc-print-department: 'din avdeling'; /* Required */
--mtdsc-print-classification: none; /* Optional, remove to get "Unntatt offentlighet" */

--mtdsc-print-back-tagline: none; /* Optional, if using data-variant="back" */
--mtdsc-print-back-footer: none; /* Optional, if using data-variant="back" */
innhold her
```

## Brevmal
- For å legge inn mottaker, lag en `<address>` og `<dl>` inne i en `<div>`:

```
Eksempelstedet AS
```

Example: stories.Brevmal

## Rapportmal
Example: stories.Rapportmal

## Vedtak
- Det finnes mye, godt utarbeidet materiale for hvordan vedtak skal utformes, og det er viktig at vi følger dette så langt det lar seg gjøre. [Se rapportkvalitet →](https://mattilsynet.sharepoint.com/:f:/r/sites/TVRTilsyn/Delte%20dokumenter/Rapportkvalitet/Oppl%C3%A6ring%20Nytt%20oppsett%20i%20MATS?csf=1&web=1&e=94K1gM)
- Designsystemet har foreløpig ingen spesifikke komponenter for vedtak, men har heller kodet opp et eksempel foreløpig.

Example: stories.Rapportmal

## component_attributes
| attribute | type | values | required | description |
| --- | --- | --- | --- | --- |
| `aria-busy` | boolean | - | optional | - |
| `aria-current` | string | - | optional | - |
| `aria-describedby` | string | - | optional | - |
| `aria-label` | string | - | optional | - |
| `aria-labelledby` | string | - | optional | - |
| `aria-pressed` | boolean | - | optional | - |
| `data-variant` | enum | `back`, `front` | optional | - |
| `role` | string | - | optional | - |

### templ_attributes
```templ
templ.Attributes{
	"data-variant": "back",
	"aria-busy": "true",
	"aria-pressed": "true",
	"aria-current": "example",
	"aria-describedby": "example",
}
```


## Eksempel i templ
- **Element:** `section`
- **Templ:** `Print`
- **Bruk:** `@Print(templ.Attributes{}) { ... }`

```templ
@Print(templ.Attributes{
	"data-variant": "back",
	"aria-busy": "true",
	"aria-pressed": "true",
}) {
	...
}
```
