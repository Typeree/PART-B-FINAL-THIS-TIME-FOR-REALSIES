function AssignGrade()

userFile = 'UserData.mat'; % Does student exist?
courseFile = 'Courses.mat'; % Does the Course exist?
enrollFile = 'Enrollments.mat'; % Student enrollemnet ledger
GradeFile = 'Grades.mat'; % store the grades

users = load(userFile, 'Information');
courses = load(courseFile, 'Courses'); 
enrolls = load(enrollFile, 'Enrollments');
Information = users.Information;
Courses = courses.Courses;
Enrollments = enrolls.Enrollments;

studentID = input('Enter Student ID: ');
courseCode = input('Enter Course Code: ', 's');
semester = input('Enter Semester: ', 's');
grade = input('Enter Letter Grade (A, B+, B, C+, C, D, F): ', 's');

if ~any([Information.ID] == studentID)
    fprintf('Error: Student with ID %d doesnt exist.\n', studentID);
    return;
end

if ~any(strcmp(Courses.CourseCode, courseCode))
    fprintf('The course %s doesnt exist \n', courseCode);
    return;
end

isEnrolled = any(Enrollments.StudentID == studentID & strcmpi(Enrollments.CourseCode, courseCode));
if ~isEnrolled
    fprintf('Student %d is not enrolled in %s.\n', studentID, courseCode);
    return;
end

validGrades = {'A','B+','B','C+','C','D','F'};
if ~any(strcmpi(grade, validGrades))
    disp('Error: Invalid grade. Valid grades are A, B+, B, C+, C, D, F.');
    return;
end

if isfile(GradeFile)
    data = load(GradeFile, 'Grades');
    Grades = data.Grades;
else
    Grades = table([], [], [], [], 'VariableNames', {'StudentID', 'CourseCode', 'Semester', 'LetterGrade'});
end

rowIndex = find(Grades.StudentID == studentID & strcmpi(Grades.CourseCode, courseCode) & strcmpi(Grades.Semester, semester));

if isempty(rowIndex)
    newGrade = table(studentID, {courseCode}, {semester}, {upper(grade)},'VariableNames', {'StudentID','CourseCode','Semester','LetterGrade'});
    Grades = [Grades; newGrade];
    fprintf('Grade %s added for student %d in %s (%s).\n', upper(grade), studentID, courseCode, semester);
else
    Grades.LetterGrade{rowIndex} = upper(grade);
    fprintf('Changed grade for student %d in %s to %s.\n', studentID, courseCode, upper(grade));
end

save(GradeFile, 'Grades');

end