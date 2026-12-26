BIRTHDAY WEBSITE — GITHUB PAGES (NO DATABASE)

This version is fully static. It does not use Supabase, a database, email OTP, or an admin login.
Visitors can view the site. To change photos, upload replacement image files directly to your GitHub repository.

FILES
- index.html: the complete website
- photos/: the eight image files used by the photo galleries

REPLACE A PHOTO
1. Open your GitHub repository.
2. Open the photos folder.
3. Select the photo you want to replace, for example photo1.jpg.
4. Use Add file / Upload files (or open the file and use the edit/upload workflow) to upload your new image with EXACTLY the same filename.
5. Commit the change. GitHub Pages will redeploy automatically.
6. Refresh the website. If the old image remains cached, use Ctrl+Shift+R.

PHOTO FILENAMES
First Memories gallery: photo1.jpg, photo2.jpg, photo3.jpg, photo4.jpg
Snapshots gallery: snapshot1.jpg, snapshot2.jpg, snapshot3.jpg, snapshot4.jpg

IMPORTANT
- Keep the filenames and the photos/ folder name exactly the same.
- JPG images are recommended. Keep each image reasonably compressed (ideally under 2 MB).
- Photos in a public GitHub Pages repository are publicly accessible. Do not upload images you want to keep private.
- To edit text, open index.html in GitHub, click the pencil/edit button, make the changes, and commit.
- Keep the proposal password hint and existing romantic design/animations in index.html.
- This version removes the old owner login and in-browser upload buttons because GitHub Pages cannot securely write to your repository without a backend or authenticated GitHub integration.
