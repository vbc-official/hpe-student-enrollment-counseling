#!/usr/bin/env python3
"""Python runner and input validator for hpe-student-enrollment-counseling."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
