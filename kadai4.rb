require "csv"

puts "1でメモを新規作成/2で既存の文字を編集"

memo_type = gets.to_i

#１を選んだ場合の処理

if memo_type == 1 

puts "新規メモを作成します、拡張子を除いたファイル名を入力してください"

file_name = gets.chomp

puts "メモしたい内容を入力してください"
puts "入力を完了したら Ctrl + D（Mac）または Ctrl + Z（Windows）を押して保存します。"

memo = STDIN.read

CSV.open("#{file_name}.csv","w") do |csv|
csv << [memo] 

end

puts "#{file_name}.csvにメモを保存しました"

#2を選んだ場合の処理

elsif memo_type == 2

puts "編集したいファイル名（拡張子を除く）を入力してください"

file_name = gets.chomp

if File.exist?("#{file_name}.csv")

puts "現在の内容"
puts CSV.read("#{file_name}.csv")

puts "追記内容を入力してください"
puts "入力を完了したら Ctrl + D（Mac）または Ctrl + Z（Windows）を押して保存します。"

memo = STDIN.read

CSV.open("#{file_name}.csv","a") do |csv|
csv << [memo]

end #if文終了のend

puts "#{file_name}.csvに追記完了しました"

else #存在しない場合の処理
    puts "ファイルが存在しません"
end

else #1,2以外の記入が行われた場合の処理

    puts "1または2を入力してください"
end
