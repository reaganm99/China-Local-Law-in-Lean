import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文节选
第二十四条（节选）　爱国卫生工作机构负责开展病媒生物预防控制的无偿技术指导和专业培训工作。
同一办理主体的机构身份与职责记录
-/
def check_0efe65f382f1_24 : Rule :=
  ⟨"爱国卫生工作机构", "开展病媒生物预防控制的无偿技术指导和专业培训工作", .responsible⟩
theorem rule_0efe65f382f1_24 (e : Evidence) :
    review check_0efe65f382f1_24 e = finding check_0efe65f382f1_24.role true ↔ e.sameCase = true ∧
    e.identity check_0efe65f382f1_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0efe65f382f1_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0efe65f382f1_24.office check_0efe65f382f1_24.remit = .yes :=
  seen_iff check_0efe65f382f1_24 e
example : tests check_0efe65f382f1_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
