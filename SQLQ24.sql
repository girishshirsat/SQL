-- Find all posts which were reacted to with a heart. For such posts output all columns from facebook_posts table.
-- facebook_reactions
-- poster:bigint
-- friend:bigint
-- reaction:text
-- date_day:bigint
-- post_id:bigint


-- facebook_posts
-- post_id:bigint
-- poster:bigint
-- post_text:text
-- post_keywords:text
-- post_date: date

with hid as (SELECT DISTINCT post_id, reaction
FROM facebook_reactions
WHERE reaction = 'heart')
SELECT 
    facebook_posts.post_id,
    poster,
    post_text,
    post_keywords,
    post_date
FROM facebook_posts
INNER JOIN hid
ON facebook_posts.post_id = hid.post_id;