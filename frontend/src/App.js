import React, { useState, useEffect } from 'react';
import './App.css';
import Login from './components/Login';
import Dashboard from './components/Dashboard';
import WeatherView from './components/WeatherView';
import MarketView from './components/MarketView';
import BlockchainView from './components/BlockchainViewEnhanced';
import VoiceAssistant from './components/VoiceAssistant';
import CropsManager from './components/CropsManager';
import ActionsLog from './components/ActionsLog';
import axios from 'axios';

const API_BASE_URL = 'http://localhost:8000';

function App() {
  const [farmer, setFarmer] = useState(null);
  const [activeTab, setActiveTab] = useState('dashboard');
  const [farmId, setFarmId] = useState('FARM001');
  const [loading, setLoading] = useState(false);

  // Check if farmer is already logged in
  useEffect(() => {
    const storedFarmer = localStorage.getItem('farmer');
    if (storedFarmer) {
      setFarmer(JSON.parse(storedFarmer));
    }
  }, []);

  const handleLogin = (farmerData) => {
    setFarmer(farmerData);
    setFarmId(farmerData.farmerId);
  };

  const handleLogout = () => {
    localStorage.removeItem('farmer');
    setFarmer(null);
    setActiveTab('dashboard');
  };

  // Initialize sensor data on load
  useEffect(() => {
    if (farmer) {
      initializeSensors();
    }
  }, [farmer]);

  const initializeSensors = async () => {
    try {
      await axios.post(`${API_BASE_URL}/simulate_sensors`, {
        farm_id: farmId,
        duration_minutes: 10
      });
    } catch (error) {
      console.error('Error initializing sensors:', error);
    }
  };

  const handleRunAgents = async () => {
    setLoading(true);
    try {
      await axios.post(`${API_BASE_URL}/run_agents?farm_id=${farmId}`);
      alert('✅ All AI agents executed successfully! Check the dashboard for recommendations.');
    } catch (error) {
      alert('❌ Error running agents: ' + error.message);
    } finally {
      setLoading(false);
    }
  };

  // Show login page if not authenticated
  if (!farmer) {
    return <Login onLogin={handleLogin} />;
  }

  return (
    <div className="app">
      {/* Header */}
      <header className="header">
        <div>
          <h1>🌾 Smart Farming AI System</h1>
          <p>Welcome, {farmer.name} | Farm ID: {farmId}</p>
        </div>
        <button 
          onClick={handleLogout}
          style={{
            padding: '0.5rem 1.5rem',
            background: '#ef4444',
            color: 'white',
            border: 'none',
            borderRadius: '0.5rem',
            cursor: 'pointer',
            fontWeight: '600',
            fontSize: '0.9rem',
            display: 'flex',
            alignItems: 'center',
            gap: '0.5rem',
            transition: 'all 0.3s ease'
          }}
          onMouseEnter={(e) => e.target.style.background = '#dc2626'}
          onMouseLeave={(e) => e.target.style.background = '#ef4444'}
        >
          🚪 Logout
        </button>
      </header>

      {/* Navigation */}
      <nav className="nav">
        <button 
          className={`nav-btn ${activeTab === 'dashboard' ? 'active' : ''}`}
          onClick={() => setActiveTab('dashboard')}
        >
          📊 Dashboard
        </button>
        <button 
          className={`nav-btn ${activeTab === 'crops' ? 'active' : ''}`}
          onClick={() => setActiveTab('crops')}
        >
          🌾 Crops
        </button>
        <button 
          className={`nav-btn ${activeTab === 'actions' ? 'active' : ''}`}
          onClick={() => setActiveTab('actions')}
        >
          📝 Actions Log
        </button>
        <button 
          className={`nav-btn ${activeTab === 'weather' ? 'active' : ''}`}
          onClick={() => setActiveTab('weather')}
        >
          🌤️ Weather
        </button>
        <button 
          className={`nav-btn ${activeTab === 'market' ? 'active' : ''}`}
          onClick={() => setActiveTab('market')}
        >
          💰 Market
        </button>
        <button 
          className={`nav-btn ${activeTab === 'blockchain' ? 'active' : ''}`}
          onClick={() => setActiveTab('blockchain')}
        >
          🌟 Green Tokens
        </button>
        <button 
          className="nav-btn"
          onClick={handleRunAgents}
          disabled={loading}
          style={{
            background: loading ? '#9ca3af' : '#f3f4f6',
            cursor: loading ? 'not-allowed' : 'pointer',
            opacity: loading ? 0.7 : 1
          }}
        >
          {loading ? '⏳ Running...' : '🤖 Run All Agents'}
        </button>
      </nav>

      {/* Main Content */}
      <div className="container">
        {activeTab === 'dashboard' && <Dashboard farmId={farmId} apiUrl={API_BASE_URL} />}
        {activeTab === 'crops' && <CropsManager />}
        {activeTab === 'actions' && <ActionsLog />}
        {activeTab === 'weather' && <WeatherView apiUrl={API_BASE_URL} />}
        {activeTab === 'market' && <MarketView apiUrl={API_BASE_URL} />}
        {activeTab === 'blockchain' && <BlockchainView apiUrl={API_BASE_URL} farmId={farmId} />}
      </div>

      {/* Voice Assistant */}
      <VoiceAssistant apiUrl={API_BASE_URL} />
    </div>
  );
}

export default App;
