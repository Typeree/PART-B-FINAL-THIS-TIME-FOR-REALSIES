function AddCourse(studentID)

courseFile = 'Courses.mat';
enrollFile = 'Enrollments.mat';

data = load(courseFile, 'Courses');
Courses = data.Courses;

if isempty(Courses)
    disp('No courses available for enrollment.');
    return;
else
    fprintf('\nAvailable courses:\n');
disp(Courses);
end

courseCode = input('Enter the Course you want to enroll in: ', 's');

if ~any(strcmp(Courses.CourseCode, courseCode))
    fprintf('Error: Course %s not found. (make sure to write it correctly)\n', courseCode);
    return;
end

if isfile(enrollFile)
    eData = load(enrollFile, 'Enrollments');
    Enrollments = eData.Enrollments;
else
    Enrollments = table([], [], 'VariableNames', {'StudentID','CourseCode'}); % I keep adding this because most of the time it doesn't exist
end

Duplicate = any(Enrollments.StudentID == studentID & strcmp(Enrollments.CourseCode, courseCode));
if Duplicate
    fprintf('You are already enrolled in course %s.\n', courseCode);
    return;
end

newRow = table(studentID, {courseCode},'VariableNames', {'StudentID','CourseCode'}); % the table
Enrollments = [Enrollments; newRow];

save(enrollFile, 'Enrollments'); % saving it
fprintf('Successfully enrolled in %s.\n', courseCode);

end