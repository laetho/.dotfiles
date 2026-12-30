# Fieldset

Fieldset brukes til å gruppere og navngi felt som naturlig hører sammen, for eksempel datofelt eller adressefelt. Komponenten hjelper med å organisere informasjon, gjøre skjemaer mer oversiktlige og forbedre tilgjengeligheten for skjermlesere.

## Kode
- Legg klassen `fieldset` på `<fieldset>` rundt `<legend>` og skjemafelter
- Dette grupperer typisk `checkbox` eller `radio` inputs
Example: stories.Radios

## Obligatoriske felter
- Dersom alle skjemafelter er påkrevd, vises dette automatisk i `<legend>`
- Teksten `Må fylles ut` oversettes automatisk til `Required` dersom du setter `<html lang="en">`. Du kan også selv endre tekst med CSS custom property: `--mtds-text-required: "Må fylles ut";`
- **Merk:** Dersom du ønsker å skru denne [lovpålagte merkingen av obligatoriske felter](https://www.designsystemet.no/monstre/obligatoriske-og-valgfrie-felt), kan du legge `data-required="hidden"` på hvilket som helst element (f.eks. `<html data-required="hidden">` for å skru av for hele dokumentet)
Example: stories.Radios

## Innebygget skjemavalidering
- Nettleserens innebyggede valideringsmeldinger skjules pga. begrenset styling og universell utforming
- Du kan allikevel få [nettleserens innebygge skjemavalidering](https://developer.mozilla.org/en-US/docs/Learn_web_development/Extensions/Forms/Form_validation#using_built-in_form_validation) til å automatisk skjule og vise [validation-komponentet](?path=/docs/designsystem-validation--docs) ved å legge `data-validation="form"` på `fieldset`
- **Merk:** Legg du vil vise valideringsmelding ved hvert input-element, må `data-validation="form"` legges på hvert enkelt `field`
Example: stories.WithValidationForm

## Checkboxes
Example: stories.Checkboxes

## Disabled
- Legg attributten `disabled` rett på `fieldset`
Example: stories.Disabled

## Read only
- Legg attributten `readonly disabled` på hver `input`
Example: stories.ReadOnly

- Legg attributten `field` inni en `flex` med `data-gap="9"`
- Brukes kun ved få svaralternativer
Example: stories.Horizontal

## Feilmelding
- Legg klassen `validation` på et direkte barn for å knytte feilmelding til alle inputs
Example: stories.WithValidation

## Eksempel i templ
- **Element:** `fieldset`
- **Templ:** `Fieldset`
- **Bruk:** `@Fieldset(templ.Attributes{}) { ... }`

```templ
@Fieldset {
	...
}
```
