USE P_421_import;

--SELECT
--		[Направление обучения] = direction_name,
--		[Кол-во групп]		   = COUNT(group_id)
--FROM	Groups, Directions
--WHERE	direction=direction_id
--GROUP BY direction_name;

--SELECT
--		[Группа]		=	group_name,
--		[Кол-во студентов] = COUNT(stud_id)
--FROM	Students, Groups
--WHERE	[group] = group_id
--GROUP BY group_name;

--SELECT
--		[Направление обучения] = direction_name,
--		[Кол-во студентов]	   = COUNT(stud_id)
--FROM Students, Directions, Groups
--WHERE [group]=group_id AND
--direction=direction_id
--GROUP BY direction_name;

--SELECT
--	    [Преподователь]=COUNT(teacher_id),
--		[Предмет]=discipline_name
--FROM Teachers, TeachersDisciplinesRelation, Disciplines
--WHERE discipline = discipline_id AND
--teacher = teacher_id
--GROUP BY discipline_name;

SELECT
	[Группа]		=	group_name,
	[Количество студентов]		=  (SELECT COUNT(stud_id) FROM Students WHERE [group]=group_id)
FROM	Groups
WHERE	(SELECT COUNT(stud_id) FROM Students WHERE [group]=group_id) = 0;