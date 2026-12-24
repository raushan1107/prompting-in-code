# Ledgerly engineering standards, excerpt (fictional, v3.2)

## 2. Logging
2.1 Never log personal data: names, email addresses, phone numbers, postal addresses.
2.2 Log customer IDs and request IDs instead.

## 4. Dependencies
4.1 New runtime dependencies need approval from the owning team's tech lead
    before merge. Record the approval in the PR description.
4.2 Development-only dependencies (tests, linters) do not need approval.
4.3 Licences must be on the approved list (MIT, Apache-2.0, BSD-2/3-Clause).

## 6. AI-assisted code
6.1 AI-assisted changes are welcome. The author is accountable for every line.
6.2 Label the PR "ai-assisted".
6.3 Changes to billing/ or auth/ need two human reviewers, whoever wrote them.
6.4 Never paste secrets, customer data or production logs containing personal
    data into an AI tool that is not on the approved tools list.

## 7. Testing
7.1 New code in billing/ needs unit tests; aim for 80% line coverage of changed lines.
