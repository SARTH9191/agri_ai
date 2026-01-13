import React, { useState, useEffect } from 'react';
import axios from 'axios';

function WeatherView({ apiUrl }) {
  const [weatherData, setWeatherData] = useState(null);
  const [forecast, setForecast] = useState(null);
  const [loading, setLoading] = useState(true);
  const [location, setLocation] = useState('Delhi');
  const [inputValue, setInputValue] = useState('Delhi');

  useEffect(() => {
    fetchWeatherData();
  }, []);

  const fetchWeatherData = async () => {
    try {
      setLoading(true);
      
      // Use the location state (not inputValue) for API calls
      const searchLocation = location || 'Delhi';
      
      // Fetch current weather
      const weatherResponse = await axios.get(`${apiUrl}/get_weather?location=${searchLocation}`);
      setWeatherData(weatherResponse.data);
      
      // Fetch forecast
      const forecastResponse = await axios.get(`${apiUrl}/get_forecast?location=${searchLocation}&hours=24`);
      setForecast(forecastResponse.data);
      
      setLoading(false);
    } catch (error) {
      console.error('Error fetching weather:', error);
      alert('Error fetching weather. Please check the location name and try again.');
      setLoading(false);
    }
  };

  const handleSearch = () => {
    if (inputValue.trim()) {
      setLocation(inputValue.trim());
      // Trigger fetch after state update
      setTimeout(() => fetchWeatherData(), 100);
    }
  };

  const handleKeyPress = (e) => {
    if (e.key === 'Enter') {
      handleSearch();
    }
  };

  if (loading) {
    return <div className="loading"><div className="spinner"></div></div>;
  }

  return (
    <div>
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '1.5rem', gap: '1rem', flexWrap: 'wrap' }}>
        <h2 style={{ fontSize: '1.75rem', margin: 0 }}>🌤️ Weather & Forecast</h2>
        <div style={{ display: 'flex', gap: '0.5rem', alignItems: 'center' }}>
          <div style={{ position: 'relative' }}>
            <span style={{ position: 'absolute', left: '12px', top: '50%', transform: 'translateY(-50%)', fontSize: '1.2rem' }}>📍</span>
            <input 
              type="text" 
              value={inputValue}
              onChange={(e) => setInputValue(e.target.value)}
              onKeyPress={handleKeyPress}
              placeholder="Enter location (e.g., Mumbai, Delhi)"
              disabled={loading}
              style={{ 
                padding: '0.5rem 1rem 0.5rem 2.5rem', 
                borderRadius: '8px', 
                border: '2px solid #e5e7eb',
                fontSize: '1rem',
                minWidth: '250px',
                opacity: loading ? 0.6 : 1,
                cursor: loading ? 'not-allowed' : 'text'
              }}
            />
          </div>
          <button 
            onClick={handleSearch}
            disabled={loading}
            style={{
              padding: '0.5rem 1.5rem',
              background: loading ? '#9ca3af' : '#3b82f6',
              color: 'white',
              border: 'none',
              borderRadius: '8px',
              cursor: loading ? 'not-allowed' : 'pointer',
              fontSize: '1rem',
              fontWeight: '600',
              display: 'flex',
              alignItems: 'center',
              gap: '0.5rem',
              transition: 'all 0.3s ease'
            }}
            onMouseEnter={(e) => {
              if (!loading) {
                e.target.style.background = '#2563eb';
                e.target.style.transform = 'translateY(-2px)';
              }
            }}
            onMouseLeave={(e) => {
              if (!loading) {
                e.target.style.background = '#3b82f6';
                e.target.style.transform = 'translateY(0)';
              }
            }}
          >
            {loading ? '⏳ Loading...' : '🔍 Search'}
          </button>
        </div>
      </div>

      {/* Current Location Display */}
      <div style={{ 
        marginBottom: '1rem', 
        padding: '0.75rem 1rem', 
        background: 'linear-gradient(135deg, #667eea 0%, #764ba2 100%)', 
        borderRadius: '8px',
        color: 'white',
        display: 'flex',
        alignItems: 'center',
        gap: '0.5rem',
        fontSize: '1rem',
        fontWeight: '600'
      }}>
        <span>📍</span>
        <span>Showing weather for: {location}</span>
      </div>

      {/* Current Weather */}
      <div className="dashboard-grid">
        <div className="card">
          <div className="card-header">
            <h3 className="card-title">🌡️ Current Weather</h3>
          </div>
          <div className="card-content">
            <div className="metric">
              <div className="metric-label">Temperature</div>
              <div className="metric-value">
                {weatherData?.current?.temperature || 0}
                <span className="metric-unit">°C</span>
              </div>
            </div>
            <div style={{ marginTop: '1rem' }}>
              <div style={{ display: 'flex', justifyContent: 'space-between', marginBottom: '0.5rem' }}>
                <span>Humidity:</span>
                <span>{weatherData?.current?.humidity || 0}%</span>
              </div>
              <div style={{ display: 'flex', justifyContent: 'space-between', marginBottom: '0.5rem' }}>
                <span>Wind Speed:</span>
                <span>{weatherData?.current?.wind_speed || 0} km/h</span>
              </div>
              <div style={{ display: 'flex', justifyContent: 'space-between' }}>
                <span>Conditions:</span>
                <span>{weatherData?.current?.conditions || 'N/A'}</span>
              </div>
            </div>
          </div>
        </div>

        <div className="card">
          <div className="card-header">
            <h3 className="card-title">📊 Forecast Summary</h3>
          </div>
          <div className="card-content">
            <div style={{ marginBottom: '1rem' }}>
              <div style={{ display: 'flex', justifyContent: 'space-between', marginBottom: '0.5rem' }}>
                <span>Avg Temperature:</span>
                <span>{forecast?.summary?.avg_temperature || 0}°C</span>
              </div>
              <div style={{ display: 'flex', justifyContent: 'space-between', marginBottom: '0.5rem' }}>
                <span>Max Temperature:</span>
                <span>{forecast?.summary?.max_temperature || 0}°C</span>
              </div>
              <div style={{ display: 'flex', justifyContent: 'space-between', marginBottom: '0.5rem' }}>
                <span>Rain Probability:</span>
                <span>{forecast?.summary?.max_rain_probability || 0}%</span>
              </div>
            </div>
            <div className={`status-badge ${forecast?.summary?.rain_expected ? 'status-critical' : 'status-good'}`}>
              {forecast?.summary?.rain_expected ? '🌧️ Rain Expected' : '☀️ Clear'}
            </div>
          </div>
        </div>

        <div className="card">
          <div className="card-header">
            <h3 className="card-title">⚠️ Weather Risk</h3>
          </div>
          <div className="card-content">
            <div className="metric">
              <div className="metric-label">Risk Level</div>
              <div className={`status-badge status-${forecast?.risk_score?.level || 'good'}`}>
                {forecast?.risk_score?.level?.toUpperCase() || 'LOW'}
              </div>
            </div>
            <div style={{ marginTop: '1rem' }}>
              <strong>Risk Factors:</strong>
              <ul style={{ marginTop: '0.5rem', paddingLeft: '1.5rem' }}>
                {forecast?.risk_score?.factors?.length > 0 ? (
                  forecast.risk_score.factors.map((factor, index) => (
                    <li key={index}>{factor}</li>
                  ))
                ) : (
                  <li>No significant risks</li>
                )}
              </ul>
            </div>
          </div>
        </div>
      </div>

      {/* Recommendations */}
      <div className="card" style={{ marginTop: '1.5rem' }}>
        <div className="card-header">
          <h3 className="card-title">💡 Recommendations</h3>
        </div>
        <div className="card-content">
          <ul className="recommendations">
            {forecast?.recommendations?.map((rec, index) => (
              <li key={index} className="recommendation-item">
                {rec}
              </li>
            ))}
          </ul>
        </div>
      </div>

      {/* Hourly Forecast */}
      <div className="card" style={{ marginTop: '1.5rem' }}>
        <div className="card-header">
          <h3 className="card-title">📅 24-Hour Forecast</h3>
        </div>
        <div className="card-content">
          <div style={{ overflowX: 'auto' }}>
            <table style={{ width: '100%', borderCollapse: 'collapse' }}>
              <thead>
                <tr style={{ borderBottom: '2px solid #e5e7eb' }}>
                  <th style={{ padding: '0.75rem', textAlign: 'left' }}>Time</th>
                  <th style={{ padding: '0.75rem', textAlign: 'left' }}>Temp (°C)</th>
                  <th style={{ padding: '0.75rem', textAlign: 'left' }}>Rain %</th>
                  <th style={{ padding: '0.75rem', textAlign: 'left' }}>Conditions</th>
                </tr>
              </thead>
              <tbody>
                {forecast?.hourly_forecast?.slice(0, 12).map((hour, index) => (
                  <tr key={index} style={{ borderBottom: '1px solid #f3f4f6' }}>
                    <td style={{ padding: '0.75rem' }}>
                      {new Date(hour.time).toLocaleTimeString('en-US', { hour: '2-digit', minute: '2-digit' })}
                    </td>
                    <td style={{ padding: '0.75rem' }}>{hour.temperature}</td>
                    <td style={{ padding: '0.75rem' }}>{hour.rain_probability}%</td>
                    <td style={{ padding: '0.75rem' }}>{hour.conditions}</td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </div>
      </div>
    </div>
  );
}

export default WeatherView;
