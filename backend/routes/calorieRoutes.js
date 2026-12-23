// ============================================================
// 📄 FILE: Route DỰ ĐOÁN & GHI NHẬN CALO
// ============================================================

import express from "express";
import CalorieRecord from "../models/CalorieRecord.js";
import { verifyToken } from "../middleware/authMiddleware.js";
import { validatePredictInput } from "../middleware/validate.js";
import { predictCaloriesML } from "../utils/predictCalories.js";

const router = express.Router();

// ===========================
// 🔹 API: DỰ ĐOÁN CALO
// ===========================
// ============================================================
// 🔹 CHỨC NĂNG: Dự đoán calo tiêu hao bằng Machine Learning
// ============================================================
router.post("/predict", verifyToken, validatePredictInput, async (req, res) => {
  try {
    const { activityType, weight, height, age, duration, heartRate } = req.body;

    if (!activityType) {
      return res.status(400).json({
        success: false,
        message: "Vui lòng chọn loại bài tập!",
      });
    }

    console.log("📥 Nhận dữ liệu dự đoán:", req.body);

    const result = await predictCaloriesML({ weight, height, age, duration, heartRate, activityType });

    if (!result) {
      return res.status(400).json({
        success: false,
        message: "Không thể dự đoán calo.",
      });
    }

    const calories = result.calories;

    // ✅ Lưu MongoDB với userId
    const record = new CalorieRecord({
      userId: req.userId,
      activityType,
      weight,
      height,
      age,
      duration,
      heartRate,
      calories,
      date: new Date().toISOString(),
    });

    await record.save();
    console.log("✅ Dự đoán thành công, lưu MongoDB:", calories, "kcal");

    return res.json({
      success: true,
      message: "Dự đoán thành công!",
      calories,
    });
  } catch (err) {
    console.error("❌ Lỗi /predict:", err);
    return res.status(500).json({
      success: false,
      message: "Lỗi server khi dự đoán.",
    });
  }
});

// ===========================
// 🔹 API: LỊCH SỬ TẬP LUYỆN
// ===========================
// ============================================================
// 🔹 CHỨC NĂNG: Lấy lịch sử buổi tập / calo
// ============================================================
router.get("/history", verifyToken, async (req, res) => {
  try {
    const history = await CalorieRecord.find({ userId: req.userId }).sort({ date: -1 });
    res.json({ success: true, data: history });
  } catch (err) {
    console.error("❌ Lỗi /history:", err);
    res.status(500).json({ success: false, message: "Lỗi khi lấy lịch sử." });
  }
});

// ===========================
// 🔹 API: LƯU TRỰC TIẾP HOẠT ĐỘNG (Từ Chatbot AI)
// ===========================
// ============================================================
// 🔹 CHỨC NĂNG: Thêm một buổi tập / bản ghi calo
// ============================================================
router.post("/add", verifyToken, async (req, res) => {
  try {
    const { activityName, duration, caloriesBurned } = req.body;

    // Dùng kiểm tra null/undefined thay vì falsy — một buổi tập rất ngắn hợp lệ
    // vẫn có thể cho duration/caloriesBurned = 0, không nên bị từ chối vì điều đó.
    if (!activityName || duration == null || caloriesBurned == null) {
      return res.status(400).json({
        success: false,
        message: "Thiếu thông tin hoạt động!",
      });
    }

    const record = new CalorieRecord({
      userId: req.userId,
      activityType: activityName,
      duration: duration,
      calories: caloriesBurned,
      date: new Date().toISOString(),
    });

    await record.save();
    console.log(`✅ Đã lưu hoạt động ${activityName} (${caloriesBurned} kcal) vào DB!`);

    res.json({
      success: true,
      message: "Lưu hoạt động thành công!",
      data: record
    });
  } catch (err) {
    console.error("❌ Lỗi /add:", err);
    res.status(500).json({ success: false, message: "Lỗi server khi lưu hoạt động." });
  }
});

export default router;
