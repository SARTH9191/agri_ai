# 🧪 Quick Test Script for Crops & Actions Log

Write-Host "🧪 Testing Crops & Actions Log Endpoints" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

# Check if backend is running
Write-Host "1️⃣ Checking if backend is running..." -ForegroundColor Yellow
try {
    $health = Invoke-RestMethod -Uri "http://localhost:8000/" -Method GET -TimeoutSec 3
    Write-Host "✅ Backend is running!" -ForegroundColor Green
} catch {
    Write-Host "❌ Backend is not running!" -ForegroundColor Red
    Write-Host "   Please start backend first:" -ForegroundColor Red
    Write-Host "   cd backend" -ForegroundColor White
    Write-Host "   ..\venv\Scripts\python.exe -m uvicorn main:app --reload`n" -ForegroundColor White
    exit
}

Write-Host "`n========================================`n" -ForegroundColor Cyan

# Test 1: Add Wheat Crop
Write-Host "2️⃣ Adding wheat crop..." -ForegroundColor Yellow
$wheat = @{
    farm_id = "FARM001"
    crop_type = "wheat"
    planted_date = "2025-11-01"
    expected_harvest_date = "2026-04-15"
    area_hectares = 5.5
    status = "growing"
} | ConvertTo-Json

try {
    $result = Invoke-RestMethod -Uri "http://localhost:8000/crops" -Method POST -Body $wheat -ContentType "application/json"
    Write-Host "✅ Wheat crop added successfully!" -ForegroundColor Green
    Write-Host "   Crop ID: $($result.crop_id)" -ForegroundColor White
    $wheatId = $result.crop_id
} catch {
    Write-Host "❌ Error adding wheat: $_" -ForegroundColor Red
}

Write-Host ""

# Test 2: Add Rice Crop
Write-Host "3️⃣ Adding rice crop..." -ForegroundColor Yellow
$rice = @{
    farm_id = "FARM001"
    crop_type = "rice"
    planted_date = "2025-10-15"
    expected_harvest_date = "2026-03-01"
    area_hectares = 3.2
    status = "growing"
} | ConvertTo-Json

try {
    $result = Invoke-RestMethod -Uri "http://localhost:8000/crops" -Method POST -Body $rice -ContentType "application/json"
    Write-Host "✅ Rice crop added successfully!" -ForegroundColor Green
    Write-Host "   Crop ID: $($result.crop_id)" -ForegroundColor White
} catch {
    Write-Host "❌ Error adding rice: $_" -ForegroundColor Red
}

Write-Host ""

# Test 3: Add Tomatoes (Ready for harvest)
Write-Host "4️⃣ Adding tomatoes crop (ready for harvest)..." -ForegroundColor Yellow
$tomatoes = @{
    farm_id = "FARM001"
    crop_type = "tomatoes"
    planted_date = "2025-09-01"
    expected_harvest_date = "2025-12-15"
    area_hectares = 1.8
    status = "ready"
} | ConvertTo-Json

try {
    $result = Invoke-RestMethod -Uri "http://localhost:8000/crops" -Method POST -Body $tomatoes -ContentType "application/json"
    Write-Host "✅ Tomatoes crop added successfully!" -ForegroundColor Green
    Write-Host "   Crop ID: $($result.crop_id)" -ForegroundColor White
} catch {
    Write-Host "❌ Error adding tomatoes: $_" -ForegroundColor Red
}

Write-Host "`n========================================`n" -ForegroundColor Cyan

# Test 4: Get All Crops
Write-Host "5️⃣ Fetching all crops..." -ForegroundColor Yellow
try {
    $crops = Invoke-RestMethod -Uri "http://localhost:8000/crops?farm_id=FARM001" -Method GET
    Write-Host "✅ Retrieved $($crops.count) crops:" -ForegroundColor Green
    foreach ($crop in $crops.crops) {
        Write-Host "   📦 $($crop.crop_type) - $($crop.status) - $($crop.area_hectares) hectares" -ForegroundColor White
    }
} catch {
    Write-Host "❌ Error fetching crops: $_" -ForegroundColor Red
}

Write-Host "`n========================================`n" -ForegroundColor Cyan

# Test 5: Log Drip Irrigation Action
Write-Host "6️⃣ Logging drip irrigation action..." -ForegroundColor Yellow
$action1 = @{
    farm_id = "FARM001"
    action_type = "irrigation"
    action_details = "Installed drip irrigation system in wheat field - saves 40% water"
    green_tokens = 20
} | ConvertTo-Json

