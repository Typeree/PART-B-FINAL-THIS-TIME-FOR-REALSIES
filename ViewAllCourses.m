function ViewAllCourses()
FileName = 'Courses.mat';
loadedData = load(FileName, 'Courses');
Courses = loadedData.Courses;

if isempty(Courses)
    fprintf('No courses in the system please add some\n');
else
    fprintf('These are your courses\n');
    disp(Courses)
end

end