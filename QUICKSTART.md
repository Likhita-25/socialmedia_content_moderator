# Quick Start Guide

Get your Content Moderator application up and running in minutes!

## For Local Development

```bash
# 1. Install dependencies
npm install

# 2. Run the development server
npm run dev
```

The app will open at `http://localhost:5173`

**Note:** For local development, the backend API runs separately. The frontend will work with the deployed backend API or you can run the Flask backend locally:

```bash
cd backend
pip install -r requirements.txt
python app.py
```

## For Deployment to Vercel

### Prerequisites Check

Run this command to verify everything is ready:

```bash
node check-deployment.cjs
```

### Deploy in 3 Steps

1. **Push to GitHub**
   ```bash
   git init
   git add .
   git commit -m "Deploy content moderator"
   git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git
   git push -u origin main
   ```

2. **Import to Vercel**
   - Go to [vercel.com](https://vercel.com)
   - Click "New Project"
   - Import your GitHub repository
   - Vercel auto-detects the configuration

3. **Add Environment Variables**
   In Vercel dashboard, add:
   - `VITE_SUPABASE_URL` = `https://xfunsczqoeminrlyvbia.supabase.co`
   - `VITE_SUPABASE_ANON_KEY` = (get from your `.env` file)

4. **Deploy!**
   Click "Deploy" and wait 2-3 minutes.

## Your Live App

After deployment, your app will be available at:
```
https://your-project-name.vercel.app
```

## Features to Test

1. **Register**: Create a new account
2. **Login**: Sign in with your credentials
3. **Post Content**: Submit text for moderation
4. **View Dashboard**: See approved posts
5. **Check Analytics**: View post statistics
6. **Test Moderation**:
   - Try posting positive content (should be approved)
   - Try posting negative content (should get suggestions)
   - Try posting with sensitive keywords (should be flagged)

## Database

The Supabase database is already configured with:
- Users table
- Moderated posts table
- Negative posts table
- Sensitive posts table

All with Row Level Security (RLS) enabled for data protection.

## Support

- Read the full [README.md](README.md)
- Check [DEPLOYMENT.md](DEPLOYMENT.md) for detailed deployment guide
- Run `node check-deployment.cjs` to verify configuration

## What's Next?

After deployment:
1. Test all features
2. Share your app URL
3. Monitor usage in Vercel dashboard
4. Check Supabase dashboard for database activity

## Common Issues

**Build fails?**
- Check all dependencies are in package.json
- Verify environment variables are set

**API not working?**
- Ensure environment variables are set in Vercel
- Check that routes use `/api/` prefix

**Database errors?**
- Verify Supabase credentials
- Check RLS policies in Supabase dashboard

---

Ready to deploy? Run `node check-deployment.cjs` and follow the steps above!
