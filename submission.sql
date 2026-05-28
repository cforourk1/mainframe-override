-- initialize DB


psql -f init.sql


-- get author who mentions empty stack, this version brings back too many authors.

SELECT author FROM forum_posts WHERE content ILIKE '%EmptyStack%';


-- get the author from 2028 who made this post - returns two authors
SELECT author FROM forum_posts WHERE content ILIKE '%EmptyStack%' AND EXTRACT(MONTH FROM date) = 4 AND EXTRACT(YEAR FROM date) = 2048;

-- narrow down correct author by adding and dad - user mentions dad in post

mainframe_override=# SELECT author FROM forum_posts WHERE content ILIKE '%EmptyStack%'AND content ILIKE '%dad%'  AND EXTRACT(MONTH FROM date)
 = 4 AND EXTRACT(YEAR FROM date) = 2048;

-- get the lastname of the user who made that post so I can find other matching users
mainframe_override=# select last_name from forum_accounts where username = 'smart-money-44';

-- get all users of same last name
mainframe_override=# select * from forum_accounts where last_name = 'Steele';

-- get user of same last name in emptystack accounts

mainframe_override=# select * from emptystack_accounts where last_name = 'Steele';

-- get person who has both accounts.... but this returned too many also trying join.

SELECT emptystack_accounts.username, emptystack_accounts.password FROM emptystack_accounts JOIN forum_accounts ON forum_
accounts.last_name = emptystack_accounts.last_name;

-- I forgot that I already had the right person - smart-money-44
SELECT emptystack_accounts.username, emptystack_accounts.password FROM emptystack_accounts JOIN forum_accounts ON forum_accounts.last_name = emptystack_accounts.last_name WHERE forum_accounts.username = 'smart-money-44' OR forum_accounts.username = 'steep-mechanic-65';


-- find which post mentions dad again.


SELECT author, content FROM forum_posts WHERE author = 'smart-money-44' OR author = 'steep-mechanic-65';
 --smart-money-44 is the culprit

 -- find smart money dad?

 select * from forum_accounts where last_name = 'Steele';

 -- andrew steele

 mainframe_override=# \q
cforourk@squirrelgirl mainframe-override % node mainframe
Username: triple-cart-38
Password:
Welcome, triple-cart-38!
Loading messages and projects...
Your data has been loaded to emptystack.sql. Have a nice day!
cforourk@squirrelgirl mainframe-override %

-- get the message about projec

select * from emptystack_messages where body ilike '%self-driving%';


-- get admin credentials

select username, password from emptystack_accounts where username = 'your-boss-99';


-- get the project code DczE0v2b

select * from emptystack_projects where code ilike '%taxi%';



Welcome, your-boss-99.
Project ID: DczE0v2b
Initiating project shutdown sequence...
5...
4...
3...
2...
1...
Project shutdown complete.
cforourk@squirrelgirl mainframe-override % 