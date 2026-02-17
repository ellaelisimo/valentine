# Valentine's Day Site

A small Ruby on Rails site for Valentine's Day: one page asks "Will you be my Valentine?" with **Yes** and **No** buttons. The **No** button runs away from the mouse. The **Yes** button leads to a second page with a video and a short message.

## Requirements

- Ruby (see [.ruby-version](.ruby-version))
- Bundler

## How to run (after cloning from GitHub)

1. **Clone the repo** (if you haven't already):
   ```bash
   git clone <your-repo-url>
   cd valentine
   ```

2. **Install dependencies**:
   ```bash
   bundle install
   ```

3. **Start the server**:
   ```bash
   bin/rails server
   ```

4. Open [http://localhost:3000](http://localhost:3000) in your browser.

No database setup is required; the app does not use one.

**Troubleshooting:** If you see an error about a missing encryption key after cloning, run `EDITOR=nano bin/rails credentials:edit`, save and exit to generate a new `config/master.key` (or use another editor instead of `nano`).

## Customize

- **Your video on the "Yes" page**: Put your video file in `public/videos/` and name it `happy_couple.mp4`. The page will show it with play controls. The poster (thumbnail before play) uses the default `app/assets/images/happy_couple.svg`; you can change the `poster=` attribute in `app/views/valentine/yes.html.erb` to point to another image if you like.
- **Edit the "Yes" page text**: Edit `app/views/valentine/yes.html.erb` and change the content inside the `.yes-text` paragraph.

## Deploying

Push this repo to GitHub. Anyone can then clone it and run locally with the steps above. For putting it on a public URL (e.g. Render, Heroku, Fly.io), follow your host’s instructions for a Ruby/Rails app; no database or extra config is needed for this app.
