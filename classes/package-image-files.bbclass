python do_custom_clean() {
    import os, shutil

    deploy_dir = d.getVar("DEPLOY_DIR_IMAGE")
    custom_dir = os.path.join(deploy_dir, "custom-image")
    image_name = d.getVar("IMAGE_BASENAME")
   
    for fname in os.listdir(deploy_dir):
       if image_name in fname:
            os.remove(os.path.join(deploy_dir, fname))
    
    if os.path.isdir(custom_dir):
        shutil.rmtree(custom_dir)
}

python do_custom_copy() {
    import os, shutil

    deploy_dir = d.getVar("DEPLOY_DIR_IMAGE")
    custom_dir = os.path.join(deploy_dir, "custom-image")
    image_name = d.getVar("IMAGE_BASENAME")
    bb.note(f"Creating custom deploy folder: {custom_dir}")
    os.makedirs(custom_dir, exist_ok=True)

    for fname in os.listdir(deploy_dir):
        full_path = os.path.join(deploy_dir, fname)
        if image_name in fname and os.path.islink(full_path):
            shutil.copy2(full_path, os.path.join(custom_dir, fname))
}

addtask custom_copy after do_image_complete before do_populate_lic_deploy
addtask custom_clean after do_image_wic before do_image_complete
