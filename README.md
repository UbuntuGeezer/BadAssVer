README - Accounting/AcctngVersion (Lenovo) project documentation.<br>
6/1/25.	wmk.
<h3>Modification History.</h3>
<pre><code>
6/1/25.	    wmk.	(automated) Modification History sorted.
1/19/24.	wmk.	revised for Lenovo project. 
1/15/24.	wmk.	minor revisions for *master branch. 
1/14/24.	wmk.	AcctngVersion document (adapted from TerrVer86777). 
12/18/23.	wmk.	project name change to TerrVer86777 from TerrVersion. 
11/25/23.	wmk.	Project Build section updated; hyperlink to 
11/25/23.	wmk.	original document (TerrVer86777). 
11/25/23.	 TerritoryVersionManagement.html in Significant Notes. 
11/20/23.	wmk.	CB_BUILD level documentation added. 
11/7/23.	wmk.	Version Naming section added. 
11/5/23.	wmk.	corrections for multiple Curr--Version files; branch name 
11/5/23.	 noted in header.
</code></pre>
<h3 id="IX">Documentation Sections.</h3>
<pre><code><a href="#1.0">link</a> 1.0 Project Description - overall project description.
<a href="#2.0">link</a> 2.0 Dependencies - project dependencies.
<a href="#3.0">link</a> 3.0 Version Naming - version naming conventions.
<a href="#4.0">link</a> 4.0 Project Build - step-by-step build instructions.
<a href="#5.0">link</a> 5.0 Significant Notes - important stuff not documented elsewhere.
</code></pre>
<h3 id="1.0">1.0 Project Description.</h3>
The AcctngVersion project repository manages Accounting system builds
across multiple computers. Each computer is given a unique machine ID that
corresponds to a configuration specific to that machine. A given computer may 
have several machine IDs, but only one at a time may be the "running" computer
designation.

No specific system is considered to be the "golden" system for Accounting. To
support updating and maintenance from any of the development systems the
Accounting system may be updated from any development system. AcctngVersion
supports version control of the various pieces of Accounting across all the
development systems.

Version control is accomplished by having each computer initialize its setup so
that whenever a Terminal session is started, the Terminal session has system
environment variables set identifying the machine and any operating system
characteristics, as well as the Accounting system version. These environment
variables are then available for any shells or other programs that execute under
the parent Terminal session.
<a href="#IX">Index</a>
//=============================================================================
<h3 id="2.0">2.0 Dependencies.</h3>
The AcctngVersion project depends upon the system-wide configuration file system
for storing system configuration information. On GNU-based systems this file
system is typically resident in a ~/.config folder. On Windows-based systems this
file system is related to the Windows registry of installed apps. Since all
current machines are running GNU-based systems, only those systems are addressed
in this version of the documentation.

The AcctngVersion project depends upon the folder ~/.config/Accounting for
storing the Accounting configuration information. The config.sh file in that
folder contains all of the accounting configuration environment variables. The
APPCONFIG\_PATH system environment variable within this config.sh file is
always set to point to the ~/.config/Accounting folder.

If the computer is running a non-persistent OS, it is left to the user to ensure
that the system startup initializes the ~/.config/Accounting/config.sh file and
sets up .bashrc so that any Terminal session has the path to the Accounting
configuration environment variables set at startup.

Whenever a user commences working on accounting, on entering the Terminal
session he needs to run the subsystem control shell. System-wide aliases have
been defined to facilitate this. The "chsubsys" alias changes the active
subsystem within which the user is commencing work. While several subsystems are
supported on any given development system, the subsystem which is relevant
for Accounting sessions is "Accounting".

Within each branch of the AcctngVersion repository, the following files are
needed:
<pre><code>
config.sh.< machine-id >.acct - generic Accounting configuration file updated
  with each cyle change.

config.sh.< machine-id >.acct.$ACCT_BUILD - Accounting configuration file
  created by administrator from config.sh.< machine-id >.acct file with latest
  configuration information; updated by SYSEDIT.

