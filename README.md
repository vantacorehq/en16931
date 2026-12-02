![en16931](banner.svg)

# en16931

Invoice totals in Java, using the EN 16931 equations. Totals are recomputed from the draft when XML is written and again when it is parsed. Mismatched line, tax, or payable amounts are rejected; the XML is not digitally signed, so descriptive edits can still parse if the arithmetic remains valid.

JDK 17. No dependencies. Nothing is sent to a tax authority.

This is a deliberately limited UBL-shaped arithmetic subset, not a complete EN 16931 validator or national CIUS implementation. It does not submit invoices, validate against the full UBL schema, or replace XRechnung, ZUGFeRD, or Peppol tooling. Verify national requirements separately.

## Rules that are checked

- BR-CO-10: the line extension is the sum of the line nets.
- BR-CO-13: the total without VAT is the line extension minus a document allowance. Document charges are rejected.
- BR-CO-15: the total with VAT is that net plus the VAT.
- BR-CO-16: the payable is the total with VAT minus the prepaid amount. Rounding is zero.
- VAT for a category is the category base times the rate, rounded half up. Three lines of €0.03 at 19% are taxed as €0.09, which is €0.02, not three times €0.01.

Categories are `S`, `Z`, and `E`. `Z` and `E` are treated as 0% for these calculations. This subset does not model all category-specific exemption reason requirements. Quantity is a decimal of at most four places. The unit code written is `C62`.

## Run

Linux / macOS / Git Bash:

```bash
make test
```

Windows PowerShell:

```powershell
.\\test.ps1
```

Both compile with JDK 17 and run the deterministic test harness. The current suite reports its check count at runtime.

## License

MIT.
