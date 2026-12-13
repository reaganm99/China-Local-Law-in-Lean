import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《安庆市乡村民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36
原文节选
第十五条（节选）　市、县（市）、区人民政府应当推进乡村民宿经营者采用“民宿+”模式，延伸乡村民宿产业发展链条。
机构身份与应办事项记录
-/
def check_f379102c28b8_15 : Rule :=
  ⟨"市、县（市）、区人民政府", "推进乡村民宿经营者采用“民宿+”模式，延伸乡村民宿产业发展链条", .duty⟩
theorem rule_f379102c28b8_15 (e : Evidence) :
    review check_f379102c28b8_15 e = finding check_f379102c28b8_15.role true ↔ e.sameCase = true ∧
    e.identity check_f379102c28b8_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f379102c28b8_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f379102c28b8_15.office check_f379102c28b8_15.remit = .yes :=
  seen_iff check_f379102c28b8_15 e
example : tests check_f379102c28b8_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
