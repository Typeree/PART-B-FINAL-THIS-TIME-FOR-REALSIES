function  ViewGrade(studentID);

gradeFile = 'Grades.mat';
courseFile = 'Courses.mat';

if ~isfile(gradeFile)
    disp('no grades recorded yet.');
    return;
end

gData = load(gradeFile, 'Grades');
Grades = gData.Grades;


rows = Grades.StudentID == studentID;
if ~any(rows)
    fprintf('no grades found for ID %d.\n', studentID);
    return;
end

studentGrades = Grades(rows, :);


Courses = [];
if isfile(courseFile)
    cData = load(courseFile, 'Courses');
    Courses = cData.Courses;
end

fprintf('\nyour grades:\n');
for i = 1:height(studentGrades)
    code = studentGrades.CourseCode{i};
    grade = studentGrades.LetterGrade{i};
    CourseName = code;
    if ~isempty(Courses)
        CourseID = find(strcmpi(Courses.CourseCode, code), 1);
        if ~isempty(CourseID)
            CourseName = Courses.CourseName{CourseID};
        end
    end
    fprintf('%s - %s : %s\n', code, CourseName, grade);
end

end