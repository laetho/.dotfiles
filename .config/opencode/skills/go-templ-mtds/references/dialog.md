# Dialog

Dialog lar deg lage et vindu som kan vises foran innholdet på en side. Den kan enten være modal, som betyr at brukeren må gjøre noe før de kan komme videre, eller ikke-modalt, som bare er et vanlig vindu som kan lukkes når man vil.

## Kode
- Legg klassen `dialog` på `<dialog>`
- Åpnes enten med `open` attribute, button med `command="show-modal | show" commandfor="DIALOG-ID"` eller `.showModal() | .show()` metodene
- **Merk:** Dialog sentreres med `transform`, så skal du plassere den et annet sted, sett `transform: none`
Example: stories.Default

## Lukke knapp
- Legg `command="close" commandfor="DIALOG-ID"` på en button inni for lukke-knapp
- Første tomme knapp i `<dialog>` vil automatisk styles som lukke-knapp
- Legg evt. til flere knapper for lukking
Example: stories.WithClose

## Klikk utenfor dialog for å lukke
- Legg `closedby="any"` på `<dialog>`
Example: stories.WithBackdropClose

## Ikke-modal
- Legg `data-modal="false"` på `<dialog>`
Example: stories.WithoutBackdrop

## Med sticky footer
- Legg et `<footer>` element inn som siste barn for å få sticky footer
- **Merk:** Legg `form="ID-OF-FORM-HERE"` på knappen i footer som skal sende inn skjema
Example: stories.VariantDrawerWithoutBackdrop

## Eksempel i templ
- **Element:** `dialog`
- **Templ:** `Dialog`
- **Bruk:** `@Dialog(templ.Attributes{}) { ... }`

```templ
@Dialog {
	...
}
```
