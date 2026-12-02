# cmux 本体は roles/darwin/files/apps.yaml で cask としてインストールする。
# ~/.config/cmux には cmux が自動生成するバックアップが置かれるため、
# ディレクトリごとではなく cmux.json だけをリンクする。
directory File.join(ENV['HOME'], '.config/cmux')

link File.join(ENV['HOME'], '.config/cmux/cmux.json') do
  to File.expand_path('../../../config/.config/cmux/cmux.json', __FILE__)
  user node[:user]
  force true
end
