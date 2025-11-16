function StudentMenu(studentID)

while true
    fprintf('____________ STUDENT MENU ________________');
    fprintf('Please select your choice\n'); % zayed we should REALLY improve the GUI
    fprintf('1.View courses avalible\n');
    fprintf('2. Add a Course\n');
    fprintf('3. Drop a Course\n');
    fprintf('4. View Grades\n');
    fprintf('5. view Transcript\n');
    fprintf('6. Exit to Main Menu\n'); 
    fprintf('~~~~~~~~~~~~~~~~~~~~~~~~~~~\n');
    ch = input('\nEnter your choice): ');

    switch ch
        case 1
            try
            ViewCourse()
            end
        case 2
            try
                AddCourse(studentID);
            end

        case 3
            try
                DropCourse(studentID);
            end

        case 4
            try
                ViewGrade(studentID);
            end
        case 5 
            try 
                ViewTranscript(studentID)
            end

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
            fprintf('unknown input, try again.\n');
    end
end
end
