import React, { useState, useEffect } from 'react';
import axios from 'axios';

function MarketView({ apiUrl }) {
  const [marketData, setMarketData] = useState(null);
  const [loading, setLoading] = useState(true);
  const [crop, setCrop] = useState('wheat');

  useEffect(() => {
    fetchMarketData();
  }, [crop]);

  const fetchMarketData = async () => {
    try {
      setLoading(true);
      const response = await axios.get(`${apiUrl}/get_market_forecast?crop=${crop}`);
      setMarketData(response.data);
      setLoading(false);
    } catch (error) {
      console.error('Error fetching market data:', error);
      setLoading(false);
    }
  };

  if (loading) {
    return <div className="loading"><div className="spinner"></div></div>;
  }

  return (
    <div>
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '1.5rem' }}>
        <h2 style={{ fontSize: '1.75rem' }}>💰 Market Prices & Forecast</h2>
        <select 
          value={crop}
          onChange={(e) => setCrop(e.target.value)}
          style={{ padding: '0.5rem 1rem', borderRadius: '8px', border: '2px solid #e5e7eb', fontSize: '1rem' }}
        >
          <option value="wheat">🌾 Wheat</option>
          <option value="rice">🌾 Rice</option>
          <option value="corn">🌽 Corn</option>
          <option value="cotton">☁️ Cotton</option>
          <option value="potato">🥔 Potato</option>
          <option value="onion">🧅 Onion</option>
        </select>
      </div>

      {/* Price Overview */}
      <div className="dashboard-grid">
        <div className="card">
          <div className="card-header">
            <h3 className="card-title">💵 Current Price</h3>
          </div>
          <div className="card-content">
            <div className="metric">
              <div className="metric-value">
                ₹{marketData?.current_price?.toFixed(2) || 0}
                <span className="metric-unit">/quintal</span>
              </div>
            </div>
            <div className={`status-badge status-${marketData?.trend === 'rising' ? 'good' : marketData?.trend === 'falling' ? 'critical' : 'fair'}`} style={{ marginTop: '1rem' }}>
              {marketData?.trend === 'rising' ? '📈 Rising' : marketData?.trend === 'falling' ? '📉 Falling' : '➡️ Stable'}
            </div>
          </div>
        </div>

        <div className="card">
          <div className="card-header">
            <h3 className="card-title">🎯 Best Selling Window</h3>
          </div>
          <div className="card-content">
            <div style={{ marginBottom: '1rem' }}>
              <div className="metric-label">Optimal Date</div>
              <div style={{ fontSize: '1.25rem', fontWeight: '600', color: '#16a34a' }}>
                {marketData?.best_selling_window?.date || 'N/A'}
              </div>
            </div>
            <div style={{ marginBottom: '0.5rem' }}>
              <strong>Expected Price:</strong>
              <span style={{ float: 'right' }}>₹{marketData?.best_selling_window?.expected_price || 0}</span>
            </div>
            <div>
              <strong>Potential Gain:</strong>
              <span style={{ float: 'right', color: '#16a34a', fontWeight: '600' }}>
                +{marketData?.best_selling_window?.potential_gain || 0}%
              </span>
            </div>
          </div>
        </div>

        <div className="card">
          <div className="card-header">
            <h3 className="card-title">📊 Market Insights</h3>
          </div>
          <div className="card-content">
            <div style={{ marginBottom: '0.5rem' }}>
              <strong>Demand:</strong>
              <span style={{ float: 'right' }}>{marketData?.market_insights?.demand || 'N/A'}</span>
            </div>
            <div style={{ marginBottom: '0.5rem' }}>
              <strong>Supply:</strong>
              <span style={{ float: 'right' }}>{marketData?.market_insights?.supply || 'N/A'}</span>
            </div>
            <div style={{ marginBottom: '0.5rem' }}>
              <strong>Export Demand:</strong>
              <span style={{ float: 'right' }}>{marketData?.market_insights?.export_demand || 'N/A'}</span>
            </div>
            <div>
              <strong>Season:</strong>
              <span style={{ float: 'right', fontSize: '0.875rem' }}>
                {marketData?.market_insights?.season_factor || 'N/A'}
              </span>
            </div>
          </div>
        </div>
      </div>

      {/* Price Forecast Chart */}
      <div className="card" style={{ marginTop: '1.5rem' }}>
        <div className="card-header">
          <h3 className="card-title">📈 30-Day Price Forecast</h3>
        </div>
        <div className="card-content">
          <div style={{ overflowX: 'auto' }}>
            <table style={{ width: '100%', borderCollapse: 'collapse' }}>
              <thead>
                <tr style={{ borderBottom: '2px solid #e5e7eb' }}>
                  <th style={{ padding: '0.75rem', textAlign: 'left' }}>Date</th>
                  <th style={{ padding: '0.75rem', textAlign: 'right' }}>Price (₹)</th>
                  <th style={{ padding: '0.75rem', textAlign: 'right' }}>Change %</th>
                </tr>
              </thead>
              <tbody>
                {marketData?.price_forecast?.slice(0, 15).map((forecast, index) => (
                  <tr key={index} style={{ borderBottom: '1px solid #f3f4f6' }}>
                    <td style={{ padding: '0.75rem' }}>{forecast.date}</td>
                    <td style={{ padding: '0.75rem', textAlign: 'right' }}>₹{forecast.price}</td>
                    <td style={{ 
                      padding: '0.75rem', 
                      textAlign: 'right',
                      color: forecast.change_percent > 0 ? '#16a34a' : forecast.change_percent < 0 ? '#dc2626' : '#6b7280',
                      fontWeight: '600'
                    }}>
                      {forecast.change_percent > 0 ? '+' : ''}{forecast.change_percent}%
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </div>
      </div>

      {/* Recommendations */}
      <div className="card" style={{ marginTop: '1.5rem' }}>
        <div className="card-header">
          <h3 className="card-title">💡 Market Recommendations</h3>
        </div>
        <div className="card-content">
          <ul className="recommendations">
            {marketData?.recommendations?.map((rec, index) => (
              <li key={index} className="recommendation-item">
                {rec}
              </li>
            ))}
          </ul>
        </div>
      </div>

      {/* Price Factors */}
      <div className="card" style={{ marginTop: '1.5rem' }}>
        <div className="card-header">
          <h3 className="card-title">🔍 Price Influencing Factors</h3>
        </div>
        <div className="card-content">
          <ul style={{ paddingLeft: '1.5rem' }}>
            {marketData?.market_insights?.price_factors?.map((factor, index) => (
              <li key={index} style={{ marginBottom: '0.5rem' }}>{factor}</li>
            ))}
          </ul>
        </div>
      </div>
    </div>
  );
}

export default MarketView;
