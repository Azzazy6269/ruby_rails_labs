puts "How many scores: "
num_of_grades = gets.to_i

total = num_of_grades*100
sum = 0
grade = ''
highest = -1
lowest = 101

for i in 1..num_of_grades
    score = -1
    while score < 0 || score > 100
        puts "Enter score #{i}: "
        score =gets.to_f
        puts "Invalid score. Please enter a score between 0 and 100." if(score < 0 || score > 100)
    end
    sum=sum+score
    highest = score if(score>highest)
    lowest = score if(score<lowest)
end

average = (sum/total) *100

if (average >= 90 )
    grade = 'A'
elsif ( average >= 80 ) 
    grade = 'B'
elsif ( average >= 70 )
    grade = 'C'
elsif ( average >= 60 )
    grade = 'D'
else 
    grade = 'F'
end

puts "Average = #{average}"
puts "Grade = #{grade}"
puts "Highest = #{highest}"
puts "Lowest = #{lowest}"