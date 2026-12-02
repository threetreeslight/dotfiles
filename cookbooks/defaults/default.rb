node[:packages].each do |p|
  package p
end

# [Security] check casks (sha256 / install scripts) before installing
execute 'brew audit (casks)' do
  command File.expand_path('../../bin/brew-audit', File.dirname(__FILE__)) + ' --casks'
  only_if 'hash brew 2>/dev/null'
end

node[:apps].each do |app|
  brew_cask app
end

# other
%w( .tigrc ).each do |n|
  dotfile n
end

execute 'restart-shell' do
  command 'exec -l $SHELL'
  action :nothing
end
