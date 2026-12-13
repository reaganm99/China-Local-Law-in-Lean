import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《岳阳市政府投资建设领域反铺张浪费规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa56f183931
原文节选
第十二条（节选）　市人民政府应当在本规定施行之日起一年内制定具体实施办法。
机构身份与应办事项记录
-/
def check_6c7936260416_12 : Rule :=
  ⟨"市人民政府", "在本规定施行之日起一年内制定具体实施办法", .duty⟩
theorem rule_6c7936260416_12 (e : Evidence) :
    review check_6c7936260416_12 e = finding check_6c7936260416_12.role true ↔ e.sameCase = true ∧
    e.identity check_6c7936260416_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6c7936260416_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6c7936260416_12.office check_6c7936260416_12.remit = .yes :=
  seen_iff check_6c7936260416_12 e
example : tests check_6c7936260416_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
