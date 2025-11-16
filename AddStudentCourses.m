function AddStudentCourses()

userFile = 'UserData.mat'; % Does student exist?
courseFile = 'Courses.mat'; % Does the Course exist?
enrollFile = 'Enrollments.mat'; % Student enrollemnet ledger

users = load(userFile, 'Information'); 
courses = load(courseFile, 'Courses');
Information = users.Information;
Courses = courses.Courses;

studentID = input('Enter Student ID: ');
courseCode = input('Enter Course Code: ', 's');


if ~any([Information.ID] == studentID) % checking if the student exists
    fprintf('Error: Student with ID %d not found.\n', studentID);
    return;
end


if ~any(strcmp(Courses.CourseCode, courseCode)) % It should be case sensative
    fprintf('Error: Course %s not found.\n', courseCode);
    return;
end

if isfile(enrollFile) % loading the file
    data = load(enrollFile, 'Enrollments');
    Enrollments = data.Enrollments;
else
    Enrollments = table([], [], 'VariableNames', {'StudentID','CourseCode'}); % if it doesnt exist
end

Duplicate = any(Enrollments.StudentID == studentID & strcmpi(Enrollments.CourseCode, courseCode)); % prevent duplicates
if Duplicate
    fprintf('Student %d is already enrolled in course %s.\n', studentID, courseCode);
    return;
end

newRow = table(studentID, {courseCode}, 'VariableNames', {'StudentID','CourseCode'}); % table
Enrollments = [Enrollments; newRow];

save(enrollFile, 'Enrollments'); % saving
fprintf('Student %d successfully enrolled in %s.\n', studentID, courseCode);

end