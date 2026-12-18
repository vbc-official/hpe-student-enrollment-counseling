<#
.SYNOPSIS
PowerShell runner for standalone skill repository hpe-student-enrollment-counseling.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/hpe-student-enrollment-counseling'
)

$ErrorActionPreference = 'Stop'
$SkillId = '365'
$SkillSlug = 'hpe-student-enrollment-counseling'
$RepoUrl = 'https://github.com/vbc-official/hpe-student-enrollment-counseling.git'

$RequiredInputs = @(
    @{ Field = 'Thông tin các khóa học & Lộ trình'; Detail = 'Trình độ đầu vào, chuẩn đầu ra, tổng số giờ học, sĩ số lớp tối đa, giáo trình và điều kiện học lại.' },
    @{ Field = 'Bảng học phí & Chính sách ưu đãi'; Detail = 'Học phí niêm yết, các khoản phụ phí (giáo trình, lệ phí thi), chính sách trả góp và ưu đãi hợp lệ.' },
    @{ Field = 'Quy trình đánh giá đầu vào'; Detail = 'Bài kiểm tra trình độ (Placement Test) và phiếu phỏng vấn nhu cầu học viên.' },
    @{ Field = 'Mẫu Hợp đồng đào tạo hiện hành'; Detail = 'Các điều khoản về bảo lưu, chuyển lớp, hủy khóa học và hoàn trả học phí.' }
)
$Checklist = @(
    'Quy trình tư vấn tuyển sinh 5 bước gắn liền với bài Placement Test bắt buộc.',
    'Bộ kịch bản tư vấn minh bạch và Danh sách các câu nói bị cấm (Do''s & Don''ts) cho đội ngũ Admission.',
    'Mẫu Hợp đồng đào tạo / Điều khoản dịch vụ chuẩn Luật Bảo vệ quyền lợi người tiêu dùng 2023.',
    'Biểu mẫu Bàn giao học viên (Sale-to-Academic Handover) và Kịch bản Welcome Call kiểm tra chéo.'
)

$WorkflowSteps = @(
    @{ Step = 'Tiếp nhận nhu cầu và thực hiện Đánh giá đầu vào (Placement Test)'; Actions = @('Khai thác rõ mục tiêu học tập, quỹ thời gian tự học hàng tuần, ngân sách và lịch sử học tập trước đây của học viên/phụ huynh.', 'Bắt buộc thực hiện bài kiểm tra năng lực đầu vào (Placement Test) trước khi xếp lớp; tuyệt đối không bán khóa học sai trình độ chỉ để chạy doanh số.') },
    @{ Step = 'Tư vấn lộ trình trung thực dựa trên dữ liệu và cam kết hai chiều'; Actions = @('Trình bày lộ trình học phù hợp với kết quả test đầu vào, nêu rõ khối lượng bài tập tự học và tỷ lệ chuyên cần tối thiểu học viên phải đáp ứng.', 'Loại bỏ mọi lời hứa ''cam kết đầu ra vô điều kiện''; nếu có chính sách học lại miễn phí khi chưa đạt đầu ra, phải nêu rõ 3 điều kiện đi kèm (chuyên cần >= 85%, nộp đủ bài tập, tham gia thi thử).') },
    @{ Step = 'Công khai minh bạch tổng chi phí và Chính sách hoàn/bảo lưu'; Actions = @('Thông báo rõ ràng tổng học phí, các khoản thu ngoài học phí (sách, đồng phục, phí thi chứng chỉ quốc tế) và lịch đóng phí trước khi nhận cọc.', 'Giải thích trực tiếp 3 điều khoản quan trọng nhất: điều kiện bảo lưu tối đa bao lâu, phí chuyển nhượng (nếu có) và công thức hoàn phí nếu học viên nghỉ giữa chừng.') },
    @{ Step = 'Ký kết Hợp đồng đào tạo / Phiếu đăng ký và lưu bằng chứng xác nhận'; Actions = @('Giao Hợp đồng đào tạo hoặc Điều khoản dịch vụ cho phụ huynh/học viên đọc kỹ và ký xác nhận (bản giấy hoặc e-Contract có OTP/Email xác nhận).', 'Xuất hóa đơn/biên lai thu tiền hợp lệ ghi rõ tên khóa học, số buổi và mã hợp đồng.') },
    @{ Step = 'Bàn giao thông tin cho Bộ phận Giáo vụ (Academic Handover) và QA'; Actions = @('Chuyển hồ sơ học viên (kết quả test đầu vào, mục tiêu, lưu ý đặc biệt) sang Giáo vụ trước ngày khai giảng để giảng viên nắm bắt.', 'Bộ phận CSKH/QA gọi điện chào mừng (Welcome Call) sau buổi học đầu tiên để xác nhận lại kỳ vọng của học viên khớp với lời tư vấn.') }
)
$Rules = @(
    'Nguyên tắc Cam kết 2 chiều: Trung tâm cam kết chất lượng giảng dạy & hỗ trợ học lại <-> Học viên cam kết chuyên cần (thường >= 80-85%) & hoàn thành bài tập (>= 80%).',
    'Công thức minh bạch hoàn phí khi học viên đơn phương chấm dứt (tham khảo chuẩn bảo vệ người tiêu dùng): Số tiền hoàn = Học phí đã đóng - (Đơn giá/buổi x Số buổi đã học) - Phí quản lý/tài liệu đã cấp (nếu có quy định rõ trong hợp đồng).',
    'Cấm tuyệt đối: Nhân viên tư vấn tự ý hứa miệng ngoài hợp đồng bằng tin nhắn cá nhân; mọi cam kết đặc biệt phải ghi thành Phụ lục hợp đồng có dấu công ty.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Quy trình tư vấn tuyển sinh giáo dục minh bạch và hợp đồng đào tạo'
            Category = 'Y tế, Dược, Mỹ phẩm, TPCN & Giáo dục'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