The following version control files contain strings updated by SetVersion.sh on
the *master branch:

CurrVersion - current Accounting version (ACCT_BUILD) 'mn
CurrACVersion - current BankActivity version (AC_BUILD) 'ac
CurrBAVersion - current BadAss library version (BA_BUILD) 'ba
CurrBKVersion - current Banking version (BK_BUILD) 'bk
CurrTWVersion - current Tax Withholdings version (TK_BUILD) 'tw
</code></pre>

The system SYSEDIT shell updates the running Accounting configuration with the
following command:
>SYSEDITv3.< machine-id >  config  acct<br>
See the documentation within the SYSEDITv3 shell for details on this process.
<a href="#IX">Index</a>
//=============================================================================
<h3 id="3.0">3.0 Version Naming.</h3>
Accounting uses one version name, ACCT_BUILD. The version is comprised of i.j.k
where 'i' is the version number, 'j' is the revision number, and 'k' is the
cycle number. Whenever ANY Accounting data or code is modified, the ACCT\_BUILD
cycle is advanced. Whenever ANY

There is no requirement that the various \_BUILD cycles be synchronized, since
this would be an overwhelming management issue. The \_BUILD cycles do, however,
provide a tracking mechanism for releases of publisher territories. Whenever a
new release of Accounting is built, it contains the file:
<pre><code>
    ACCT_BUILD.a.b.c - the Accounting build cycle
</code></pre>
This provides the tracking information to determine where an issue may have
been introduced into the Accounting system.

AcctngVersion has a \*git branch for each development system. The AcctngVersion
project within each branch has the version name of the current build version
present on that system's branch. The central GitHub repository for AcctngVersion
is constantly updated by each development system as changes are made for its
branch. In turn, the \*master branch is always updated by a development system
whenever it advances a build cycle. This way, all development branches know what
the newest build cycle is for each component. They can then consistently advance
the build cycles so there is no redundant use of any build cycle.

If a development system is "behind" any of the \*master branch build cycles, it
should be considered "out-of-date". To bring itself "up-to-date" will involve
either an ArchivingBackups reload of the out-of-date data, or a \*git "pull"
from the Accounting, Banking, or BadAss code repository as appropriate.
**ACCT\_BUILD.**<br>
The ACCT\_BUILD level tracks the cycles of changes within the
Accounting system. Whenever either of the Projects-Geany, Procs-Dev folders have
one or more files changed, the ACCT\_BUILD level should be advanced. Since the
ACCT\_BUILD level is set within the Accounting/AcctngVersion project, the
Accounitng project is considered advanced with the ACCT\_BUILD level.

The revision number of the ACCT\_BUILD level tracks the releases of the publisher
territories to the congregation for distribution. Whenever a new "release" of
the publisher territories is put out for distribution, the revision number of
the ACCT\_BUILD level is the base for that release. The ACCT\_BUILD cycle is then
reset to 0 and starts a new series of cycles as discussed previously.

The version number of the ACCT\_BUILD level is used to track MAJOR changes in the
publisher territory data. The version number should only be changed in the event
of moving the critical files to a different folder system, or when there is
a change in the file structure of the Accounting system.

The shell files IncCyc.sh, IncRev.sh, and IncVer.sh increment the cycle,
revision, and cycle elements of the ACCT_BUILD version.
<a href="#IX">Index</a>
//=============================================================================
<h3 id="4.0">4.0 Project Build.</h3>
There is no "build" procedure for the AcctngVersion project. Instead, shell
files perform all the AcctngVersion functions. A "version" consists of three
elements: version, revision, and cycle. The version numbering begins at 1; the
revision and cycle numbers begin at 0. The version number for the Accounting
system is set in the environment variable ACCT_BUILD.

The version number is the major version. This number advances whenever there is
a major, usually system-wide, change made to the application/modules that the
version control identifies. An example would be when the parent folders for the
project are anchored in a different folder on the host system.

