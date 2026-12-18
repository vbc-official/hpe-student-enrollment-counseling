import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
  "id": "365",
  "slug": "hpe-student-enrollment-counseling",
  "title": "Quy trình tư vấn tuyển sinh giáo dục minh bạch và hợp đồng đào tạo",
  "description": "Chuẩn hóa quy trình tư vấn tuyển sinh, kiểm tra đầu vào (Placement Test), công khai học phí - lộ trình và ký kết Hợp đồng đào tạo minh bạch nhằm tăng tỷ lệ chuyển đổi bền vững và loại bỏ rủi ro khiếu nại hoàn phí.",
  "category": "Y tế, Dược, Mỹ phẩm, TPCN & Giáo dục",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Thông tin các khóa học & Lộ trình",
      "detail": "Trình độ đầu vào, chuẩn đầu ra, tổng số giờ học, sĩ số lớp tối đa, giáo trình và điều kiện học lại."
    },
    {
      "field": "Bảng học phí & Chính sách ưu đãi",
      "detail": "Học phí niêm yết, các khoản phụ phí (giáo trình, lệ phí thi), chính sách trả góp và ưu đãi hợp lệ."
    },
    {
      "field": "Quy trình đánh giá đầu vào",
      "detail": "Bài kiểm tra trình độ (Placement Test) và phiếu phỏng vấn nhu cầu học viên."
    },
    {
      "field": "Mẫu Hợp đồng đào tạo hiện hành",
      "detail": "Các điều khoản về bảo lưu, chuyển lớp, hủy khóa học và hoàn trả học phí."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Tiếp nhận nhu cầu và thực hiện Đánh giá đầu vào (Placement Test)",
      "actions": [
        "Khai thác rõ mục tiêu học tập, quỹ thời gian tự học hàng tuần, ngân sách và lịch sử học tập trước đây của học viên/phụ huynh.",
        "Bắt buộc thực hiện bài kiểm tra năng lực đầu vào (Placement Test) trước khi xếp lớp; tuyệt đối không bán khóa học sai trình độ chỉ để chạy doanh số."
      ]
    },
    {
      "stepTitle": "Tư vấn lộ trình trung thực dựa trên dữ liệu và cam kết hai chiều",
      "actions": [
        "Trình bày lộ trình học phù hợp với kết quả test đầu vào, nêu rõ khối lượng bài tập tự học và tỷ lệ chuyên cần tối thiểu học viên phải đáp ứng.",
        "Loại bỏ mọi lời hứa 'cam kết đầu ra vô điều kiện'; nếu có chính sách học lại miễn phí khi chưa đạt đầu ra, phải nêu rõ 3 điều kiện đi kèm (chuyên cần >= 85%, nộp đủ bài tập, tham gia thi thử)."
      ]
    },
    {
      "stepTitle": "Công khai minh bạch tổng chi phí và Chính sách hoàn/bảo lưu",
      "actions": [
        "Thông báo rõ ràng tổng học phí, các khoản thu ngoài học phí (sách, đồng phục, phí thi chứng chỉ quốc tế) và lịch đóng phí trước khi nhận cọc.",
        "Giải thích trực tiếp 3 điều khoản quan trọng nhất: điều kiện bảo lưu tối đa bao lâu, phí chuyển nhượng (nếu có) và công thức hoàn phí nếu học viên nghỉ giữa chừng."
      ]
    },
    {
      "stepTitle": "Ký kết Hợp đồng đào tạo / Phiếu đăng ký và lưu bằng chứng xác nhận",
      "actions": [
        "Giao Hợp đồng đào tạo hoặc Điều khoản dịch vụ cho phụ huynh/học viên đọc kỹ và ký xác nhận (bản giấy hoặc e-Contract có OTP/Email xác nhận).",
        "Xuất hóa đơn/biên lai thu tiền hợp lệ ghi rõ tên khóa học, số buổi và mã hợp đồng."
      ]
    },
    {
      "stepTitle": "Bàn giao thông tin cho Bộ phận Giáo vụ (Academic Handover) và QA",
      "actions": [
        "Chuyển hồ sơ học viên (kết quả test đầu vào, mục tiêu, lưu ý đặc biệt) sang Giáo vụ trước ngày khai giảng để giảng viên nắm bắt.",
        "Bộ phận CSKH/QA gọi điện chào mừng (Welcome Call) sau buổi học đầu tiên để xác nhận lại kỳ vọng của học viên khớp với lời tư vấn."
      ]
    }
  ],
  "rules": [
    "Nguyên tắc Cam kết 2 chiều: Trung tâm cam kết chất lượng giảng dạy & hỗ trợ học lại <-> Học viên cam kết chuyên cần (thường >= 80-85%) & hoàn thành bài tập (>= 80%).",
    "Công thức minh bạch hoàn phí khi học viên đơn phương chấm dứt (tham khảo chuẩn bảo vệ người tiêu dùng): Số tiền hoàn = Học phí đã đóng - (Đơn giá/buổi x Số buổi đã học) - Phí quản lý/tài liệu đã cấp (nếu có quy định rõ trong hợp đồng).",
    "Cấm tuyệt đối: Nhân viên tư vấn tự ý hứa miệng ngoài hợp đồng bằng tin nhắn cá nhân; mọi cam kết đặc biệt phải ghi thành Phụ lục hợp đồng có dấu công ty."
  ],
  "pitfalls": [
    "Tư vấn viên ép khách hàng đóng tiền cọc giữ chỗ vội vàng mà không cho đọc điều khoản không hoàn cọc hoặc điều kiện học lại.",
    "Xếp học viên mất gốc vào lớp trình độ cao hơn để đủ sĩ số khai giảng, dẫn đến học viên bỏ học sau 2 tuần và khiếu nại đòi hoàn tiền.",
    "Thu học phí gói dài hạn (2-3 năm) nhưng không tách bạch lộ trình từng cấp độ và không có cơ chế giải quyết minh bạch khi đóng cửa cơ sở hoặc đổi lịch."
  ],
  "checklist": [
    "Quy trình tư vấn tuyển sinh 5 bước gắn liền với bài Placement Test bắt buộc.",
    "Bộ kịch bản tư vấn minh bạch và Danh sách các câu nói bị cấm (Do's & Don'ts) cho đội ngũ Admission.",
    "Mẫu Hợp đồng đào tạo / Điều khoản dịch vụ chuẩn Luật Bảo vệ quyền lợi người tiêu dùng 2023.",
    "Biểu mẫu Bàn giao học viên (Sale-to-Academic Handover) và Kịch bản Welcome Call kiểm tra chéo."
  ]
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
