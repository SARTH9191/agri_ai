"""
🌤️ WEATHER FORECAST AGENT
Predicts weather patterns for irrigation and farming decisions
"""
import random
from datetime import datetime, timedelta
from typing import Dict, Any, List

class WeatherForecastAgent:
    def __init__(self):
        self.name = "Weather Forecast Agent"
    
    def predict_weather(self, location: str, hours: int = 24) -> Dict[str, Any]:
        """
        Generate weather forecast
        In production, use weather API or ML model
        """
        
        forecast_data = {
            "agent": self.name,
            "location": location,
            "timestamp": datetime.now().isoformat(),
            "forecast_hours": hours,
            "hourly_forecast": [],
            "summary": {},
            "recommendations": []
        }
        
        # Generate hourly forecast
        base_temp = random.uniform(22, 32)
        rain_chance_base = random.uniform(10, 80)
        
        for hour in range(min(hours, 48)):
            future_time = datetime.now() + timedelta(hours=hour)
            
            # Temperature variation (cooler at night)
            temp_variation = -5 if 22 <= future_time.hour <= 6 else 0
            
            hourly = {
                "time": future_time.isoformat(),
                "hour": hour,
                "temperature": round(base_temp + temp_variation + random.uniform(-2, 2), 1),
                "humidity": round(random.uniform(50, 85), 1),
                "rain_probability": round(max(0, min(100, rain_chance_base + random.uniform(-15, 15))), 1),
                "wind_speed": round(random.uniform(8, 20), 1),
                "conditions": random.choice(["Clear", "Partly Cloudy", "Cloudy", "Light Rain"])
            }
            
            forecast_data["hourly_forecast"].append(hourly)
        
        # Calculate summary statistics
        temps = [h["temperature"] for h in forecast_data["hourly_forecast"]]
        rain_probs = [h["rain_probability"] for h in forecast_data["hourly_forecast"]]
        
        forecast_data["summary"] = {
            "avg_temperature": round(sum(temps) / len(temps), 1),
            "max_temperature": round(max(temps), 1),
            "min_temperature": round(min(temps), 1),
            "avg_rain_probability": round(sum(rain_probs) / len(rain_probs), 1),
            "max_rain_probability": round(max(rain_probs), 1),
            "rain_expected": max(rain_probs) > 60
        }
        
        # Generate recommendations
        forecast_data["recommendations"] = self._generate_recommendations(forecast_data["summary"])
        
        # Risk scoring
        forecast_data["risk_score"] = self._calculate_weather_risk(forecast_data["summary"])
        
        return forecast_data
    
    def _generate_recommendations(self, summary: Dict) -> List[str]:
        """Generate farming recommendations based on forecast"""
        recommendations = []
        
        if summary["rain_expected"]:
            recommendations.append("⛈️ Rain expected - postpone irrigation and fertilizer application")
            recommendations.append("🌾 Prepare drainage systems")
        else:
            recommendations.append("☀️ No significant rain - plan irrigation schedule")
        
        if summary["max_temperature"] > 35:
            recommendations.append("🌡️ Heat wave warning - increase irrigation frequency")
        
        if summary["avg_rain_probability"] < 20:
            recommendations.append("🏜️ Dry spell predicted - ensure adequate water reserves")
        
        return recommendations
    
    def _calculate_weather_risk(self, summary: Dict) -> Dict[str, Any]:
        """Calculate weather-related risks"""
        risk_score = 0
        risk_factors = []
        
        # High temperature risk
        if summary["max_temperature"] > 38:
            risk_score += 30
            risk_factors.append("extreme_heat")
        
        # Heavy rain risk
        if summary["max_rain_probability"] > 80:
            risk_score += 25
            risk_factors.append("heavy_rain")
        
        # Drought risk
        if summary["avg_rain_probability"] < 10:
            risk_score += 20
            risk_factors.append("drought")
        
        risk_level = "low"
        if risk_score > 50:
            risk_level = "high"
        elif risk_score > 25:
            risk_level = "medium"
        
        return {
            "score": risk_score,
            "level": risk_level,
            "factors": risk_factors
        }
