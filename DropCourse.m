function DropCourse(studentID)


enrollFile = 'Enrollments.mat';
courseFile = 'Courses.mat';

if ~isfile(enrollFile)
    disp('no enrollments found.');
    return;
end

data = load(enrollFile, 'Enrollments');
Enrollments = data.Enrollments;

studentEnrolls = Enrollments(Enrollments.StudentID == studentID, :);

if isempty(studentEnrolls)
    disp('you are not enrolled in any courses.');
    return;
end


Courses = [];
if isfile(courseFile)
    CourseData = load(courseFile, 'Courses');
    Courses = CourseData.Courses;
end

fprintf('These are your current courses:\n');
for i = 1:height(studentEnrolls)
    code = studentEnrolls.CourseCode{i};
    Course_name = code;
    if ~isempty(Courses)
        CourseID = find(strcmp(Courses.CourseCode, code), 1);
        if ~isempty(CourseID)
            Course_name = Courses.CourseName{CourseID};
        end
    end
    fprintf('%s - %s\n', code, Course_name);
end

courseCode = input('\nenter the course code to drop: ', 's');


rowIndex = strcmp(studentEnrolls.CourseCode, courseCode);
if ~any(rowIndex)
    fprintf('you are not enrolled in %s.\n', courseCode);
    return;
end

Enrollments(Enrollments.StudentID == studentID & strcmpi(Enrollments.CourseCode, courseCode), :) = []; 

save(enrollFile, 'Enrollments');
fprintf('dropped %s successfully.\n', courseCode);
end
