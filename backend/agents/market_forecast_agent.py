"""
💰 MARKET FORECAST AGENT
Predicts market prices for crops (Mandi + e-NAM integration)
"""
from typing import Dict, Any, List
from datetime import datetime, timedelta
import random

class MarketForecastAgent:
    def __init__(self):
        self.name = "Market Forecast Agent"
        
        # Base prices (INR per quintal)
        self.base_prices = {
            "wheat": 2050,
            "rice": 2200,
            "corn": 1800,
            "cotton": 5500,
            "sugarcane": 285,
            "potato": 1200,
            "onion": 1500
        }
    
    def forecast_prices(self, crop: str, days_ahead: int = 30) -> Dict[str, Any]:
        """
        Forecast crop prices for next n days
        In production: Use time series ML models (ARIMA, LSTM)
        """
        
        result = {
            "agent": self.name,
            "timestamp": datetime.now().isoformat(),
            "crop": crop,
            "current_price": 0,
            "forecast_days": days_ahead,
            "price_forecast": [],
            "trend": "stable",
            "best_selling_window": {},
            "recommendations": []
        }
        
        base_price = self.base_prices.get(crop, 1500)
        
        # Generate price forecast
        current_price = base_price * random.uniform(0.95, 1.05)
        result["current_price"] = round(current_price, 2)
        
        # Simulate price trend
        trend_direction = random.choice(["rising", "falling", "stable"])
        result["trend"] = trend_direction
        
        prices = []
        max_price = current_price
        max_price_date = None
        
        for day in range(days_ahead):
            future_date = datetime.now() + timedelta(days=day)
            
            # Price variation logic
            if trend_direction == "rising":
                daily_change = random.uniform(0.5, 2.0)
            elif trend_direction == "falling":
                daily_change = random.uniform(-2.0, -0.5)
            else:
                daily_change = random.uniform(-1.0, 1.0)
            
            current_price += daily_change
            current_price = max(base_price * 0.7, min(base_price * 1.5, current_price))
            
            prices.append({
                "date": future_date.strftime("%Y-%m-%d"),
                "price": round(current_price, 2),
                "change_percent": round((daily_change / current_price) * 100, 2)
            })
            
            if current_price > max_price:
                max_price = current_price
                max_price_date = future_date
        
        result["price_forecast"] = prices
        
        # Best selling window
        result["best_selling_window"] = {
            "date": max_price_date.strftime("%Y-%m-%d") if max_price_date else "N/A",
            "expected_price": round(max_price, 2),
            "potential_gain": round(((max_price - result["current_price"]) / result["current_price"]) * 100, 2)
        }
        
        # Generate recommendations
        if trend_direction == "rising":
            if result["best_selling_window"]["potential_gain"] > 10:
                result["recommendations"].append(f"📈 Price rising trend - consider holding for {(max_price_date - datetime.now()).days} days")
            else:
                result["recommendations"].append("📊 Moderate price increase expected - sell when ready")
        elif trend_direction == "falling":
            result["recommendations"].append("⚠️ Price falling trend - consider selling soon")
        else:
            result["recommendations"].append("➡️ Stable prices - sell as per harvest schedule")
        
        # Market insights
        result["market_insights"] = self._generate_market_insights(crop, trend_direction)
        
        return result
    
    def _generate_market_insights(self, crop: str, trend: str) -> Dict[str, Any]:
        """Generate market insights and factors"""
        
        insights = {
            "demand": random.choice(["high", "medium", "low"]),
            "supply": random.choice(["excess", "balanced", "shortage"]),
            "season_factor": "Peak harvest season" if random.random() > 0.5 else "Off-season",
            "export_demand": random.choice(["strong", "moderate", "weak"]),
            "price_factors": []
        }
        
        if insights["supply"] == "excess":
            insights["price_factors"].append("Oversupply may pressure prices")
        elif insights["supply"] == "shortage":
            insights["price_factors"].append("Supply shortage may boost prices")
        
        if insights["export_demand"] == "strong":
            insights["price_factors"].append("Strong export demand supports prices")
        
        return insights
