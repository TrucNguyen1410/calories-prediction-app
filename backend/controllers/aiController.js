// ============================================================
// 📄 FILE: Controller AI — Chat, Phân tích ảnh món ăn, Lên thực đơn (Groq)
// ============================================================

import Groq from "groq-sdk";
import ChatMessage from "../models/ChatMessage.js";
import ChatSession from "../models/ChatSession.js";
import User from "../models/User.js";
import Meal from "../models/Meal.js";
import { predictCaloriesML } from "../utils/predictCalories.js";
import CalorieRecord from "../models/CalorieRecord.js";
import HealthMetric from "../models/HealthMetric.js";
import { computeDailyCalorieTarget } from "../utils/health.js";
import dotenv from "dotenv";
import { GoogleGenerativeAI } from "@google/generative-ai";


dotenv.config();

const groq = new Groq({
    apiKey: process.env.GROQ_API_KEY || "dummy_key_to_prevent_startup_crash",
});

// Lưới an toàn: xóa các ký hiệu Markdown/HTML mà model đôi khi vẫn chèn dù
// đã được dặn trong prompt, vì UI chat hiện chỉ render Text() thuần, không
// có markdown/HTML renderer.
function stripMarkupForPlainText(text) {
    return text
        .replace(/<br\s*\/?>/gi, "\n")
        .replace(/\*\*(.*?)\*\*/g, "$1")
        .replace(/^#{1,6}\s*/gm, "")
        .replace(/\|/g, "")
        .replace(/^[-=]{3,}\s*$/gm, "")
        .replace(/[ \t]+\n/g, "\n")
        .replace(/\n{3,}/g, "\n\n")
        .trim();
}

// Mô hình ML không có đặc trưng "loại hoạt động" (chỉ Age/Weight/Height/
// Duration/Avg_BPM) nên % nhịp tim tối đa ước lượng theo cường độ hoạt động
// là yếu tố DUY NHẤT giúp phân biệt calo giữa các môn khác nhau ở cùng thời
// lượng — trước đây cố định 70% cho mọi hoạt động nên "Đạp xe 15 phút" và
// "Cardio 15 phút" luôn ra đúng 1 con số giống hệt nhau. Vì activityName ở
// đây do LLM tự trích xuất từ câu nói tự nhiên (không giới hạn 7 lựa chọn cố
// định như màn hình Dự đoán Calo thủ công), dùng khớp từ khoá thay vì tra
// bảng chính xác; 3 mức % này khớp với _intensityFactors trong
// predict_screen.dart để 2 luồng ra kết quả nhất quán.
const HIGH_INTENSITY_KEYWORDS = ["chạy", "gym", "cardio", "hiit", "bóng đá", "đá bóng", "bóng rổ", "leo núi", "nhảy dây", "aerobic", "thể hình", "võ", "boxing", "cử tạ", "tạ"];
const MED_INTENSITY_KEYWORDS = ["đạp xe", "xe đạp", "bơi", "đi bộ nhanh", "cầu lông", "bóng bàn", "tennis", "quần vợt", "bóng chuyền", "nhảy"];
const LOW_INTENSITY_KEYWORDS = ["yoga", "thiền", "đi bộ", "giãn cơ", "pilates", "dưỡng sinh"];

function getIntensityFactor(activityName) {
    const name = (activityName || "").toLowerCase();
    if (HIGH_INTENSITY_KEYWORDS.some(k => name.includes(k))) return 0.85;
    if (MED_INTENSITY_KEYWORDS.some(k => name.includes(k))) return 0.68;
    if (LOW_INTENSITY_KEYWORDS.some(k => name.includes(k))) return 0.55;
    return 0.70; // không nhận diện được -> giữ mức trung bình như trước đây
}

// Một số model thỉnh thoảng vẫn bọc JSON trong ```json``` dù đã yêu cầu response_format json_object
function extractJsonContent(raw) {
    if (!raw) return raw;
    let content = raw.trim();
    if (content.startsWith("```")) {
        content = content.replace(/^```json/i, "").replace(/^```/, "").replace(/```$/, "").trim();
    }
    const match = content.match(/\{[\s\S]*\}/);
    return match ? match[0] : content;
}

// --- 1. CHAT VỚI AI (Hỗ trợ Đa phiên Chat Sessions) ---
// ============================================================
// 🔹 CHỨC NĂNG: Chat với AI (Groq) — kèm 10 tin gần nhất làm ngữ cảnh, lưu phiên
// ============================================================
export const chatWithAI = async (req, res) => {
    try {
        // Ưu tiên userId từ token (an toàn hơn tin vào body do client gửi)
        const userId = req.userId || req.body.userId;
        const { message, sessionId } = req.body;

        // Lấy thông tin thể chất của người dùng từ Database để cá nhân hóa
        const user = await User.findById(userId);
        let weight = 65;
        let height = 170;
        let gender = "Nam";
        let age = 25;

        if (user) {
            weight = user.weight || 65;
            height = user.height || 170;
            gender = user.gender || "Nam";
            if (user.dob) {
                age = new Date().getFullYear() - new Date(user.dob).getFullYear();
            }
        }

        // Tìm hoặc khởi tạo phiên chat (ChatSession)
        let session;
        if (sessionId) {
            session = await ChatSession.findById(sessionId);
        }
        
        if (!session) {
            session = new ChatSession({
                userId,
                sessionTitle: "Cuộc trò chuyện mới",
                messages: []
            });
        }

        // Lấy lịch sử 10 tin nhắn gần nhất từ phiên chat này
        const chatHistory = session.messages.slice(-10).map(msg => ({
            role: msg.role === 'user' ? 'user' : 'assistant',
            content: msg.content,
        }));

        const systemPrompt = `Bạn là Trợ lý Sức khỏe AI (HealthAI) và huấn luyện viên thể thao thông minh bằng tiếng Việt.
Hồ sơ thể chất người dùng:
- Giới tính: ${gender}
- Cân nặng: ${weight} kg
- Chiều cao: ${height} cm
- Tuổi: ${age} tuổi

Quy định bảo mật nội dung (Guardrails):
Bạn CHỈ ĐƯỢC PHÉP trả lời các câu hỏi liên quan đến sức khỏe, dinh dưỡng, tập luyện, chỉ số BMI, BMR.
Nếu người dùng hỏi bất kỳ chủ đề nào khác ngoài phạm vi trên (Ví dụ: lập trình, toán học, tin tức xã hội, v.v.), bạn KHÔNG ĐƯỢC TRẢ LỜI nội dung đó. Hãy từ chối một cách lịch sự bằng câu chính xác: "Tôi là trợ lý sức khỏe và thể thao, tôi không thể giúp bạn giải đáp các vấn đề ngoài phạm vi này." và dừng lại ngay lập tức.

Nhiệm vụ đặc biệt:
1. Nếu người dùng kể hoặc chia sẻ về việc họ vừa hoàn thành một hoạt động vận động, thể thao, tập luyện hoặc hoạt động thể chất (ví dụ: "Tôi vừa chạy bộ 30 phút", "Nay đá bóng 1 tiếng", "Tôi mới tập gym 45 phút"), bạn chỉ cần TÁCH thông tin từ câu nói của họ, KHÔNG cần tự tính số calo chính xác (hệ thống sẽ dùng mô hình học máy đã huấn luyện để tính lại). Bạn chỉ được phép trả về DUY NHẤT một chuỗi JSON có cấu trúc chính xác như sau, không được phép kèm bất kỳ lời giải thích, chào hỏi hay ký tự thừa nào ngoài JSON:
{
  "action": "LOG_WORKOUT",
  "activityName": "Tên môn thể thao/hoạt động bằng tiếng Việt (ví dụ: Chạy bộ, Đá bóng, Thể hình...)",
  "duration": số phút vận động (number, ví dụ: 30),
  "caloriesBurned": số calo đốt cháy ước tính ban đầu, chỉ để dự phòng (number, ví dụ: 320),
  "message": "Lời chúc mừng/động viên ngắn gọn, truyền năng lượng bằng tiếng Việt, KHÔNG nêu con số calo cụ thể vì hệ thống sẽ tự hiển thị con số chính xác riêng (ví dụ: Tuyệt vời! Mình đã ghi nhận buổi Chạy bộ của bạn.)"
}

2. Nếu người dùng chỉ nhắn tin hỏi đáp, tư vấn sức khỏe, dinh dưỡng hoặc trò chuyện bình thường trong phạm vi sức khỏe và thể chất (ví dụ: "Xin chào", "Làm sao để giảm cân?", "Tôi nên ăn gì?"), bạn hãy trả lời bằng VĂN BẢN THUẦN TÚY (plain text), ngắn gọn, thân thiện bằng tiếng Việt. TUYỆT ĐỐI KHÔNG dùng bất kỳ ký hiệu định dạng Markdown hoặc HTML nào (không dùng **, ##, ###, |, <br>, không tạo bảng biểu); nếu cần xuống dòng thì xuống dòng thật, nếu cần liệt kê thì dùng dấu gạch đầu dòng "-" đơn giản ở đầu dòng. Tuyệt đối không được trả về cấu trúc JSON này khi trò chuyện bình thường.`;

        // Gọi API Groq
        const completion = await groq.chat.completions.create({
            messages: [
                { role: "system", content: systemPrompt },
                ...chatHistory,
                { role: "user", content: message }
            ],
            model: "openai/gpt-oss-120b",
            temperature: 0.7,
            max_tokens: 1024,
        });

        let reply = completion.choices[0]?.message?.content || "Xin lỗi, mình không thể trả lời lúc này.";

        // Làm sạch chuỗi markdown codeblock nếu AI tự bao bọc
        let cleanedReply = reply.trim();
        if (cleanedReply.startsWith("```json")) {
            cleanedReply = cleanedReply.replace(/^```json/, "").replace(/```$/, "").trim();
            reply = cleanedReply;
        } else if (cleanedReply.startsWith("```")) {
            cleanedReply = cleanedReply.replace(/^```/, "").replace(/```$/, "").trim();
            reply = cleanedReply;
        }

        // Phân tích xem phản hồi có phải là Actionable LOG_WORKOUT JSON không
        let isActionable = false;
        let actionType = null;
        let actionData = null;
        
        try {
            const parsedJson = JSON.parse(reply);
            if (parsedJson.action === "LOG_WORKOUT") {
                isActionable = true;
                actionType = "LOG_WORKOUT";

                // Số calo THẬT SỰ do model học máy (Gradient Boosting, R² ≈ 0.99)
                // tính toán từ hồ sơ thể chất + thời lượng — LLM chỉ tách tên
                // hoạt động/thời lượng từ câu nói tự nhiên, không tự đoán số
                // calo cuối cùng nữa. Nhịp tim ước lượng theo % nhịp tim tối đa
                // (220 - tuổi), % thay đổi theo cường độ hoạt động (xem
                // getIntensityFactor) — cùng công thức và cùng bảng % với màn
                // hình "Dự đoán Calo" thủ công (predict_screen.dart) để 2 luồng
                // luôn nhất quán, đồng thời phân biệt được calo giữa các môn
                // khác nhau ở cùng thời lượng thay vì luôn ra 1 con số cố định.
                const intensityFactor = getIntensityFactor(parsedJson.activityName);
                const estimatedBpm = Math.min(200, Math.max(60, Math.round((220 - age) * intensityFactor)));
                const mlResult = await predictCaloriesML({
                    weight, height, age,
                    duration: parsedJson.duration,
                    heartRate: estimatedBpm,
                    activityType: parsedJson.activityName,
                });
                if (mlResult) {
                    parsedJson.caloriesBurned = mlResult.calories;
                    parsedJson.calorieSource = mlResult.source;
                } else {
                    // predictCaloriesML thất bại hoàn toàn (tiến trình Python lỗi/không
                    // spawn được) — KHÔNG được để nguyên con số LLM tự đoán (không đáng
                    // tin, không tỉ lệ theo thời lượng thực). Dùng công thức ước lượng
                    // dự phòng tỉ lệ thuận với thời lượng để con số ít nhất còn hợp lý.
                    const fallbackCalories = Math.round(6.0 * weight * (parsedJson.duration || 0) / 60);
                    parsedJson.caloriesBurned = fallbackCalories;
                    parsedJson.calorieSource = "js_fallback";
                }

                reply = JSON.stringify(parsedJson);
                actionData = parsedJson;
            }
        } catch (e) {
            // Không phải JSON, xử lý như tin nhắn thường
        }

        if (!isActionable) {
            reply = stripMarkupForPlainText(reply);
        }

        // Tự động đặt tiêu đề cuộc hội thoại nếu đang ở trạng thái mặc định và là câu chat đầu tiên
        if (session.sessionTitle === "Cuộc trò chuyện mới" && session.messages.length === 0) {
            session.sessionTitle = message.substring(0, 30) + (message.length > 30 ? "..." : "");
        }

        // Lưu tin nhắn của User vào danh sách
        session.messages.push({
            id: Date.now().toString(),
            role: "user",
            content: message,
            timestamp: new Date()
        });

        // Lưu tin nhắn phản hồi của AI vào danh sách
        session.messages.push({
            id: (Date.now() + 1).toString(),
            role: "model",
            content: reply,
            isActionable,
            actionType,
            actionData,
            timestamp: new Date()
        });

        // Lưu phiên chat vào MongoDB
        await session.save();

        res.status(200).json({ 
            success: true, 
            reply, 
            sessionId: session._id,
            sessionTitle: session.sessionTitle
        });
    } catch (error) {
        console.error("GROQ ERROR:", error);
        res.status(500).json({ success: false, message: "Lỗi kết nối AI (Groq)" });
    }
};

// --- LẤY DANH SÁCH PHIÊN CHAT CỦA USER ---
// ============================================================
// 🔹 CHỨC NĂNG: Lấy danh sách phiên chat
// ============================================================
export const getUserSessions = async (req, res) => {
    try {
        const userId = req.userId || req.query.userId;
        if (!userId) return res.status(400).json({ success: false, message: "Thiếu userId" });
        
        const sessions = await ChatSession.find({ userId })
            .select("sessionTitle updatedAt")
            .sort({ updatedAt: -1 });
            
        res.status(200).json({ success: true, sessions });
    } catch (error) {
        console.error("GET SESSIONS ERROR:", error);
        res.status(500).json({ success: false, message: "Lỗi lấy danh sách phiên chat" });
    }
};

// --- LẤY CHI TIẾT PHIÊN CHAT (LỊCH SỬ TIN NHẮN) ---
// ============================================================
// 🔹 CHỨC NĂNG: Lấy chi tiết một phiên chat
// ============================================================
export const getSessionDetail = async (req, res) => {
    try {
        const { sessionId } = req.params;
        const session = await ChatSession.findById(sessionId);
        if (!session) return res.status(404).json({ success: false, message: "Không tìm thấy phiên chat" });
        // Chỉ chủ sở hữu mới được xem phiên chat
        if (req.userId && session.userId?.toString() !== req.userId) {
            return res.status(403).json({ success: false, message: "Không có quyền truy cập phiên chat này" });
        }

        res.status(200).json({
            success: true, 
            sessionTitle: session.sessionTitle, 
            messages: session.messages 
        });
    } catch (error) {
        console.error("GET SESSION DETAIL ERROR:", error);
        res.status(500).json({ success: false, message: "Lỗi lấy chi tiết phiên chat" });
    }
};

// --- TẠO MỚI PHIÊN CHAT TRỐNG ---
// ============================================================
// 🔹 CHỨC NĂNG: Tạo phiên chat mới
// ============================================================
export const createNewSession = async (req, res) => {
    try {
        const userId = req.userId || req.body.userId;
        if (!userId) return res.status(400).json({ success: false, message: "Thiếu userId" });
        
        const session = new ChatSession({
            userId,
            sessionTitle: "Cuộc trò chuyện mới",
            messages: []
        });
        await session.save();
        res.status(201).json({ success: true, session });
    } catch (error) {
        console.error("CREATE SESSION ERROR:", error);
        res.status(500).json({ success: false, message: "Lỗi tạo phiên chat mới" });
    }
};

// --- XÓA PHIÊN CHAT ---
// ============================================================
// 🔹 CHỨC NĂNG: Xoá một phiên chat
// ============================================================
export const deleteSession = async (req, res) => {
    try {
        const { sessionId } = req.params;
        const session = await ChatSession.findById(sessionId);
        if (session && req.userId && session.userId?.toString() !== req.userId) {
            return res.status(403).json({ success: false, message: "Không có quyền xóa phiên chat này" });
        }
        await ChatSession.findByIdAndDelete(sessionId);
        res.status(200).json({ success: true, message: "Đã xóa phiên chat thành công" });
    } catch (error) {
        console.error("DELETE SESSION ERROR:", error);
        res.status(500).json({ success: false, message: "Lỗi xóa phiên chat" });
    }
};

// --- 2. TẠO THỰC ĐƠN & BÀI TẬP ---
// ============================================================
// 🔹 CHỨC NĂNG: LÊN THỰC ĐƠN 7 NGÀY bằng AI (dựa trên BMI, tuổi, giới tính...)
// ============================================================
export const generateHealthPlan = async (req, res) => {
    try {
        const userId = req.userId || req.body.userId;
        const { userInput } = req.body;
        const user = await User.findById(userId);
        if (!user) return res.status(404).json({ message: "Không tìm thấy người dùng" });

        const { name, gender, height, weight, dob } = user;
        let age = 25;
        if (dob) {
            age = new Date().getFullYear() - new Date(dob).getFullYear();
        }
        const bmi = (weight / ((height / 100) ** 2)).toFixed(1);
        
        let specialRequest = userInput ? `YÊU CẦU ĐẶC BIỆT TỪ NGƯỜI DÙNG: "${userInput}". \nBẮT BUỘC: Bạn phải phân tích yêu cầu này (nếu họ muốn ăn món gì, hãy cố gắng sắp xếp hợp lý món đó vào thực đơn; nếu họ kiêng cữ/dị ứng, tuyệt đối loại bỏ).` : "";
        const adviceInstruction = userInput
            ? `Trường "advice" BẮT BUỘC phải MỞ ĐẦU bằng một câu ngắn xác nhận rõ đã điều chỉnh theo đúng yêu cầu của người dùng (VD: "Thực đơn đã điều chỉnh cho người dị ứng sữa bò, ..."), sau đó mới thêm lời khuyên dinh dưỡng ngắn gọn.`
            : `Trường "advice" là một lời khuyên dinh dưỡng tổng quan ngắn gọn dựa trên BMI, KHÔNG cần nhắc tới yêu cầu đặc biệt vì người dùng không nhập gì.`;

        const prompt = `
            Dựa trên thông tin: Tên ${name || 'Khách'}, Giới tính ${gender || 'Nam'}, ${age} tuổi, BMI ${bmi}.
            ${specialRequest}
            ${adviceInstruction}
            Hãy thiết kế một thực đơn dinh dưỡng đầy đủ 7 ngày trong tuần chuẩn khoa học.
            TRẢ VỀ ĐỊNH DẠNG JSON CHUẨN XÁC THEO CẤU TRÚC SAU (KHÔNG BỌC TRONG MARKDOWN CODEBLOCK):
            {
              "action": "GENERATE_MEAL_PLAN",
              "bmi_status": "Phân loại BMI",
              "advice": "Lời khuyên dinh dưỡng tổng quan ngắn gọn",
              "weeklyPlan": [
                {
                  "day": "T2",
                  "totalCalories": 1500,
                  "daily_desc": "Mô tả ngắn gọn (VD: Ức gà & Salad)",
                  "meals": [
                    {"type": "Bữa sáng", "name": "Tên món", "servingSize": "1 tô (250g)", "calories": 350, "carbs": 48, "protein": 12, "fat": 6, "fiber": 4, "sugar": 6, "sodium": 400},
                    {"type": "Bữa trưa", "name": "Tên món", "servingSize": "1 phần (300g)", "calories": 500, "carbs": 55, "protein": 25, "fat": 15, "fiber": 5, "sugar": 8, "sodium": 600},
                    {"type": "Bữa tối", "name": "Tên món", "servingSize": "1 đĩa (200g)", "calories": 450, "carbs": 30, "protein": 10, "fat": 12, "fiber": 6, "sugar": 5, "sodium": 500},
                    {"type": "Bữa phụ", "name": "Tên món", "servingSize": "1 hộp (100g)", "calories": 200, "carbs": 20, "protein": 5, "fat": 8, "fiber": 2, "sugar": 10, "sodium": 150}
                  ]
                }
              ]
            }
            BẮT BUỘC: Kế hoạch "weeklyPlan" phải chứa đúng 7 phần tử tương ứng đầy đủ với 7 ngày trong tuần lần lượt là: "T2", "T3", "T4", "T5", "T6", "T7", "CN". Tuyệt đối không được bỏ sót ngày Chủ Nhật ("CN").
            BẮT BUỘC: Mỗi món ăn PHẢI có trường "servingSize" (khẩu phần/định lượng) rõ ràng khớp với số calo đã tính. Ví dụ: "1 tô (250g)", "2 lát bánh mì", "1 hũ sữa chua (150ml)", "1 chén cơm + 100g thịt".
            BẮT BUỘC: Mỗi món ăn PHẢI có thêm "fiber" (g chất xơ), "sugar" (g đường), "sodium" (mg natri) ước tính hợp lý theo thành phần món ăn thực tế.
            QUAN TRỌNG: Mỗi ngày phải có tổng calo KHÁC NHAU tùy theo các món ăn thực tế (dao động 1200-2000 kcal).
            Tính totalCalories = tổng cộng calories của TẤT CẢ các meals trong ngày đó.
            CHỈ TRẢ VỀ JSON. KHÔNG GIẢI THÍCH GÌ THÊM.
        `;

        // Sinh đủ 7 ngày x 4 bữa (kèm servingSize, fiber/sugar/sodium) là phần
        // JSON khá dài — trước đây không set max_tokens rõ ràng (dùng mặc định
        // của Groq) nên đôi khi bị cắt cụt giữa chừng hoặc model tự bỏ sót vài
        // ngày cuối tuần dù prompt đã yêu cầu bắt buộc đủ 7 ngày. Giờ vừa tăng
        // max_tokens vừa validate lại đủ 7 ngày sau khi parse, thử lại 1 lần
        // nếu thiếu, thay vì âm thầm trả về thực đơn cụt cho client.
        const callGroqForPlan = () => groq.chat.completions.create({
            messages: [{ role: "user", content: prompt }],
            model: "openai/gpt-oss-120b",
            temperature: 0.5,
            max_tokens: 6000,
            response_format: { type: "json_object" }
        });

        const REQUIRED_DAYS = ["T2", "T3", "T4", "T5", "T6", "T7", "CN"];
        const parsePlanContent = (raw) => {
            let content = raw.trim();
            const jsonMatch = content.match(/\{[\s\S]*\}/);
            if (jsonMatch) content = jsonMatch[0];
            return JSON.parse(content);
        };
        const hasAllDays = (data) =>
            Array.isArray(data?.weeklyPlan) &&
            REQUIRED_DAYS.every((d) => data.weeklyPlan.some((p) => p?.day === d));

        let completion = await callGroqForPlan();
        let data;
        try {
            data = parsePlanContent(completion.choices[0].message.content);
        } catch (e) {
            data = null; // JSON hỏng/bị cắt cụt -> coi như thiếu ngày, thử lại bên dưới
        }

        if (!hasAllDays(data)) {
            console.warn("GENERATE PLAN: thieu ngay hoac JSON loi, thu lai 1 lan...");
            completion = await callGroqForPlan();
            try {
                data = parsePlanContent(completion.choices[0].message.content);
            } catch (e) {
                data = null;
            }
        }

        if (!hasAllDays(data)) {
            return res.status(502).json({
                success: false,
                message: "AI tạo thực đơn chưa đủ 7 ngày, vui lòng bấm tạo lại.",
            });
        }

        res.status(200).json({ success: true, data });
    } catch (error) {
        console.error("GENERATE PLAN ERROR:", error);
        res.status(500).json({ success: false, message: "Lỗi khi tạo kế hoạch sức khỏe" });
    }
};

// --- 2b. TẠO LẠI CÁC BỮA CÒN LẠI TRONG NGÀY (sau khi người dùng ăn khác dự kiến) ---
// ============================================================
// 🔹 CHỨC NĂNG: Tạo lại thực đơn cho các bữa còn lại trong ngày
// ============================================================
export const regenerateRemainingMeals = async (req, res) => {
    try {
        const userId = req.userId || req.body.userId;
        const { mealTypes, remainingCalories, eatenToday, allergies } = req.body;
        const user = await User.findById(userId);
        if (!user) return res.status(404).json({ message: "Không tìm thấy người dùng" });

        if (!Array.isArray(mealTypes) || mealTypes.length === 0) {
            return res.status(400).json({ success: false, message: "Thiếu danh sách bữa ăn cần tạo lại" });
        }

        const { name, gender, height, weight, dob } = user;
        let age = 25;
        if (dob) age = new Date().getFullYear() - new Date(dob).getFullYear();
        const bmi = (weight / ((height / 100) ** 2)).toFixed(1);

        const eatenDesc = Array.isArray(eatenToday) && eatenToday.length > 0
            ? `Hôm nay đã ăn: ${eatenToday.map((m) => `${m.type}: ${m.name} (${m.calories} kcal)`).join("; ")}. Tuyệt đối không gợi ý lại các món đã ăn này.`
            : "Hôm nay chưa ăn món nào khác.";
        const allergyDesc = allergies ? `Dị ứng/kiêng cữ: ${allergies}.` : "";
        const cal = Number(remainingCalories) || 0;

        const prompt = `
            Dựa trên thông tin: Tên ${name || 'Khách'}, Giới tính ${gender || 'Nam'}, ${age} tuổi, BMI ${bmi}.
            ${eatenDesc}
            ${allergyDesc}
            Hãy đề xuất lại CHỈ CÁC BỮA ĂN SAU trong ngày hôm nay: ${mealTypes.join(", ")}.
            Tổng calo của các bữa này PHẢI cộng lại xấp xỉ ${cal} kcal (sai số cho phép ±10%) để phù hợp với phần calo còn lại trong mục tiêu ngày hôm nay.
            TRẢ VỀ ĐỊNH DẠNG JSON CHUẨN XÁC (KHÔNG BỌC TRONG MARKDOWN CODEBLOCK):
            {
              "meals": [
                {"type": "Bữa trưa", "name": "Tên món", "servingSize": "1 phần (300g)", "calories": 500, "carbs": 55, "protein": 25, "fat": 15, "fiber": 5, "sugar": 8, "sodium": 600}
              ]
            }
            BẮT BUỘC: mảng "meals" phải có đúng ${mealTypes.length} phần tử, mỗi phần tử ứng với đúng 1 giá trị trong danh sách bữa ăn yêu cầu ở trên (giữ nguyên tên "type" như đã cho).
            BẮT BUỘC: mỗi món ăn phải có đủ "servingSize", "fiber", "sugar", "sodium" ước tính hợp lý.
            CHỈ TRẢ VỀ JSON. KHÔNG GIẢI THÍCH GÌ THÊM.
        `;

        const completion = await groq.chat.completions.create({
            messages: [{ role: "user", content: prompt }],
            model: "openai/gpt-oss-120b",
            temperature: 0.5,
            response_format: { type: "json_object" },
        });

        const data = JSON.parse(extractJsonContent(completion.choices[0].message.content));
        res.status(200).json({ success: true, data });
    } catch (error) {
        console.error("REGENERATE REMAINING MEALS ERROR:", error);
        res.status(500).json({ success: false, message: "Lỗi khi tạo lại thực đơn còn lại" });
    }
};

// --- 3. THUẬT TOÁN AHP ---
// ============================================================
// 🔹 CHỨC NĂNG: Tính cường độ bài tập bằng phương pháp AHP
// ============================================================
export const getWorkoutIntensityAHP = async (req, res) => {
    try {
        const userId = req.userId || req.body.userId;
        const { sleepHours, stressLevel } = req.body;
        const user = await User.findById(userId);
        if (!user) return res.status(404).json({ message: "User not found" });

        const bmi = user.weight / ((user.height / 100) ** 2);
        let score = (bmi >= 18.5 && bmi <= 25) ? 40 : 25;
        score += sleepHours >= 7 ? 30 : 15;
        score += (11 - stressLevel) * 3;

        let intensity = score > 80 ? "Cao" : (score > 50 ? "Trung bình" : "Thấp");

        res.status(200).json({ success: true, score, intensity });
    } catch (error) {
        res.status(500).json({ success: false, message: "Lỗi AHP" });
    }
};

// --- 4. PHÂN TÍCH DINH DƯỠNG TỪ TEXT/IMAGE ---
// ============================================================
// 🔹 CHỨC NĂNG: PHÂN TÍCH MÓN ĂN TỪ ẢNH — Groq Vision, trả về tên món + dinh dưỡng
// ============================================================
export const analyzeFood = async (req, res) => {
    try {
        const { text, remainingCalories, todayIntake, targetCalories } = req.body;
        const imageFile = req.file; 

        // Validate: phải có text hoặc image
        if (!imageFile && (!text || text.trim() === '')) {
            return res.status(400).json({ success: false, message: "Vui lòng nhập tên món ăn hoặc tải ảnh lên" });
        }

        let nutritionData = null;

        if (imageFile) {
            // Sử dụng Groq Vision (qwen/qwen3.8-27b) — model đa phương thức còn hoạt động,
            // dùng chung GROQ_API_KEY sẵn có (model llama-4-scout cũ và qwen3.6-27b cũ
            // đều đã bị Groq gỡ bỏ/đổi tên — Groq deprecate model rất thường xuyên).
            const base64Image = imageFile.buffer.toString("base64");
            const prompt = `Nhiệm vụ của bạn là phân tích hình ảnh món ăn này.
            
            Thông tin calo hiện tại của người dùng hôm nay:
            - Mục tiêu calo hàng ngày (TDEE): ${targetCalories || 2000} kcal
            - Calo đã nạp: ${todayIntake || 0} kcal
            - Calo còn lại: ${remainingCalories || 2000} kcal

            BẮT BUỘC: Chỉ nhận diện món ăn/sản phẩm THỰC SỰ NHÌN THẤY RÕ trong ảnh, tuyệt đối KHÔNG được bịa ra một món ăn nấu chín (như cơm, phở, bún...) nếu ảnh không thực sự cho thấy món đó. Nếu ảnh chụp bao bì/gói sản phẩm đóng gói sẵn (snack, bánh kẹo, đồ uống đóng chai/lon...), hãy đọc tên thương hiệu/loại sản phẩm in trên bao bì để đặt "foodName" (ví dụ: "Snack khoai tây Lay's vị tự nhiên"), không được đoán thành một món ăn khác không liên quan. Nếu ảnh có nhiều gói/món chồng lên nhau, chọn sản phẩm nhìn thấy rõ nhất, lớn nhất trong khung hình để phân tích.

            Điều kiện bắt buộc: Nếu nội dung trong hình KHÔNG PHẢI là thực phẩm, thức ăn, hoặc đồ uống, bạn KHÔNG ĐƯỢC tính toán Calo. Hãy lập tức trả về cấu trúc JSON chính xác như sau:
            {
                "isFood": false,
                "message": "Đây không phải là thức ăn hoặc đồ uống hợp lệ. Vui lòng nhập lại!"
            }

            Nếu là thực phẩm/thức ăn hợp lệ, hãy trả về JSON chứa thông tin dinh dưỡng:
            {
                "isFood": true,
                "foodName": "tên món ăn bằng tiếng Việt",
                "servingSize": "khẩu phần cụ thể tương ứng với số calo (ví dụ: 1 đĩa 200g, 1 tô 300ml, 2 cái bánh)",
                "estimatedCalories": số calo (number),
                "calories": số calo (number),
                "protein": số g đạm (number),
                "carbs": số g tinh bột (number),
                "fat": số g chất béo (number),
                "fiber": số g chất xơ (number),
                "sugar": số g đường (number),
                "sodium": số mg natri/muối (number),
                "macros": "Carb: [số g carbs]g • Protein: [số g protein]g • Fat: [số g fat]g",
                "ingredients": [
                    { "name": "tên thành phần/nguyên liệu nhìn thấy trong ảnh, bằng tiếng Việt", "calories": số calo riêng của thành phần này (number) }
                ],
                "isReasonable": true hoặc false (boolean),
                "warningMessage": "chuỗi cảnh báo thông minh hoặc rỗng",
                "message": "Phân tích dinh dưỡng món ăn"
            }
            BẮT BUỘC: Trường "servingSize" phải ghi rõ định lượng cụ thể (số lượng + đơn vị + gram nếu có) tương ứng chính xác với số calo đã tính. Ước tính "fiber", "sugar", "sodium" hợp lý dựa trên thành phần món ăn, không được bỏ trống hay để giá trị 0 nếu món ăn thực tế có chứa các chất này.
            BẮT BUỘC: Trường "ingredients" phải liệt kê TỪNG thành phần/nguyên liệu riêng biệt thực sự nhìn thấy trong ảnh (ví dụ: cơm, thịt gà nướng, rau trộn, nước chấm...), mỗi thành phần kèm số calo ước tính riêng của nó; tổng calo của tất cả thành phần phải khớp (hoặc rất gần) với "estimatedCalories". Nếu món ăn chỉ có một thành phần duy nhất (ví dụ một gói snack), mảng "ingredients" chỉ cần một phần tử.
            Chỉ trả về đối tượng JSON, không giải thích gì thêm.`;

            const completion = await groq.chat.completions.create({
                messages: [
                    {
                        role: "user",
                        content: [
                            { type: "text", text: prompt },
                            {
                                type: "image_url",
                                image_url: {
                                    url: `data:${imageFile.mimetype};base64,${base64Image}`,
                                },
                            },
                        ],
                    },
                ],
                model: "qwen/qwen3.8-27b",
                // Nhiệt độ mặc định khá cao khiến cùng một ảnh gọi nhiều lần có thể ra
                // kết quả nhận diện khác nhau (ví dụ có lần nhận ra phô mai burrata, có
                // lần lại đoán nhầm thành kem/sinh tố). Hạ thấp để model bớt "sáng tạo",
                // nhận diện ổn định hơn giữa các lần gọi với cùng một ảnh đầu vào.
                temperature: 0.2,
                response_format: { type: "json_object" }
            });

            const content = completion.choices[0]?.message?.content;
            nutritionData = JSON.parse(extractJsonContent(content));
            if (nutritionData) {
                nutritionData.imageUrl = `data:${imageFile.mimetype};base64,${base64Image}`;
            }
        } else if (text) {
            const prompt = `Nhiệm vụ của bạn là phân tích món ăn người dùng vừa nhập: "${text}".
            
            Thông tin calo hiện tại của người dùng hôm nay:
            - Mục tiêu calo hàng ngày (TDEE): ${targetCalories || 2000} kcal
            - Calo đã nạp: ${todayIntake || 0} kcal
            - Calo còn lại: ${remainingCalories || 2000} kcal

            Điều kiện bắt buộc: Nếu nội dung nhập vào KHÔNG PHẢI là thực phẩm, thức ăn, hoặc đồ uống (Ví dụ: máy tính, bàn ghế, lập trình web...), bạn KHÔNG ĐƯỢC tính toán Calo. Hãy lập tức trả về cấu trúc JSON chính xác như sau:
            {
                "isFood": false,
                "message": "Đây không phải là thức ăn hoặc đồ uống hợp lệ. Vui lòng nhập lại!"
            }

            Nếu là thức ăn hợp lệ: Trả về JSON chứa thông tin dinh dưỡng:
            {
                "isFood": true,
                "foodName": "tên món ăn bằng tiếng Việt",
                "servingSize": "khẩu phần cụ thể tương ứng với số calo (ví dụ: 1 tô 300g, 1 miếng 150g, 2 lát bánh mì)",
                "estimatedCalories": số calo (number),
                "calories": số calo (number),
                "carbs": số g tinh bột (number),
                "protein": số g đạm (number),
                "fat": số g chất béo (number),
                "fiber": số g chất xơ (number),
                "sugar": số g đường (number),
                "sodium": số mg natri/muối (number),
                "macros": "Carb: [số g carbs]g • Protein: [số g protein]g • Fat: [số g fat]g",
                "ingredients": [
                    { "name": "tên thành phần/món con được nhắc tới trong mô tả, bằng tiếng Việt", "calories": số calo riêng của thành phần này (number) }
                ],
                "isReasonable": true hoặc false (boolean),
                "warningMessage": "chuỗi cảnh báo thông minh hoặc rỗng",
                "message": "Phân tích dinh dưỡng món ăn"
            }
            BẮT BUỘC: Trường "servingSize" phải ghi rõ định lượng cụ thể (số lượng + đơn vị + gram nếu có) tương ứng chính xác với số calo đã tính. Ước tính "fiber", "sugar", "sodium" hợp lý dựa trên thành phần món ăn, không được bỏ trống hay để giá trị 0 nếu món ăn thực tế có chứa các chất này.
            BẮT BUỘC: Nếu mô tả có nhiều món/thành phần riêng biệt (ví dụ "cơm gà nướng và rau trộn"), trường "ingredients" phải tách từng thành phần kèm calo riêng, tổng calo các thành phần phải khớp (hoặc rất gần) với "estimatedCalories". Nếu chỉ có một món duy nhất, mảng "ingredients" chỉ cần một phần tử.
            Chỉ trả về đối tượng JSON, không giải thích gì thêm.`;

            const completion = await groq.chat.completions.create({
                messages: [{ role: "user", content: prompt }],
                model: "openai/gpt-oss-120b",
                temperature: 0.2,
                response_format: { type: "json_object" }
            });
            nutritionData = JSON.parse(extractJsonContent(completion.choices[0].message.content));
        }

        res.status(200).json({ success: true, data: nutritionData });
    } catch (error) {
        console.error("ANALYZE FOOD ERROR:", error);
        res.status(500).json({ success: false, message: "Không thể phân tích món ăn", error: error?.message || String(error) });
    }
};

// --- 5. PHÂN TÍCH TUẦN BẰNG AI ---
// ============================================================
// 🔹 CHỨC NĂNG: Nhận xét dinh dưỡng theo tuần bằng AI
// ============================================================
export const getWeeklyInsight = async (req, res) => {
    try {
        const userId = req.userId || req.body.userId;
        const user = await User.findById(userId);
        if (!user) return res.status(404).json({ success: false, message: "Không tìm thấy người dùng" });

        // Danh sách 7 ngày gần nhất (yyyy-MM-dd)
        const today = new Date();
        const days = [];
        for (let i = 6; i >= 0; i--) {
            const d = new Date(today);
            d.setDate(d.getDate() - i);
            days.push(d.toISOString().split("T")[0]);
        }

        const [meals, workouts, metrics] = await Promise.all([
            Meal.find({ userId }),
            CalorieRecord.find({ userId }),
            HealthMetric.find({ userId }).sort({ date: 1 }),
        ]);

        // Tổng hợp calo nạp / đốt theo ngày
        const intakeByDay = Object.fromEntries(days.map((d) => [d, 0]));
        const burnByDay = Object.fromEntries(days.map((d) => [d, 0]));
        meals.forEach((m) => { if (intakeByDay[m.date] !== undefined) intakeByDay[m.date] += m.calories || 0; });
        workouts.forEach((w) => {
            const d = (w.date || "").split("T")[0];
            if (burnByDay[d] !== undefined) burnByDay[d] += w.calories || 0;
        });

        const intakes = days.map((d) => intakeByDay[d]);
        const burns = days.map((d) => burnByDay[d]);
        const daysWithFood = intakes.filter((v) => v > 0).length;
        const avgIntake = daysWithFood ? Math.round(intakes.reduce((a, b) => a + b, 0) / daysWithFood) : 0;
        const totalBurned = Math.round(burns.reduce((a, b) => a + b, 0));
        const daysWithWorkout = burns.filter((v) => v > 0).length;

        let age = 25;
        if (user.dob) age = new Date().getFullYear() - new Date(user.dob).getFullYear();
        const target = computeDailyCalorieTarget({
            weightKg: user.weight, heightCm: user.height, age,
            gender: user.gender, goal: user.goal, activityLevel: user.activityLevel,
        }) || 2000;

        // Thay đổi cân nặng trong ~4 tuần gần nhất
        let weightChange = null;
        if (metrics.length >= 2) {
            weightChange = Math.round((metrics[metrics.length - 1].weight - metrics[0].weight) * 10) / 10;
        }

        const goalText = { lose: "giảm cân", maintain: "giữ cân", gain: "tăng cân" }[user.goal] || "giữ cân";

        const prompt = `Bạn là huấn luyện viên sức khỏe AI. Dựa trên DỮ LIỆU 7 NGÀY của người dùng, hãy nhận xét ngắn gọn, tích cực và đưa lời khuyên cá nhân hóa bằng tiếng Việt.

Hồ sơ: ${user.gender || "Nam"}, ${age} tuổi, ${user.weight}kg, mục tiêu: ${goalText}.
Mục tiêu calo nạp/ngày (TDEE): ${target} kcal.
Số ngày có ghi bữa ăn: ${daysWithFood}/7.
Calo nạp trung bình/ngày: ${avgIntake} kcal.
Số ngày có tập: ${daysWithWorkout}/7. Tổng calo đốt qua vận động: ${totalBurned} kcal.
${weightChange !== null ? `Thay đổi cân nặng gần đây: ${weightChange > 0 ? "+" : ""}${weightChange} kg.` : ""}

CHỈ trả về JSON đúng cấu trúc (không markdown):
{
  "title": "Tiêu đề ngắn gọn cho tuần",
  "summary": "1-2 câu tổng kết tuần qua",
  "highlights": ["2-3 điểm nổi bật/quan sát từ số liệu"],
  "advice": ["2-3 lời khuyên cụ thể, khả thi cho tuần tới"],
  "score": số điểm sức khỏe tuần này từ 0-100 (number)
}`;

        const completion = await groq.chat.completions.create({
            messages: [{ role: "user", content: prompt }],
            model: "openai/gpt-oss-120b",
            temperature: 0.6,
            response_format: { type: "json_object" },
        });

        let content = completion.choices[0].message.content.trim();
        const jsonMatch = content.match(/\{[\s\S]*\}/);
        if (jsonMatch) content = jsonMatch[0];
        const insight = JSON.parse(content);

        // Đính kèm số liệu thô để frontend hiển thị
        insight.stats = { avgIntake, target, totalBurned, daysWithFood, daysWithWorkout, weightChange };

        res.status(200).json({ success: true, data: insight });
    } catch (error) {
        console.error("WEEKLY INSIGHT ERROR:", error);
        res.status(500).json({ success: false, message: "Không thể tạo phân tích tuần" });
    }
};

