#!/usr/bin/env ruby

Encoding.default_external = 'utf-8'

require "json"

rootpath = ARGV[0] || "."
Dir.chdir("#{File.dirname(__FILE__)}")
files = Dir["**/*"]

docList, tags = Hash.new, Hash.new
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
    
    doc[:basename] = File.basename(file, ".*")
    doc[:path] = File.dirname(file)
    doc[:address] = doc[:path] + "/" + doc[:basename]

    # doc title
    # fc = File.open(file)
    # begin 
    #     firstline = fc.readline        # http://stackoverflow.com/questions/1490138/reading-the-first-line-of-a-file-in-ruby
    # rescue
    #     firstline = nil
    # end
    
    doc[:title] = # if firstline && ( firstline.strip != "" )
        # firstline.gsub(/#+[ ]*/, "").strip
    # else
        doc[:basename]
    # end


    unless doc[:path] == ""
        # doc list
        docList[doc[:path].to_sym] ||= Array.new
        docList[doc[:path].to_sym].push( doc )
        # doc tags
        doc[:tags] = File.open(file, 'r').read.scan(/[*_][*_](.+?)[*_][*_]/).flatten
    end

    # input tag pool
    if doc[:tags] && (doc[:tags].size > 0)
        doc[:tags].each do |tag|
            tags[tag.to_sym] ||= Array.new
            tags[tag.to_sym].push({:title => doc[:title], :address => doc[:address]})
        end
    end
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
webroot = "/pinedance/codenote/wiki/"
task2 = rootpath + "/" + "_List.md"
printLog("start", task2)
doclistmd = File.open("#{task2}", 'w')
doclistmd.puts "Document List"
doclistmd.puts "=" * 18
doclistmd.puts
doclistmd.puts "**[Tag List](/pinedance/codenote/wiki/_Tag)**\n"
directories.sort.each do |d|
    dicDepth = d.split("/")
    # doclistmd.puts "\n\n***\n\n" if dicDepth.size == 1
    doclistmd.puts "##{'#' * (dicDepth.size) } #{dicDepth[-1]}\n\n"
    if docList[d.to_sym]
        docList[d.to_sym].sort{|a, b| a[:title] <=> b[:title]}.each do |doc|
            doclistmd.puts "* [#{doc[:title].gsub("_", " ")}](#{webroot + doc[:basename]})\n" 
        end
    doclistmd.puts
    end
end
printLog("end", task2)

## make tag.md
webroot = "/pinedance/codenote/wiki/"
task1 = rootpath + "/" + "_Tag.md"
printLog("start", task2)
docltagmd = File.open("#{task1}", 'w')
docltagmd.puts "Tag List"
docltagmd.puts "=" * 18
docltagmd.puts
_tags = tags.sort {|x,y| x[0] <=> y[0] }
_tags.each do |e|
    tag, docs = e[0], e[1]
    docltagmd.puts "### #{tag}\n\n"
    docltagmd.puts docs.map{|doc| "[#{doc[:title]}](#{'#' + doc[:address]})" }.join("; ")
    docltagmd.puts 
end
printLog("end", task1)
