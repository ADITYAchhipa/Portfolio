”import { Schema, model } from 'mongoose';


const UserSchema = new Schema({
  // Basic identity
  name: { type: String, required: true, index: true },
  email: { type: String, lowercase: true, unique: true, sparse: true, index: true },
  phone: { type: String, unique: true, sparse: true, index: true },

  // Auth
  password: { type: String, select: false },

  // Profile & KYC
  avatar: String,
  
  loginAttempts: { type: Number, default: 0 },
  reviews: { type: Number, default: 0 },
  
  // Favorites - separate arrays for properties and vehicles
  favourites: {
    properties: [{ type: Schema.Types.ObjectId, ref: 'Property' }],
    vehicles: [{ type: Schema.Types.ObjectId, ref: 'Vehicle' }]
  },
  
  // Bookings tracking
  bookings: {
    booked: [{ type: Schema.Types.ObjectId, ref: 'Booking' }],
    inProgress: [{ type: Schema.Types.ObjectId, ref: 'Booking' }],
    cancelled: [{ type: Schema.Types.ObjectId, ref: 'Booking' }]
  },
  ReferralCode:{type:String},
}, { timestamps: true });

export default model('User', UserSchema);² 2²Ð*$9fdb7a3e-e089-4498-be6a-70ab92554e8108
Ð” "(724cbb97494cd6708ff0ee991c38b88f250d758b2Wfile:///c:/Users/adich/OneDrive/Documents/projects/Final/rentaly/backend/models/user.js:@file:///c:/Users/adich/OneDrive/Documents/projects/Final/rentaly