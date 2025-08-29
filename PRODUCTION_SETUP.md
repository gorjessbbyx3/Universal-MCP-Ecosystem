
# Production Setup Instructions

## Prerequisites
1. Set up production database (PostgreSQL)
2. Set up production Redis instance
3. Configure AWS production environment
4. Set up monitoring services (New Relic, BetterStack)

## Environment Variables
Copy `.env.production` and update with your production values:

### Critical Security Variables
- `JWT_SECRET`: Use a 64+ character random string
- `ENCRYPTION_KEY`: Use a 32-character random string
- `WEBHOOK_SECRET`: Use a random string for webhook verification

### External Service Keys
- Update all API keys with production versions
- Ensure AWS IAM roles have minimal required permissions
- Configure CORS for your production domains

### Database
- Use connection pooling for production database
- Enable SSL/TLS for database connections
- Set up automated backups

## Deployment Steps
1. Run production build: `npm run build`
2. Set environment variables in Replit Secrets
3. Deploy using Replit Deployments
4. Configure custom domain
5. Set up monitoring and alerts

## Security Checklist
- [ ] All secrets are in Replit Secrets (not in files)
- [ ] CORS is configured for production domains only
- [ ] Rate limiting is enabled
- [ ] Security headers are configured
- [ ] Database connections use SSL
- [ ] Monitoring and alerting is set up

## Performance Optimization
- [ ] Enable compression
- [ ] Configure CDN for static assets
- [ ] Set up database connection pooling
- [ ] Enable caching where appropriate
- [ ] Monitor and optimize slow queries
