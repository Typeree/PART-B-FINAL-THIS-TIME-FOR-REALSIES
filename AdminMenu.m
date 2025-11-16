function AdminMenu()

while true
    fprintf('_________ADMIN MENU ________\n');
    fprintf('Please enter your choice\n'); % Zayed if you find a faster way to do it please tell me
    fprintf('1 create course\n');
    fprintf('2 Add student to course\n');
    fprintf('3 Drop Student from course\n');
    fprintf('4 to Assign grades \n');
    fprintf('5. View all courses\n');
    fprintf('6. To exit from Menu\n');
   fprintf('~~~~~~~~~~~~~~~~~~~~~~~~~~~\n');
    ch = input('What do you want to do: ');

    switch ch
        case 1
            CreateCourse()
        case 2
            AddStudentCourses()
        case 3
            DropStudentCourse()
        case 4
            AssignGrade()
        case 5
            ViewAllCourses()
        case 6 
            fprintf('Going back to Main menu\n'); % flexing on Ali with this
            for i = 5:-1:1
                fprintf('%d....\n',i)
                pause(1)
                fprintf('\b');
            end
            MainMenu();
            return;  
        otherwise
            fprintf('invalid choice try again\n');
    end
end

