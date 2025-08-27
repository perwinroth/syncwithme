# 🤖 AI Features Setup & Testing Guide

## Quick Setup (5 minutes)

### 1. Get OpenAI API Key
1. Go to [https://platform.openai.com/api-keys](https://platform.openai.com/api-keys)
2. Create a new API key
3. Copy the key (starts with `sk-`)

### 2. Add to Environment Variables
1. Copy `.env.local.example` to `.env.local`
2. Add your OpenAI API key:
   ```
   OPENAI_API_KEY=sk-your-actual-api-key-here
   ```

### 3. Test the AI Features
1. Run `npm run dev`
2. Login to your app
3. Navigate to **"AI Test Lab"** in the sidebar
4. Click **"Extract Information"** to see AI in action!

## 🧪 What You Can Test Right Now

### **Information Extraction**
The AI reads sample messages like:
- "I'd love to visit some museums in Paris"
- "We should go to the Louvre and maybe Musée d'Orsay" 
- "Our budget is around $200 per person"

And extracts structured data:
- **Locations**: "Paris", "Louvre", "Musée d'Orsay"
- **Activities**: "museums", "sightseeing"
- **Budget**: "$200 per person"
- **Preferences**: "morning activities", "French cuisine"

### **Smart Recommendations**
Based on extractions, AI suggests:
- Specific restaurants matching cuisine preferences
- Activities that fit the budget and schedule
- Transportation options
- Hidden gems and local favorites

### **Complete Itinerary Generation**
AI creates day-by-day itineraries with:
- ⏰ Optimized timing (considering travel time)
- 💰 Budget breakdown per activity
- 📍 Geographic clustering of activities
- 🎯 Personalized to group preferences

## 🔥 Live Demo Flow

1. **Default Test Data**: Pre-loaded with realistic travel chat messages
2. **Modify Messages**: Edit the sample messages to test different scenarios
3. **Adjust Trip Context**: Change destination, dates, budget, group size
4. **Extract Information**: AI analyzes messages and identifies key info
5. **View Recommendations**: See personalized suggestions with confidence scores
6. **Generate Itinerary**: Create a complete day-by-day travel plan

## 🎯 Test Scenarios

### Scenario 1: Paris Museums
```
"I'd love to visit some museums in Paris"
"We should go to the Louvre and maybe Musée d'Orsay"
"I prefer morning activities, maybe around 10am"
```

### Scenario 2: Tokyo Food Adventure
```
"We want to try authentic ramen in Tokyo"
"Looking for the best sushi places in Shibuya"
"Budget is about $100 per day for food"
```

### Scenario 3: Adventure Trip
```
"Planning a hiking trip to Colorado"
"We love outdoor activities and camping"
"Looking for trails with mountain views"
```

## 🤖 AI Features Available

### ✅ **Working Now**
- **Information Extraction**: Locations, activities, preferences, dates, budget
- **Confidence Scoring**: 0-100% accuracy ratings
- **Smart Recommendations**: Personalized suggestions
- **Complete Itinerary Generation**: Day-by-day planning
- **Cost Estimation**: Budget breakdown
- **Context Awareness**: Considers group size, destination, dates

### 🚧 **Coming Next**
- **Real-time Chat Integration**: AI monitors live conversations
- **Suggestion Acceptance**: Accept/reject AI recommendations
- **Itinerary Editing**: Modify AI-generated plans
- **Advanced Agents**: Restaurant, activity, accommodation specialists

## 💡 How It Works

### 1. **Natural Language Processing**
AI reads casual conversation and understands:
- Intent ("I'd love to visit...")
- Preferences ("prefer morning activities...")
- Constraints ("budget is around $200...")

### 2. **Structured Extraction**
Converts chat into structured data:
```json
{
  "type": "activity",
  "data": {
    "name": "museums",
    "locations": ["Louvre", "Musée d'Orsay"],
    "timePreference": "morning"
  },
  "confidence": 0.92
}
```

### 3. **Smart Recommendations**
Uses extracted data to suggest:
- Relevant activities matching interests
- Restaurants fitting cuisine preferences  
- Transportation options within budget
- Optimal timing and routing

### 4. **Itinerary Optimization**
Creates realistic schedules considering:
- Geographic proximity of activities
- Opening hours and availability
- Travel time between locations
- Budget distribution across days

## 🎊 Ready to Test!

1. Set up your OpenAI API key
2. Navigate to the **AI Test Lab**
3. Watch the magic happen! ✨

The AI features are fully functional and ready to demonstrate the future of collaborative trip planning powered by artificial intelligence.

## 💰 Cost Estimate

Testing costs approximately:
- **Extraction**: ~$0.01 per test
- **Recommendations**: ~$0.02 per test  
- **Itinerary Generation**: ~$0.05 per test

Perfect for development and demonstration!