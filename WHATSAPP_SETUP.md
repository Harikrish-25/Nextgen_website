# WhatsApp Integration Guide

## Method 1: WhatsApp Web URL (Immediate - No Setup Required)

The system will generate clickable URLs like this:
```
https://wa.me/7904544829?text=Your%20order%20message%20here
```

When an order is placed, check the backend logs for these URLs and click them to send messages directly.

## Method 2: Set up WhatsApp Business API (Recommended for Production)

1. **Create Facebook Business Account**: Go to https://business.facebook.com/
2. **Set up WhatsApp Business API**: https://developers.facebook.com/docs/whatsapp/
3. **Get Access Token**: From your WhatsApp Business API dashboard
4. **Update .env file**:
   ```
   WHATSAPP_API_TOKEN=your_actual_token_here
   WHATSAPP_PHONE_NUMBER=your_business_phone_number
   ```

## Method 3: Use CallMeBot (Free Alternative)

1. **Activate CallMeBot**:
   - Send "I allow callmebot to send me messages" to +34 621 21 64 60
   - You'll receive an API key

2. **Update the service**:
   - Replace "your_api_key_here" in the code with your actual API key

## Method 4: Use Twilio WhatsApp API

1. **Sign up for Twilio**: https://www.twilio.com/
2. **Set up WhatsApp Sandbox**: https://console.twilio.com/
3. **Update the service** to use Twilio endpoints

## Current Setup

- Admin WhatsApp: **7904544829**
- The system will log WhatsApp URLs in the console
- Click these URLs to send messages manually
- All order notifications will be formatted and ready to send

## Testing

1. Place an order on the website
2. Check the backend terminal for WhatsApp URLs
3. Click the URL to open WhatsApp with pre-filled message
4. Send the message to complete the notification
