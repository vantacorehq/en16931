![en16931](banner.svg)

# en16931

Small Java 17 library for exact invoice arithmetic and a deliberately narrow UBL 2.1 serialization/parsing subset. No runtime dependencies; nothing is sent to a tax authority.

**Scope warning:** this is not a legal-compliance engine, a UBL schema validator, an XRechnung/ZUGFeRD/Peppol implementation, or a digital-signature system. Its customization identifier is private (`urn:vantacorehq:invoice-totals:1`) and must not be presented as a cleared EN 16931 CIUS document.

Arithmetic inconsistencies, unsupported tax schemes, unsupported units, and malformed totals are rejected. Descriptive fields are not authenticated: editing a supplier name or invoice reference can still produce a parseable document.

## Rules and supported subset

- BR-CO-10: line extension is the sum of line net amounts.
- BR-CO-13: tax-exclusive total is line extension minus one document allowance. Document charges are rejected.
- BR-CO-15: tax-inclusive total is tax-exclusive total plus VAT.
- BR-CO-16: payable amount is tax-inclusive total minus prepaid amount.
- VAT is grouped by category and rate; each group is rounded half up once.
- Supported VAT categories: `S`, `Z`, `E`. `Z` and `E` require a zero rate.
- Quantities and base quantities support exact decimals of up to four places; unit code is `C62`.
- Supported currency codes: `EUR`, `USD`, `GBP`, `CHF`, `UAH`, `PLN`, `SEK`, `NOK`, `DKK`, `CZK`, `RON`, `JPY`, and `BGN` for historical data.
- Currency minor-unit precision is fixed by the library's currency table; unsupported codes are rejected.

## Run

```bash
make test
```

`make test` compiles with Java 17, all compiler warnings treated as errors, and runs the regression suite.

## License

MIT