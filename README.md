<a name="readme-top"></a>

# 
Program - Propositional and Predicate Logic Using Prolog
Due: Tue May 7, 2024 11:59pmDue: Tue May 7, 2024 11:59pm
Ungraded, 50 Possible Points50 Points Possible
Attempt
Submitted on May 6, 2024 4:03pmSubmitted on May 6, 2024 4:03pm
NEXT UP: Review Feedback
Attempt 1 Score:N/A
Unlimited Attempts Allowed

Why we are doing this:

Logic is the foundation of all the programming and computation we do with our computers.  While we could use a high level language to perform logical actions, an alternative is to use a Logic programming language.  There are several different programming paradigms (ways of implementing program solutions).   You have mostly been using Object Oriented languages (Java, C++, or Python) for programming, but two mind twisting paradigms are Logic languages and Functional languages, while the _other_ main paradigm is Procedural languages.  Looking at these in reverse order, assembly, Fortran, C, and many older languages follow the procedural model.  Functional Languages like Elixir, Kotlin, Rust, Lisp, Haskell, and Clojure are often used to support web backend problems.  Finally, Logic languages, which found their foundation in early artificial intelligence programming.  Many problems can be solved using logic, if the underlying facts and relationships can be defined.  One of the first AI programs was a diagnostic tool for hematological diseases (blood diseases) due to the lack of access  to hematologists outside of major metropolitan areas. One of the most common logic languages (though not the only one) is Prolog.

Because we are looking at propositional logic and Boolean algebra, Prolog is a great tool for directly representing these problems.  Prolog programs are composed of two parts that form a database.  When "running" a Prolog program, we use an "Inference Engine" to read the database.  This engine uses the process of "resolution" to answer true/false questions.  The parts of a program consist of:

A set of facts, which represent things that are true (or defined to be true).  A fact can describe a property of a single item (for example, a Ann is a female) or the relationship between multiple items (for example, Ann is a parent of Ted).  

A collection of rules, which show how facts and other rules can be combined to represent other "true" things.  These can get pretty complicated, but a simple one could be Someone is an ancestor of Someone else is Someone is a parent of Someone else.

These could be represented by the following Prolog statements (NOTE: all statements end with a period):

% anything that starts with a capital letter is a VARIABLE

parent_of(ann, ted).  % note the names _must_be_ lower case, and comments begin with '%'

% now the rules which can also be recursive

ancestor_of(Anc, Des) :- parent_of(Anc, Des). % rules use variables, Variables start with uppercase
ancestor_of(Anc, Des) :- parent_of(Anc, Somebody), ancestor_of(Somebody, Des). % Recursive rules work too

Our goal is to understand how propositions can be put together to become predicates in logic (facts and rules are... propositions and predicates).

Objective:

To write a short Prolog program demonstrating an understanding of how programming languages can implement propositions and predicates.
NOTE:

The rest of this assignment, discusses downloading, installing, and running SWI Prolog to your system.  This is not so straight forward on Mac or Linux, though most Linux distributions have a package for installing SWI Prolog.  I searched for a solution and found a site that allows you to edit and run SWI Prolog programs, if you do not want to install it, or if you have a Mac.  Once your program is complete, you can copy the program into a text editor and save it on your local machine before uploading it for turn-in.
The site is:  https://swish.swi-prolog.org/
Links to an external site.
You can create and test your programs there.  The program itself will be exactly the same, but you will run it a little differently.  There is a text box for entering queries.  Once you type in the query, press the blue "RUN" button in the lower right corner.  The answers will appear in a box above the query box, with a line at the bottom if there are multiple answers.  Press the "NEXT" button in that output box to get the next answer, or press "STOP" to stop.

Files/Resources Required:

We will be using SWI-Prolog as our Prolog inference engine for this program.  There is a built in editor for the Windows version of SWI-Prolog, you may need or want to use another editor.  Any text editor will work.  There are tutorials online for how to set up Visual Studio to work with SWI-Prolog.  The site for downloading Prolog is: https://www.swi-prolog.org/Download.html

Links to an external site.

Instructions for Mac.

Download Instructions for Mac.
Turn-In:

  Your Prolog source code file (attach in Canvas)
Things to read or do first:

Do homework 01 and homework 02 for the math part, read Prolog Basics   and A few notes on Prolog  and Program Comment Requirements.   Comments in Prolog should not be on the same line as Prolog code.

The program: 
This program is used to determine if there are airline flights scheduled between a list of cities.  Your program is required to do the following:

    Determine if there is a path from the first city to the second, each identified by a  three letter code.
    Count the number of stops (layovers) for the route (there may not be a direct flight).

FACTS:

