import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《齐齐哈尔市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac54f7626fc
原文节选
第五条（节选）　市、县（市）区以及乡镇人民政府应当为违法建设治理工作提供经费保障。
机构身份与应办事项记录
-/
def check_8245e507c89a_5 : Rule :=
  ⟨"市、县（市）区以及乡镇人民政府", "为违法建设治理工作提供经费保障", .duty⟩
theorem rule_8245e507c89a_5 (e : Evidence) :
    review check_8245e507c89a_5 e = finding check_8245e507c89a_5.role true ↔ e.sameCase = true ∧
    e.identity check_8245e507c89a_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8245e507c89a_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8245e507c89a_5.office check_8245e507c89a_5.remit = .yes :=
  seen_iff check_8245e507c89a_5 e
example : tests check_8245e507c89a_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
