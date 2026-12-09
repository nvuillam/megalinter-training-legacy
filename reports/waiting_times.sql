SELECT
    repo,
    avg(hours) AS average_hours,
    max(hours) AS worst
FROM waiting_times
WHERE day > current_date - 30
GROUP BY repo
ORDER BY average_hours DESC;

SELECT
    repo,
    day,
    hours
FROM waiting_times
WHERE repo = 'octo/demo';
