"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const express_1 = __importDefault(require("express"));
const errorHandler_1 = require("../middleware/errorHandler");
const router = express_1.default.Router();
router.get('/', (0, errorHandler_1.asyncHandler)(async (req, res) => {
    res.status(200).json({
        success: true,
        message: 'Get all events endpoint - To be implemented',
        data: []
    });
}));
router.get('/:id', (0, errorHandler_1.asyncHandler)(async (req, res) => {
    const { id } = req.params;
    res.status(200).json({
        success: true,
        message: `Get event ${id} endpoint - To be implemented`
    });
}));
router.post('/', (0, errorHandler_1.asyncHandler)(async (req, res) => {
    res.status(201).json({
        success: true,
        message: 'Create event endpoint - To be implemented'
    });
}));
router.put('/:id', (0, errorHandler_1.asyncHandler)(async (req, res) => {
    const { id } = req.params;
    res.status(200).json({
        success: true,
        message: `Update event ${id} endpoint - To be implemented`
    });
}));
router.delete('/:id', (0, errorHandler_1.asyncHandler)(async (req, res) => {
    const { id } = req.params;
    res.status(200).json({
        success: true,
        message: `Delete event ${id} endpoint - To be implemented`
    });
}));
router.post('/:id/register', (0, errorHandler_1.asyncHandler)(async (req, res) => {
    const { id } = req.params;
    res.status(200).json({
        success: true,
        message: `Register for event ${id} endpoint - To be implemented`
    });
}));
router.delete('/:id/register', (0, errorHandler_1.asyncHandler)(async (req, res) => {
    const { id } = req.params;
    res.status(200).json({
        success: true,
        message: `Cancel registration for event ${id} endpoint - To be implemented`
    });
}));
exports.default = router;
