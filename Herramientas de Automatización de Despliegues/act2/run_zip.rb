log_file = "/Users/gustavorodriguez/Documents/Maestria/Herramientas de Automatización de Despliegues/act2/package_log.txt"
base_dir = "/Users/gustavorodriguez/Documents/Maestria/Herramientas de Automatización de Despliegues/act2"

File.open(log_file, "w") do |log|
  log.puts "Starting packaging via Ruby system call..."
  
  Dir.chdir(base_dir)
  
  cmd = "zip -r wordpress-chef-entrega.zip wordpress-chef -x '*/.git/*' -x '*/.DS_Store' -x '*/.kitchen/*' -x '*/Berksfile.lock'"
  log.puts "Executing: #{cmd}"
  
  # Redirect output to log
  if system(cmd)
    log.puts "SUCCESS: Zip command executed successfully."
  else
    log.puts "ERROR: Zip command failed. Exit code: #{$?.exitstatus}"
  end
  
  if File.exist?("wordpress-chef-entrega.zip")
     log.puts "VERIFIED: File exists."
  else
     log.puts "ERROR: File not found after execution."
  end
end
