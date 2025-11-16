function DropStudentCourse()
% If you see this its currently 1:20 AM and im listing to Men at work: https://www.youtube.com/watch?v=SECVGN4Bsgg&list=RDulZQTrV8QlQ&index=3
% Best thing is I can copy code from stuff i already did but formatting
% sucks.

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

if isfile(enrollFile)
    data = load(enrollFile, 'Enrollments');
    Enrollments = data.Enrollments;
else
    disp('No enrollments found.');
    return;
end

rowIndex = find(Enrollments.StudentID == studentID & ...
                strcmpi(Enrollments.CourseCode, courseCode));

if isempty(rowIndex)
    fprintf('Student %d not enrolled in the course %s.\n', studentID, courseCode);
    return;
end

Enrollments(rowIndex, :) = [];
save(enrollFile, 'Enrollments'); % saving
fprintf('Student %d successfully dropped from %s.\n', studentID, courseCode);

end