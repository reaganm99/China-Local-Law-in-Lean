import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第二十六条（节选）　市人民代表大会会议应当推广和运用现代信息技术，推进会议文件资料电子化，提高会议的信息化水平，必要时采用网络视频等方式为代表履职提供便利和服务。
机构身份与应办事项记录
-/
def check_b6a7b4277352_26 : Rule :=
  ⟨"市人民代表大会会议", "推广和运用现代信息技术，推进会议文件资料电子化，提高会议的信息化水平，必要时采用网络视频等方式为代表履职提供便利和服务", .duty⟩
theorem rule_b6a7b4277352_26 (e : Evidence) :
    review check_b6a7b4277352_26 e = finding check_b6a7b4277352_26.role true ↔ e.sameCase = true ∧
    e.identity check_b6a7b4277352_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b6a7b4277352_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b6a7b4277352_26.office check_b6a7b4277352_26.remit = .yes :=
  seen_iff check_b6a7b4277352_26 e
example : tests check_b6a7b4277352_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
