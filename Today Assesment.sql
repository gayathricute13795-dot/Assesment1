USE join_demo;

SELECT * FROM departments;

SELECT * FROM employees;

## Ques - 1##
For each model shows the model name the number of API request and the AVG let and see and your score Latency_MS


## Ques-2## Find all user who are on the pro plan
Select * from users where plan ='pro';

## Q-3 how many API_request are their in total
Select count(*) as total from api_requests;

##Q-4  Find users whose email address end with @gmail.com
Select *from users where email like '%@gmail.com';

### Q-5 Find all models released in the year 2024
Select *from models where year(release_date) = 2024;

##Q- 6  List experiments where the accuracy is null white cant you use accuracy=null
Select *from experiments where accuracy Is Null;

##Q-7   Find model whose cost_per_1K_token is between 0.001 and 0.01(Inclusive)
Select *from models where cost_per_1K_token between 0.001 and 0.01;

## Q- 8  Find each provider shows the no.of models and the AVG context_windows


