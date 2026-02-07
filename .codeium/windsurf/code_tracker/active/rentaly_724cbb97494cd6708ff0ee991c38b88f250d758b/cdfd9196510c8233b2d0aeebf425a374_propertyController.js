ñ// controller/propertyController.js
import Property from '../models/property.js';



export const searchItems = async (req, res) => {
  try {
    console.log('üè† Fetching featured properties...');
    let { category } = req.query;
   
    console.log('Received category:', category);
    let results = [];

    // Get all featured properties when no category or category is "all"
    if (!category || category.toLowerCase() === 'all') {
      console.log('Fetching ALL featured properties');
      results = await Property.find({ Featured: true });
    } else {
      // Remove plural 's' from category name (e.g., "Apartments" -> "apartment")
      category = category.slice(0, -1).toLowerCase();
      console.log('Fetching featured properties for category:', category);
      results = await Property.find({ Featured: true, category: category });
    }

    console.log(`‚úÖ Found ${results.length} featured properties`);

    res.status(200).json({
      success: true,
      count: results.length,
      results
    });

  } catch (error) {
    console.error('‚ùå Error fetching featured properties:', error);
    res.status(500).json({ success: false, message: "Server error" });
  }
};

// Get property by ID
export const getPropertyById = async (req, res) => {
  try {
    const { id } = req.params;

    if (!id) {
      return res.json({ success: false, message: 'Property ID is required' });
    }

    const property = await Property.findById(id)
      .populate('ownerId', 'name email phone avatar');

    if (!property) {
      return res.json({ success: false, message: 'Property not found' });
    }

    // Increment view count
    property.meta.views = (property.meta.views || 0) + 1;
    await property.save();

    return res.json({ 
      success: true, 
      property 
    });

  } catch (error) {
    console.error('Error fetching property:', error);
    res.json({ success: false, message: error.message });
  }
};
À 
Àœ 4œ— *$491bd6d9-b5b4-42e4-9d36-6a6ef0469d9a08—◊2◊Ÿ*$310ffb1f-d278-4be9-bc48-232badced00f084ŸË *$491bd6d9-b5b4-42e4-9d36-6a6ef0469d9a08
Ë˝ ˝ì*cascade082ìõ*$cf1c0fb5-97a1-4774-a82e-3cc2f55251fc08
õú úù*cascade08
ù¢ 
¢ÿ ÿ⁄*cascade08
⁄€ €ﬁ*cascade08
ﬁ‡ ‡‚*cascade08
‚„ „Ë*cascade08
ËÈ ÈÓ*cascade08
ÓÔ ÔÒ*cascade08
ÒÚ ÚÙ*cascade08
Ùı ıˆ*cascade08
ˆ¯ ¯˘*cascade08
˘¸ ¸˝*cascade08
˝Ç 
ÇÑ ÑÖ*cascade08
Öá áä
äã ãç
çé éèè≥*cascade08
≥¥ ¥∂*cascade08
∂ª ªÙ*cascade08
Ùì ìî*cascade08
î¢ ¢£*cascade08
£ß 
ß© ©≠*cascade08
≠± ±≤*cascade08
≤∂ 4∂∏ *$ea94744c-30f8-4f01-bca8-8b935a607b2608
∏π π‘*cascade08
‘‹ ‹ï*cascade08
ïñ ñó*cascade08
ó® ®©*cascade08
©¨ 
¨≠ ≠∫∫ª*cascade08
ªº ºΩ*cascade08
Ω≈ 4≈Œ *$7e709c26-041e-4860-8f65-eaf7cc70063408Œ¸*cascade084¸Ö *$7e709c26-041e-4860-8f65-eaf7cc70063408Öá*cascade08
áç 4ç¨ *$ea94744c-30f8-4f01-bca8-8b935a607b2608¨≠*cascade08≠Ø4Ø∞ *$ea94744c-30f8-4f01-bca8-8b935a607b2608∞≥4≥¥ *$ea94744c-30f8-4f01-bca8-8b935a607b2608¥µ4µ∑ *$ea94744c-30f8-4f01-bca8-8b935a607b2608∑∏4∏π *$ea94744c-30f8-4f01-bca8-8b935a607b2608πª
ªº ºΩ*cascade08
Ω∆ ∆«*cascade08« 
 À ÀÕ4ÕŒ *$94ec2509-9831-40ad-8bba-6e6e7149824708Œœœ–*cascade084–” *$ea94744c-30f8-4f01-bca8-8b935a607b2608
”‘ ‘’*cascade08
’◊ ◊ÿ*cascade08
ÿﬂ 
ﬂñ "(724cbb97494cd6708ff0ee991c38b88f250d758b2ifile:///c:/Users/adich/OneDrive/Documents/projects/Final/rentaly/backend/controller/propertyController.js:@file:///c:/Users/adich/OneDrive/Documents/projects/Final/rentaly