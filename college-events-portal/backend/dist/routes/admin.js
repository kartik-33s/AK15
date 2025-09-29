"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const express_1 = __importDefault(require("express"));
const errorHandler_1 = require("../middleware/errorHandler");
const router = express_1.default.Router();
router.get('/dashboard', (0, errorHandler_1.asyncHandler)(async (req, res) => {
    res.status(200).json({
        success: true,
        message: 'Admin dashboard endpoint - To be implemented',
        data: {
            totalEvents: 0,
            activeEvents: 0,
            totalUsers: 0,
            totalRegistrations: 0
        }
    });
}));
router.get('/users', (0, errorHandler_1.asyncHandler)(async (req, res) => {
    res.status(200).json({
        success: true,
        message: 'Admin get users endpoint - To be implemented',
        data: []
    });
}));
router.put('/users/:id/role', (0, errorHandler_1.asyncHandler)(async (req, res) => {
    const { id } = req.params;
    res.status(200).json({
        success: true,
        message: `Update user ${id} role endpoint - To be implemented`
    });
}));
router.get('/events', (0, errorHandler_1.asyncHandler)(async (req, res) => {
    res.status(200).json({
        success: true,
        message: 'Admin get events endpoint - To be implemented',
        data: []
    });
}));
router.get('/registrations', (0, errorHandler_1.asyncHandler)(async (req, res) => {
    res.status(200).json({
        success: true,
        message: 'Admin get registrations endpoint - To be implemented',
        data: []
    });
}));
exports.default = router;
