function CreateCourse()
fileName = 'Courses.mat';

if isfile(fileName) % if it exists it loads it
    loadedData = load(fileName, 'Courses');
    Courses = loadedData.Courses;
else
    Courses = table([], [], [], [], 'VariableNames', {'CourseCode', 'CourseName', 'Instructor', 'Credits'}); % if it doesnt it creates it
end

CourseCode = input('Enter Course Code: ', 's');
CourseName = input('Enter Course Name: ', 's');
Instructor = input('Enter Instructor Name: ', 's');
Credits = input('Enter Course Credits: ');

while isempty(CourseCode) || isempty(CourseName) || isempty(Instructor) || isempty(Credits)
    disp('Error: All fields are required.');
    CourseCode = input('Enter Course Code: ', 's');
    CourseName = input('Enter Course Name: ', 's');
    Instructor = input('Enter Instructor Name: ', 's');
    Credits = input('Enter Course Credits: ');
end

if any(strcmp(Courses.CourseCode, CourseCode)) % checks if the course exists or not
    fprintf('Error: Course with code %s already exists.\n', CourseCode);
    return;
end

if Credits <= 0 % checks if the Credits is a positive number
    disp('Error: Credits must be a positive number.');
    return;
end

newCourse = table({CourseCode}, {CourseName}, {Instructor}, Credits,'VariableNames', {'CourseCode','CourseName','Instructor','Credits'});
Courses = [Courses; newCourse]; % adds it

save(fileName, 'Courses'); % saves it
fprintf('Course %s - %s has been added.\n', CourseCode, CourseName);

end