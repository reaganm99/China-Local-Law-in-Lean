import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宜昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb0818016812f239660173
原文节选
第三条（节选）　县级以上人民政府发展和改革、城市管理、财政、应急管理、生态环境、规划等主管部门依据各自职责，协同做好电动自行车管理工作。
明示公共机构与工作事项核对
-/
def check_86e94c4effaf_3 : Rule :=
  ⟨"县级以上人民政府发展和改革、城市管理、财政、应急管理、生态环境、规划等主管部门", "依据各自职责，协同做好电动自行车管理工作", .responsible⟩
theorem rule_86e94c4effaf_3 (e : Evidence) :
    review check_86e94c4effaf_3 e = finding check_86e94c4effaf_3.role true ↔ e.sameCase = true ∧
    e.identity check_86e94c4effaf_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_86e94c4effaf_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_86e94c4effaf_3.office check_86e94c4effaf_3.remit = .yes :=
  seen_iff check_86e94c4effaf_3 e
example : tests check_86e94c4effaf_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