The flights are listed in the following table (each flight should be a single fact.. don't forget lowercase):
List of Origin and Destination cities for direct flights Origin City 	Destination City
DGZ 	QYY
DGZ 	AZI
QYY 	CSI
AZI 	TVA
CSI 	PPG
TVA 	BRW
BRW 	CSI

Use this information to form the facts of your program Remember, your facts are of the form:

myrelationship(city1, city2).

In this case the fact name might be something like: flight, from_to, direct_flight, or some other name that represents the relationship represented.
RULES:

Your program will need a  recursive rule similar to the rule for ancestor in the "Prolog Basics" link above.  Here is a hint for counting the number of stops:  If there is a direct flight, the number of stops is zero (basis case) you can also look at or complete homework 2 to discover how to count the stops.  If you have a route already, adding a new flight in the recursive part adds one to the number of stops.
Queries:

To test your program you should run the following queries:

    Find all the routes from DGZ to PPG (there should be two, one will have two stops, the other will have four stops) 
    Find a route from TVA to CSI (there should be one stop)
    Find all the routes to BRW (there are 3).
    Find all the routes to PPG (there are 7 of them of with 0, 1, 2, 3, and 4 stops)

Sample output from these queries (note the variables used in the queries for values we want to compute):

?- route(dgz, ppg, Stops).
Stops = 2 ;
Stops = 4 ;
false.

?- route(tva,csi,Stops).
Stops = 1 ;
false.

?- route(Orig, brw, Stops).
Orig = tva,
Stops = 0 ;
Orig = dgz,
Stops = 2 ;
Orig = azi,
Stops = 1 ;
false.

?- route(Orig,ppg, Stops).
Orig = csi,
Stops = 0 ;
Orig = dgz,
Stops = 2 ;
Orig = dgz,
Stops = 4 ;
Orig = qyy,
Stops = 1 ;
Orig = azi,
Stops = 3 ;
Orig = tva,
Stops = 2 ;
Orig = brw,
Stops = 1 ;
false.

?- 

EXTRA Credit:  You may receive 5 points extra credit for printing out the cities stopped in when there is no direct flight.

Once you are satisfied with your program, you may upload the .pl file to Canvas.

 
Prolog flights		
Prolog flights
Criteria	Ratings	Pts
Program is appropriately commented
view longer description
	
10 pts
All required information is contained as comments within the program
8 pts
Minimal program header, with name and course, no description or other information
5 pts
Program header is complete but no inline comments, not even "Facts" and "Rules"
3 pts
Few cursory inline comments only.
0 pts
No comments at all
	
/ 10 pts
Program loads into the inference engine without syntax errors.
	
15 pts
Full Marks
11.25 pts
Few minor syntax errors prevent queries
7.5 pts
Several syntax errors need fixing before program functions.
3.75 pts
Concepts are present, but syntax is inconsistent and logic implementation is poor.
0 pts
Little more than a few facts implemented.
	
/ 15 pts
Program logic is clear and concise.
	
5 pts
Full Marks
2.5 pts
Lots of extraneous code an logic is poor
0 pts
No Marks
	
/ 5 pts
Facts implemented correctly
	
5 pts
Full Marks
0 pts
No Marks
	
/ 5 pts
Rule implemented correctly
	
10 pts
Full Marks
7 pts
Basis or recursive step correct.
5 pts
Clauses (predicates) in incorrect order for recursive rule
3 pts
Valiant attempt
0 pts
No Marks
	
/ 10 pts
Count of intermediate cities is correct
	
5 pts
Full Marks
3 pts
Close but minor error returns incorrect answer
0 pts
No Marks
	
/ 5 pts
Extra credit - City codes printed
	
0 pts
Full formatted list of codes
0 pts
No Marks
	
/ 0 pts
Total Points: 0




Program output:

?- route(dgz,ppg,Stops).
Cities: [csi,ppg]
Cities: [qyy,csi,ppg]
Cities: [dgz,qyy,csi,ppg]

Stops = 2 ;
Cities: [csi,ppg]
Cities: [brw,csi,ppg]
Cities: [tva,brw,csi,ppg]
Cities: [azi,tva,brw,csi,ppg]
Cities: [dgz,azi,tva,brw,csi,ppg]

Stops = 4 ;
false.

?-

== We're Using GitHub Under Protest ==

This project is currently hosted on GitHub.  This is not ideal; GitHub is a
proprietary, trade-secret system that is not Free and Open Souce Software
(FOSS).  We are deeply concerned about using a proprietary system like GitHub
to develop our FOSS project. I have a [website](https://bellKevin.me) where the
project contributors are actively discussing how we can move away from GitHub
in the long term.  We urge you to read about the [Give up GitHub](https://GiveUpGitHub.org) campaign 
from [the Software Freedom Conservancy](https://sfconservancy.org) to understand some of the reasons why GitHub is not 
a good place to host FOSS projects.

If you are a contributor who personally has already quit using GitHub, please
email me at **bellKevin@pm.me** for how to send us contributions without
using GitHub directly.

Any use of this project's code by GitHub Copilot, past or present, is done
without our permission.  We do not consent to GitHub's use of this project's
code in Copilot.

![Logo of the GiveUpGitHub campaign](https://sfconservancy.org/img/GiveUpGitHub.png)

<p align="right">(<a href="#readme-top">back to top</a>)</p>