try {
    $result = Invoke-RestMethod -Uri "http://localhost:8000/actions_log" -Method POST -Body $action1 -ContentType "application/json"
    Write-Host "✅ Action logged successfully!" -ForegroundColor Green
    Write-Host "   Earned: $($result.green_tokens_earned) green tokens 🌟" -ForegroundColor White
} catch {
    Write-Host "❌ Error logging action: $_" -ForegroundColor Red
}

Write-Host ""

# Test 6: Log Organic Fertilizer Action
Write-Host "7️⃣ Logging organic fertilizer action..." -ForegroundColor Yellow
$action2 = @{
    farm_id = "FARM001"
    action_type = "fertilization"
    action_details = "Applied 500kg organic compost to rice paddy"
    green_tokens = 15
} | ConvertTo-Json

try {
    $result = Invoke-RestMethod -Uri "http://localhost:8000/actions_log" -Method POST -Body $action2 -ContentType "application/json"
    Write-Host "✅ Action logged successfully!" -ForegroundColor Green
    Write-Host "   Earned: $($result.green_tokens_earned) green tokens 🌟" -ForegroundColor White
} catch {
    Write-Host "❌ Error logging action: $_" -ForegroundColor Red
}

Write-Host ""

# Test 7: Log Solar Pump Action
Write-Host "8️⃣ Logging solar pump action..." -ForegroundColor Yellow
$action3 = @{
    farm_id = "FARM001"
    action_type = "eco_action"
    action_details = "Used solar-powered pump for irrigation - zero carbon emissions"
    green_tokens = 25
} | ConvertTo-Json

try {
    $result = Invoke-RestMethod -Uri "http://localhost:8000/actions_log" -Method POST -Body $action3 -ContentType "application/json"
    Write-Host "✅ Action logged successfully!" -ForegroundColor Green
    Write-Host "   Earned: $($result.green_tokens_earned) green tokens 🌟" -ForegroundColor White
} catch {
    Write-Host "❌ Error logging action: $_" -ForegroundColor Red
}

Write-Host "`n========================================`n" -ForegroundColor Cyan

# Test 8: Get All Actions
Write-Host "9️⃣ Fetching actions log..." -ForegroundColor Yellow
try {
    $actions = Invoke-RestMethod -Uri "http://localhost:8000/actions_log?farm_id=FARM001" -Method GET
    Write-Host "✅ Retrieved $($actions.count) actions:" -ForegroundColor Green
    Write-Host "   💰 Total Green Tokens Earned: $($actions.total_green_tokens) 🌟" -ForegroundColor Cyan
    Write-Host ""
    foreach ($action in $actions.actions) {
        Write-Host "   ⚡ $($action.action_type)" -ForegroundColor Yellow
        Write-Host "      $($action.action_details)" -ForegroundColor White
        Write-Host "      Tokens: +$($action.green_tokens_earned) | Time: $($action.timestamp)" -ForegroundColor Gray
        Write-Host ""
    }
} catch {
    Write-Host "❌ Error fetching actions: $_" -ForegroundColor Red
}

Write-Host "========================================`n" -ForegroundColor Cyan

# Test 9: Update Crop Status
if ($wheatId) {
    Write-Host "🔟 Updating wheat crop status to 'ready'..." -ForegroundColor Yellow
    try {
        $result = Invoke-RestMethod -Uri "http://localhost:8000/crops/$wheatId/status?status=ready" -Method PUT
        Write-Host "✅ Crop status updated!" -ForegroundColor Green
        Write-Host "   $($result.message)" -ForegroundColor White
    } catch {
        Write-Host "❌ Error updating crop: $_" -ForegroundColor Red
    }
}

Write-Host "`n========================================`n" -ForegroundColor Cyan
Write-Host "✅ All tests completed!" -ForegroundColor Green
Write-Host "`n📊 Summary:" -ForegroundColor Cyan
Write-Host "   • Added 3 crops (wheat, rice, tomatoes)" -ForegroundColor White
Write-Host "   • Logged 3 actions (irrigation, fertilizer, solar pump)" -ForegroundColor White
Write-Host "   • Updated crop status" -ForegroundColor White
Write-Host "   • Earned green tokens for sustainable farming! 🌟" -ForegroundColor White
Write-Host "`n🔍 View data in database:" -ForegroundColor Cyan
Write-Host "   • Install SQLite Viewer extension" -ForegroundColor White
Write-Host "   • Open: backend\database.sqlite" -ForegroundColor White
Write-Host "   • Check 'crops' and 'actions_log' tables" -ForegroundColor White
Write-Host ""
