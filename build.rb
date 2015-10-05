Encoding.default_external = 'utf-8'

require "json"

files = Dir["archive/**/*"]

docFiles = Array.new
docList = Hash.new
tags = Hash.new
directories = Array.new

files.each do |file|
    
    # pass if directory
    if File.ftype(file)=="directory"
        _dir = file.split(/[\/\\]/)[1..-1].join("/")    # 'archive' 제거
        if _dir != ""   # 'archive' folder 제외
            directories.push( _dir  ) 
        end
        next
    end
    
    doc = Hash.new
    
    # doc ctime, mtime, address
    doc[:changedTime] = File.new(file).ctime.strftime("%Y%m%d")  # 처음 작성 일자
    doc[:modifiedTime] = File.new(file).mtime.strftime("%Y%m%d")  # 최근 수정 일자
    
    filepath = File.dirname(file).split(/[\/\\]/)[1..-1]
    filebasename = File.basename(file, ".*")
    doc[:path] = filepath.join("/")
    doc[:address] = doc[:path] + "/" + filebasename

    # doc title
    fc = File.open(file)
    begin 
        firstline = fc.readline        # http://stackoverflow.com/questions/1490138/reading-the-first-line-of-a-file-in-ruby
    rescue
        firstline = nil
    end
    
    doc[:title] = if firstline && ( firstline.strip != "" )
        firstline.gsub(/#+[ ]*/, "").strip
    else
        filebasename
    end
    
    # doc list
    if doc[:path] != ""
        docList[doc[:path].to_sym] ||= Array.new
        docList[doc[:path].to_sym].push( {:title => doc[:title], :address => doc[:address]})
    end
    
    # doc tags
    unless doc[:path].start_with?("/")  # exclude glossary files
        doc[:tags] = fc.read.scan(/\{\{(.+?)\}\}/).flatten
        fc.close
    end

    # input tag pool
    if doc[:tags] && (doc[:tags].size > 0)
        doc[:tags].each do |tag|
            tags[tag] ||= Array.new
            tags[tag].push({:title => doc[:title], :address => doc[:address]})
        end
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

## archive structure
task1 = "archiveStr.js"
printLog("start", task1)
str = File.open("assets/js/#{task1}", 'w')
str.puts "angular.module('archiveStr', [])\n.constant('archiveInfo', {\n\t\"archiveStructure\":\n\n// create when building"
str.puts JSON.pretty_generate(docFiles)
str.puts "//Custom End\n\n})"
str.close
printLog("end", task1)

## make list.md
task2 = "list.md"
printLog("start", task2)
doclistmd = File.open("archive/#{task2}", 'w')
doclistmd.puts "# Document List\n\n"
directories.sort.each do |d|
    doclistmd.puts "##{'#' * d.split("/").size} #{d.split("/")[-1]}\n\n"
    if docList[d.to_sym]
        doclistmd.puts docList[d.to_sym].map{ |doc| "[#{doc[:title]}](#{'#' + doc[:address]})" }.join("\n\n")
    end
    doclistmd.puts
end
printLog("end", task2)


## tags.md
task3 = "tags.md"
printLog("start", task3)
tagpool = File.open("archive/#{task3}", 'w')
tagpool.puts "# TAGS\n\n"
_tags = tags.sort {|x,y| x[0] <=> y[0] }
_tags.each do |e|
    tag, docs = e[0], e[1]
    tagpool.puts "### #{tag}\n\n"
    tagpool.puts docs.map{|doc| "[#{doc[:title]}](#{'#' + doc[:address]})" }.join("; ")
    tagpool.puts 
end
tagpool.close
printLog("end", task3)

