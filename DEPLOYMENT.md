# Deployment Guide

This guide will help you deploy the Content Moderator application to Vercel.

## Prerequisites

1. A GitHub account
2. A Vercel account (free tier works)
3. Your Supabase credentials (already configured in `.env`)

## Step-by-Step Deployment

### 1. Push to GitHub

If you haven't already, initialize a git repository and push to GitHub:

```bash
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git
git push -u origin main
```

### 2. Import to Vercel

1. Go to [https://vercel.com](https://vercel.com)
2. Sign in with your GitHub account
3. Click "Add New Project"
4. Import your GitHub repository
5. Vercel will automatically detect the framework (Vite + Flask)

### 3. Configure Environment Variables

In the Vercel project settings, add these environment variables:

**Required:**
- `VITE_SUPABASE_URL` = `https://xfunsczqoeminrlyvbia.supabase.co`
- `VITE_SUPABASE_ANON_KEY` = (your anon key from `.env` file)

**Optional:**
- `HF_API_KEY` = Your HuggingFace API key (for text rewriting feature)

### 4. Deploy

Click "Deploy" and wait for the build to complete (usually 2-3 minutes).

### 5. Access Your Application

Once deployed, your app will be available at:
```
https://your-project-name.vercel.app
```

## Vercel Configuration Explained

The `vercel.json` file configures:

1. **Python Backend**: Deployed as serverless functions at `/api/*` routes
2. **React Frontend**: Built with Vite and served as static files
3. **Routing**: All `/api/*` requests go to Flask, everything else goes to React

## Database

The Supabase database is already set up with:
- ✅ Users table with authentication
- ✅ Moderated posts table
- ✅ Negative posts table
- ✅ Sensitive posts table
- ✅ Row Level Security (RLS) enabled
- ✅ Proper indexes for performance

## Troubleshooting

### Build Fails

If the build fails, check:
1. All environment variables are set correctly
2. Python dependencies in `backend/requirements.txt` are valid
3. Node dependencies in `package.json` are installed

### API Not Working

If API calls fail:
1. Check that routes start with `/api/` in the frontend
2. Verify environment variables are set in Vercel
3. Check Vercel function logs for errors

### Database Connection Issues

If database queries fail:
1. Verify Supabase URL and keys are correct
2. Check that RLS policies allow the operations
3. Verify tables exist in Supabase dashboard

## Performance Optimization

For production use, consider:

1. **Enable Caching**: Add caching headers for static assets
2. **CDN**: Vercel automatically uses Edge Network
3. **Database Pooling**: For high traffic, consider connection pooling
4. **Code Splitting**: Implement dynamic imports to reduce bundle size

## Monitoring

Monitor your application:

1. **Vercel Analytics**: Built-in analytics available in dashboard
2. **Supabase Logs**: Check database logs in Supabase dashboard
3. **Function Logs**: View serverless function logs in Vercel

## Cost

With current configuration:
- Vercel Free Tier: Sufficient for moderate traffic
- Supabase Free Tier: 500MB database, 2GB file storage
- HuggingFace API: Free tier available

## Support

For issues:
1. Check Vercel documentation: https://vercel.com/docs
2. Check Supabase documentation: https://supabase.com/docs
3. Review application logs in both platforms

## Next Steps After Deployment

1. Test all features:
   - User registration
   - User login
   - Post submission
   - Sentiment analysis
   - Analytics dashboard

2. Share your deployment URL and start using the platform!

3. Consider adding:
   - Email verification
   - Password hashing (bcrypt)
   - Rate limiting
   - Admin dashboard
   - More ML models for better detection
