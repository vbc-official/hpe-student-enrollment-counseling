#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="365"
SKILL_SLUG="hpe-student-enrollment-counseling"
REPO_URL="https://github.com/vbc-official/hpe-student-enrollment-counseling.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Thông tin các khóa học & Lộ trình" "Trình độ đầu vào, chuẩn đầu ra, tổng số giờ học, sĩ số lớp tối đa, giáo trình và điều kiện học lại."
  printf '  - %s: %s\n' "Bảng học phí & Chính sách ưu đãi" "Học phí niêm yết, các khoản phụ phí (giáo trình, lệ phí thi), chính sách trả góp và ưu đãi hợp lệ."
  printf '  - %s: %s\n' "Quy trình đánh giá đầu vào" "Bài kiểm tra trình độ (Placement Test) và phiếu phỏng vấn nhu cầu học viên."
  printf '  - %s: %s\n' "Mẫu Hợp đồng đào tạo hiện hành" "Các điều khoản về bảo lưu, chuyển lớp, hủy khóa học và hoàn trả học phí."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Quy trình tư vấn tuyển sinh 5 bước gắn liền với bài Placement Test bắt buộc."
  printf '%s\n' "2. [ ] Bộ kịch bản tư vấn minh bạch và Danh sách các câu nói bị cấm (Do's & Don'ts) cho đội ngũ Admission."
  printf '%s\n' "3. [ ] Mẫu Hợp đồng đào tạo / Điều khoản dịch vụ chuẩn Luật Bảo vệ quyền lợi người tiêu dùng 2023."
  printf '%s\n' "4. [ ] Biểu mẫu Bàn giao học viên (Sale-to-Academic Handover) và Kịch bản Welcome Call kiểm tra chéo."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
