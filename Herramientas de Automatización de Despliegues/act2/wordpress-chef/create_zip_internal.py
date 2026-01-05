import shutil
import os

# Create archive in parent directory
shutil.make_archive("../wordpress-chef-entrega", 'zip', ".", verbose=1)
print("Zip created")
