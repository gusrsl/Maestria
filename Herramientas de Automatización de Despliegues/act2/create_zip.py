import shutil
import os
import sys

# Define absolute paths
base_dir = "/Users/gustavorodriguez/Documents/Maestria/Herramientas de Automatización de Despliegues/act2"
source_dir = os.path.join(base_dir, "wordpress-chef")
output_filename = os.path.join(source_dir, "wordpress-chef-entrega") # shutil adds .zip
log_file = os.path.join(base_dir, "zip_log.txt")

with open(log_file, "w") as log:
    try:
        log.write(f"Starting zip creation...\n")
        log.write(f"Source: {source_dir}\n")
        log.write(f"Output: {output_filename}.zip\n")
        
        if not os.path.exists(source_dir):
            log.write(f"ERROR: Source directory does not exist: {source_dir}\n")
            sys.exit(1)

        # Create zip
        shutil.make_archive(output_filename, 'zip', source_dir)
        
        log.write(f"SUCCESS: Zip created at {output_filename}.zip\n")
        
        # Verify
        if os.path.exists(output_filename + ".zip"):
             log.write(f"VERIFIED: File exists.\n")
        else:
             log.write(f"ERROR: File creation failed verification.\n")

    except Exception as e:
        log.write(f"EXCEPTION: {str(e)}\n")
