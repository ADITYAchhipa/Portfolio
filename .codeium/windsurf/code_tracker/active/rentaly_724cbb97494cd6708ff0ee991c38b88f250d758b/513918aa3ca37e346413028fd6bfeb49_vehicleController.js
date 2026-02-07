Á// controller/vehicleController.js
import Vehicle from '../models/vehicle.js';





export const searchItems = async (req, res) => {
  try {

    let search = req.search;
    console.log('üöó Fetching featured vehicles...');

    let results = [];

    // Get all featured vehicles (removed limit to show all)
    if(!search)
    results = await Vehicle.find({
      Featured: true
    });
    else{
      search = search.slice(0,-1).toLowerCase()
      results = await Vehicle.find({
        Featured: true,
        category: search
      });
    }
    
    console.log(`‚úÖ Found ${results.length} featured vehicles`);

    res.status(200).json({
      success: true,
      count: results.length,
      results
    });

  } catch (error) {
    console.error('‚ùå Error fetching featured vehicles:', error);
    res.status(500).json({ success: false, message: "Server error" });
  }
};
// Get vehicle by ID
export const getVehicleById = async (req, res) => {
  try {
    const { id } = req.params;

    if (!id) {
      return res.json({ success: false, message: 'Vehicle ID is required' });
    }

    const vehicle = await Vehicle.findById(id)
      .populate('ownerId', 'name email phone avatar');

    if (!vehicle) {
      return res.json({ success: false, message: 'Vehicle not found' });
    }

    return res.json({ 
      success: true, 
      vehicle 
    });

  } catch (error) {
    console.error('Error fetching vehicle:', error);
    res.json({ success: false, message: error.message });
  }
};
ç çé
éí íü4ü™ *$6efb228f-cbb0-4179-a36a-4d6597946e0808
™ª 
ªÀ 
Àã 4ãó *$5b6c805a-8f52-48a3-b043-fcf63c5d01cd08ó†4†• *$5b6c805a-8f52-48a3-b043-fcf63c5d01cd082•¶*$5b6c805a-8f52-48a3-b043-fcf63c5d01cd08
¶´ ´∞
∞Á "(724cbb97494cd6708ff0ee991c38b88f250d758b2hfile:///c:/Users/adich/OneDrive/Documents/projects/Final/rentaly/backend/controller/vehicleController.js:@file:///c:/Users/adich/OneDrive/Documents/projects/Final/rentaly