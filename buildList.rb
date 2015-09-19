#!/usr/bin/env ruby

Encoding.default_external = 'utf-8'

require "json"

rootpath = ARGV[0] || "."
Dir.chdir("#{File.dirname(__FILE__)}")
files = Dir["**/*"]

docFiles = Array.new
docList = Hash.new
directories = Array.new

files.each do |file|
    
    next if file.split("/").any?{|path| path.start_with?("_")}      # skip default files and directorys
    
    # pass if directory
    if File.ftype(file)=="directory"
        directories.push( file  )
        next
    end
    
    # pass if not markdown file or default file
    if file.start_with?("_") || !file.end_with?(".md")
        next
    end

    doc = Hash.new
    
    # doc ctime, mtime, address
    doc[:changedTime] = File.new(file).ctime.strftime("%Y%m%d")  # 처음 작성 일자
    doc[:modifiedTime] = File.new(file).mtime.strftime("%Y%m%d")  # 최근 수정 일자
    
    filebasename = File.basename(file, ".*")
    doc[:path] = File.dirname(file)
    doc[:address] = doc[:path] + "/" + filebasename

    # doc title
    doc[:title] = filebasename

    # doc list
    if doc[:path] != ""
        docList[doc[:path].to_sym] ||= Array.new
        docList[doc[:path].to_sym].push( {:title => doc[:title], :address => doc[:address]})
    end
    
    docFiles.push(doc)
end

# print output
def printLog(type, task)
    color = {start: "\e[91m", close: "\e[32m" , default: "\e[39m"}  # Light red, green, default    http://misc.flogisoft.com/bash/tip_colors_and_formatting
    if type=="start"
        print "#{color[:start]}Generating '#{task}' .... "   
    else
        puts "#{color[:close]}Generated '#{task}'! "
        puts "#{color[:default]}"
    end
end

## make list.md
task2 = rootpath + "/" + "_List.md"
printLog("start", task2)
doclistmd = File.open("#{task2}", 'w')
doclistmd.puts "Document List"
doclistmd.puts "=" * 18
doclistmd.puts
directories.sort.each do |d|
    doclistmd.puts "#{'#' * (d.split("/").size) } #{d.split("/")[-1]}\n\n"
    if docList[d.to_sym]
        doclistmd.puts docList[d.to_sym].sort{|a, b| a[:title] <=> b[:title]}.map{ |doc| "[#{doc[:title]}](#{'#' + doc[:address]})" }.join("\n\n")
    end
    doclistmd.puts
end
printLog("end", task2)

# aa = File.open("_deb.txt", 'w')
# aa.puts "docFiles"
# aa.puts JSON.pretty_generate(docFiles)
# aa.puts "\n\ndocList"
# aa.puts JSON.pretty_generate(docList)
# aa.puts "\n\ndirectories"
# aa.puts JSON.pretty_generate(directories)