import express from 'express';
import { asyncHandler, AppError } from '../middleware/errorHandler';
import { authenticate } from '../middleware/auth';
import { supabase } from '../config/supabase';
import { auth as firebaseAuth } from '../config/firebase';

const router = express.Router();

// @route   POST /api/auth/sync-profile
// @desc    Sync user profile with database after Firebase auth
// @access  Private
router.post('/sync-profile', authenticate, asyncHandler(async (req, res) => {
  const { firebaseUid, email, name, avatar } = req.body;
  
  // Check if user already exists
  const { data: existingUser } = await supabase
    .from('users')
    .select('*')
    .eq('firebase_uid', firebaseUid)
    .single();

  if (existingUser) {
    // Update existing user
    const { data: updatedUser, error } = await supabase
      .from('users')
      .update({
        name: name || existingUser.name,
        avatar: avatar || existingUser.avatar,
        updated_at: new Date().toISOString()
      })
      .eq('firebase_uid', firebaseUid)
      .select()
      .single();

    if (error) {
      throw new AppError('Failed to update user profile', 500);
    }

    return res.status(200).json({
      success: true,
      message: 'User profile updated successfully',
      user: updatedUser
    });
  } else {
    // Create new user
    const { data: newUser, error } = await supabase
      .from('users')
      .insert({
        firebase_uid: firebaseUid,
        email,
        name: name || email.split('@')[0],
        avatar,
        role: 'STUDENT',
        is_active: true
      })
      .select()
      .single();

    if (error) {
      console.error('Error creating user:', error);
      throw new AppError('Failed to create user profile', 500);
    }

    return res.status(201).json({
      success: true,
      message: 'User profile created successfully',
      user: newUser
    });
  }
}));

// @route   GET /api/auth/profile
// @desc    Get current user profile
// @access  Private
router.get('/profile', authenticate, asyncHandler(async (req, res) => {
  if (!req.user?.dbUser) {
    throw new AppError('User profile not found', 404);
  }

  res.status(200).json({
    success: true,
    user: req.user.dbUser
  });
}));

// @route   PUT /api/auth/update-profile
// @desc    Update user profile
// @access  Private
router.put('/update-profile', authenticate, asyncHandler(async (req, res) => {
  const { name, department, phone } = req.body;
  
  if (!req.user?.uid) {
    throw new AppError('User not authenticated', 401);
  }

  const { data: updatedUser, error } = await supabase
    .from('users')
    .update({
      name,
      department,
      phone,
      updated_at: new Date().toISOString()
    })
    .eq('firebase_uid', req.user.uid)
    .select()
    .single();

  if (error) {
    console.error('Error updating profile:', error);
    throw new AppError('Failed to update profile', 500);
  }

  res.status(200).json({
    success: true,
    message: 'Profile updated successfully',
    user: updatedUser
  });
}));

// @route   POST /api/auth/logout
// @desc    Logout user (mainly for cleanup)
// @access  Private
router.post('/logout', authenticate, asyncHandler(async (req, res) => {
  // Firebase handles the actual logout on the client side
  // This endpoint can be used for any server-side cleanup if needed
  
  res.status(200).json({
    success: true,
    message: 'Logged out successfully'
  });
}));

// @route   GET /api/auth/me
// @desc    Get current user info
// @access  Private
router.get('/me', authenticate, asyncHandler(async (req, res) => {
  res.status(200).json({
    success: true,
    user: {
      uid: req.user?.uid,
      email: req.user?.email,
      name: req.user?.name,
      role: req.user?.role,
      ...req.user?.dbUser
    }
  });
}));

// @route   POST /api/auth/verify-token
// @desc    Verify Firebase token
// @access  Public
router.post('/verify-token', asyncHandler(async (req, res) => {
  const { token } = req.body;
  
  if (!token) {
    throw new AppError('Token is required', 400);
  }

  try {
    const decodedToken = await firebaseAuth.verifyIdToken(token);
    
    res.status(200).json({
      success: true,
      valid: true,
      user: {
        uid: decodedToken.uid,
        email: decodedToken.email,
        name: decodedToken.name
      }
    });
  } catch (error) {
    res.status(200).json({
      success: true,
      valid: false,
      message: 'Invalid token'
    });
  }
}));

export default router;