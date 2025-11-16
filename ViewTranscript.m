function ViewTranscript(studentID)
% ViewTranscript | Displays complete transcript with SGPA, CGPA, and course details
% Bonus feature for Part B - Student Registration System

gradeFile = 'Grades.mat';
courseFile = 'Courses.mat';
userFile = 'UserData.mat';

% Check if grade file exists
if ~isfile(gradeFile)
    disp('No grades recorded yet.');
    return;
end

% Load necessary data
gData = load(gradeFile, 'Grades');
Grades = gData.Grades;

% Check if student has any grades
rows = Grades.StudentID == studentID;
if ~any(rows)
    fprintf('No grades found for ID %d.\n', studentID);
    return;
end

studentGrades = Grades(rows, :);

% Load courses information
Courses = [];
if isfile(courseFile)
    cData = load(courseFile, 'Courses');
    Courses = cData.Courses;
end

% Load student information
if isfile(userFile)
    uData = load(userFile, 'Information');
    Information = uData.Information;
    studentInfo = Information(Information.ID == studentID, :);
    studentName = studentInfo.Name{1};
else
    studentName = 'Unknown';
end

% Grade to GPA conversion (4.0 scale)
function gpa = letterToGPA(letter)
    switch upper(letter)
        case 'A'
            gpa = 4.0;
        case 'B+'
            gpa = 3.5;
        case 'B'
            gpa = 3.0;
        case 'C+'
            gpa = 2.5;
        case 'C'
            gpa = 2.0;
        case 'D'
            gpa = 1.0;
        case 'F'
            gpa = 0.0;
        otherwise
            gpa = 0.0;
    end
end

% Display transcript header
fprintf('\n');
fprintf('═══════════════════════════════════════════════════════════════\n');
fprintf('                    OFFICIAL TRANSCRIPT                        \n');
fprintf('═══════════════════════════════════════════════════════════════\n');
fprintf('Student Name: %s\n', studentName);
fprintf('Student ID:   %d\n', studentID);
fprintf('Date:         %s\n', datestr(now, 'dd-mmm-yyyy'));
fprintf('═══════════════════════════════════════════════════════════════\n\n');

% Get unique semesters
semesters = unique(studentGrades.Semester);

% Variables for CGPA calculation
totalGradePoints = 0;
totalCredits = 0;

% Process each semester
for s = 1:length(semesters)
    currentSemester = semesters{s};
    semesterRows = strcmpi(studentGrades.Semester, currentSemester);
    semesterGrades = studentGrades(semesterRows, :);
    
    fprintf('───────────────────────────────────────────────────────────────\n');
    fprintf('Semester: %s\n', currentSemester);
    fprintf('───────────────────────────────────────────────────────────────\n');
    fprintf('%-12s %-30s %-12s %s\n', 'Course Code', 'Course Name', 'Credits', 'Grade');
    fprintf('───────────────────────────────────────────────────────────────\n');
    
    % Variables for SGPA calculation
    semesterGradePoints = 0;
    semesterCredits = 0;
    
    % Display each course in the semester
    for i = 1:height(semesterGrades)
        code = semesterGrades.CourseCode{i};
        grade = semesterGrades.LetterGrade{i};
        
        % Get course details
        courseName = code;
        credits = 3; % Default credits
        
        if ~isempty(Courses)
            courseIdx = find(strcmpi(Courses.CourseCode, code), 1);
            if ~isempty(courseIdx)
                courseName = Courses.CourseName{courseIdx};
                credits = Courses.Credits(courseIdx);
            end
        end
        
        % Calculate grade points
        gpa = letterToGPA(grade);
        gradePoints = gpa * credits;
        
        % Add to semester totals
        semesterGradePoints = semesterGradePoints + gradePoints;
        semesterCredits = semesterCredits + credits;
        
        % Add to cumulative totals
        totalGradePoints = totalGradePoints + gradePoints;
        totalCredits = totalCredits + credits;
        
        % Display course information
        fprintf('%-12s %-30s %-12d %s\n', code, courseName, credits, grade);
    end
    
    % Calculate and display SGPA
    if semesterCredits > 0
        sgpa = semesterGradePoints / semesterCredits;
    else
        sgpa = 0.0;
    end
    
    fprintf('───────────────────────────────────────────────────────────────\n');
    fprintf('Semester Credits: %d\n', semesterCredits);
    fprintf('Semester GPA (SGPA): %.2f / 4.00\n', sgpa);
    fprintf('\n');
end

% Calculate and display CGPA
if totalCredits > 0
    cgpa = totalGradePoints / totalCredits;
else
    cgpa = 0.0;
end

fprintf('═══════════════════════════════════════════════════════════════\n');
fprintf('                    CUMULATIVE SUMMARY                         \n');
fprintf('═══════════════════════════════════════════════════════════════\n');
fprintf('Total Credits Completed: %d\n', totalCredits);
fprintf('Cumulative GPA (CGPA):   %.2f / 4.00\n', cgpa);
fprintf('═══════════════════════════════════════════════════════════════\n\n');

% Academic standing
if cgpa >= 3.5
    standing = 'Dean''s List / Honors';
elseif cgpa >= 3.0
    standing = 'Good Standing';
elseif cgpa >= 2.0
    standing = 'Satisfactory';
else
    standing = 'Academic Warning';
end

fprintf('Academic Standing: %s\n', standing);
fprintf('═══════════════════════════════════════════════════════════════\n\n');

end
