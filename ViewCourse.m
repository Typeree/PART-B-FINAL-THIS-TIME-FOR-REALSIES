function ViewCourse()

courseFile = 'Courses.mat';


if ~isfile(courseFile)
    disp('No course data found.');
    return;
end

data = load(courseFile, 'Courses');
Courses = data.Courses;


if isempty(Courses)
    disp('No courses are currently available.');
    return;
end

fprintf('Available Courses:\n');
disp(Courses);

end
