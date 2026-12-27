/*
Enter your query here.
*/


select w.id,wp.age,w.coins_needed,w.power from wands as w join wands_property as wp
on w.code=wp.code 
where wp.is_evil=0 and w.coins_needed=(
    select min(w2.coins_needed)from wands as w2 join wands_property as wp2
on w2.code=wp2.code where wp2.is_evil=0 and w2.power=w.power and wp2.age=wp.age
)
order by w.power desc,wp.age desc;
