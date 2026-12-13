import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文节选
第五条（节选）　市、县（市、区）人民政府市场监督管理、自然资源规划、生态环境、应急管理、商务、卫生健康、公安和城市管理等行政管理部门在各自职责范围内负责生猪屠宰活动和生猪产品经营的相关管理工作。
同一办理主体的机构身份与职责记录
-/
def check_a2b58e7ec9d4_5 : Rule :=
  ⟨"市、县（市、区）人民政府市场监督管理、自然资源规划、生态环境、应急管理、商务、卫生健康、公安和城市管理等行政管理部门", "生猪屠宰活动和生猪产品经营的相关管理工作", .responsible⟩
theorem rule_a2b58e7ec9d4_5 (e : Evidence) :
    review check_a2b58e7ec9d4_5 e = finding check_a2b58e7ec9d4_5.role true ↔ e.sameCase = true ∧
    e.identity check_a2b58e7ec9d4_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a2b58e7ec9d4_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a2b58e7ec9d4_5.office check_a2b58e7ec9d4_5.remit = .yes :=
  seen_iff check_a2b58e7ec9d4_5 e
example : tests check_a2b58e7ec9d4_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