The revision number is the revision level on the major version. This number
advances whenever there is a major revision to the application/modules
identified by the version control. An example would be when the schema for a
system-wide database is changed.

The cycle number is the cycle number on the revision level. This number advances
whenever there is any update or change in the application/modules identified by
the version control. An example would be when new data is downloaded into the
application.

The AcctngVersion current build number is maintained in the file
"CurrVersion". The AcctngVersion repository
has a \*master branch that contains the CurrVersion file, and the shell
files for Accounting version management. Each machine utilizing the
AcctngVersion project has its own branch of the repository. In addition, each
branch of the AccngVersion repository has its own CurrVersion file. The
version within the *master CurrVersion file should exactly match the
*ACCT_BUILD environment variable value set in that machine's loaded accounting
configuration file.

If the CurrVersion file within a branch does not match the running *master
CurrVersion file, that branch is either "ahead of" or "behind" the running
version. While this may be acceptable on a development computer, the mismatch
will possibly result in inaccuracies or errors in the accounting system.

Folowing are the shell files in the *master branch for AcctngVersion:
<pre><code>
IncCyc.sh - increment cycle number in current < type > version.
IncRev.sh - increment revision number in current < type > version.
IncVer.sh - increment version number in current < type > version.
SetVersion.sh - "check in" the Current--Version files and set in target branch.
CheckSysVersion.sh - check the CurrentVersion in the active branch against
 the version in the MachVersion/CurrentVersion.
</code></pre>
The CurrVersion file is initialized for the Accounting project as "1.0.0".
From that time forward, each value is changed by the IncCyc, IncRev, and IncVer
shells. It should be noted that there is no tracking to force any given version
number to be recorded in any of the child branches. Hence, version numbers may
be skipped in assignment to branches.

The Accounting build management should be done in the following sequence:
<pre><code>
	Advance the specific version (ru, sc, cb, pt) using one, or more, of the
     IncCyc, IncRev, or IncVer shells

    from the *master branch, execute the SetVersion shell on the *master branch
     first
      ./SetVersion master 
     this will update the *master branch with the latest version advancements

    from the *master branch, execute the SetVersion shell on the
     machine-specific branch

    'push' the machine-specific branch to GitHub/AcctngVersion
      git push origin < machine-branch >

    'push' the *master branch to GitHub/AcctngVersion
      git push origin master
</code></pre>
Upon completion of the above steps, the active branch will be the last branch
on which SetVersion operated.

**Updating Within the \*master Branch.**<br>
At times it may be necessary to udpate shells or other files within the \*master
branch (e.g. SetVersion.sh, README.md). This type of update should be considered
as a code base modification. Hence, whenever an operation of this type is
performed, the CurrVersion should be updated with the IncCyc, IncRev, or
IncVer shell. This sequence of events will leave whatever file(s) have been
edited and the CurrVersion file as "changed" in the working space.

Since this is considered a code base modification, it is imperative to update
the \*master with the latest version information. To provide a way to track this
type of update, SetVersion is run on the \*master branch, but no other branches,
since this was strictly a \*master branch update.<br>
>./SetVersion.sh master<br>

Two additional steps should then be performed: 1) 'push the \*master branch
upstream to GitHub, 2) run SetVersion to update the version information in the
appropriate < machine-branch >.
<pre><code>
    git push origin master
    .SetVersion.sh  < machine-branch > -f
</code></pre>
This will ensure that the < machine-branch > has been properly updated with the
latest CurrVersion. It also leaves \*master up-to-date in the upstream
AcctngVersion repository.
<a href="#IX">Index</a>
<br>
//=============================================================================
<h3 id="5.0">5.0 Significant Notes.</h3>
When a Release is built for distribution of any of the Accounting system
libraries or files, it is "branded" with the the release date and the
CurrVersion value as filename "ACCT\_BUILD.ver.rev.cyc" so that it is
immediately evident which build level constructed the release accounting files.
This will facilitate tracking any features and/or errors to build levels.
<a href="#IX">Index</a>
