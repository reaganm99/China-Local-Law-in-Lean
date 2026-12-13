import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第四十一条（节选）　卫生健康主管部门可以根据实际需要，调派非院前医疗急救救护车承担院前医疗急救任务。
同一办理主体的机构身份与可选事项记录
-/
def check_584a32c36a02_41 : Rule :=
  ⟨"卫生健康主管部门", "根据实际需要，调派非院前医疗急救救护车承担院前医疗急救任务", .permission⟩
theorem rule_584a32c36a02_41 (e : Evidence) :
    review check_584a32c36a02_41 e = finding check_584a32c36a02_41.role true ↔ e.sameCase = true ∧
    e.identity check_584a32c36a02_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_584a32c36a02_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_584a32c36a02_41.office check_584a32c36a02_41.remit = .yes :=
  seen_iff check_584a32c36a02_41 e
example : tests check_584a32c36a02_41 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
