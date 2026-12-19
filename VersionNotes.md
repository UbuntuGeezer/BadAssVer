VersionNotes.md - AcctngVersion version notes<br>
3/11/26. wmk.
<h3>Modification History.</h3>
<pre><code>
3/11/26.	wmk.	*curr1, *curr2 configuration variables; Version 2.2.1.
1/6/25.	    wmk.	BA_BUILD.2.1.2 notes; ==== section delimiters added.
6/23/24.    wmk.    Version.2.0.21 notes.
3/24/24.    wmk.    Version.2.0.20 notes.
1/4/24.     wmk.    original (no notes).
</code></pre>
<h3 id="IX">Document Sections.</h3>
<pre><code>
<a href="#1.0">link</a> 1.0 VersionNotes Description.
<a href="#2.0.20">link</a> 2.0.20 Version 2.0.20.
<a href="#2.0.21">link</a> 2.0.21 Version 2.0.21.
<a href="#2.2.1">link</a> 2.0.21 Version 2.2.1.
<a href="#BA">link</a> BadAss Library Builds.
</code></pre>
<!--============================================================================-->
<h3 id="1.0">1.0 VersionNotes Description.</h3>
VersionNotes provides brief documentation of Accounting system changes to
facilitate tracking of accounting data. Whenever ANY of the accounting files are
modified in ANY accounting year(s) a description and version will be entered
into the VersionNotes.md/html.
<br><a href="#IX">Index</a>
<h3 id="2.0.20">2.0.20 Version 2.0.20.</h3>
VersionNotes.md, .html started.
2022 completed Form 1040 WMK-ECK for filing with IRS.
2021 test1.ods TSA renewal and CapMetro hyperlinks added.
2024 Personal/TSA-renewal-wmk, eck.pdfs application confirmations.
<br><a href="#IX">Index</a>
<!--============================================================================-->
<h3 id="2.0.21">2.0.21 Version 2.0.21.</h3>
Accounting *git .gitignore modified to ignore *.csv, *.ods files for safe
transmittal to GitHub project with no potential data compromising.<br>
2024 folder structures to support /src for BankActivity, Personal2024,
TaxWithholding Module1, Module1 macro maintenance via EditBas project.<br>
TaxWithholding .bas files modified with 2024 tax calculation values.
<br><a href="#IX">Index</a>
<!--============================================================================-->
<h3 id="2.2.1">2.2.1 Version 2.2.1.</h3>
Version 2.2.1 adds new environment variables *curr1, *curr2 for quick access to
the current year's WMK-Personal and BankAcivity calc workbooks. Initial values
are "WMK-Personal-Accounting-2026.ods" and "BankActivity-2026.ods"
<br><a href="#IX">Index</a>
<!--============================================================================-->
<h3 id="BA">BadAss Library Builds.</h3>
The BadAss library is the root level library for all Accounting system
workbooks. It contains system-wide macro definitions for working with accounts.
The current version string is stored in the CurrBAVersion file in the *master
branch. Whenever any macro is modified in the BadAss library, the appropriate
changes should be made through IncVer, IncRev, or IncCyc shells, specifying
'ba' as the version type to increment.
<br><a href="#IX">Index</a>

