import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文节选
第二十七条（节选）　公安机关负责组织设立犬只留检场所。
分句明示机构与承办事项
-/
def check_3d12b3eb342e_27 : Rule :=
  ⟨"公安机关", "负责组织设立犬只留检场所", .responsible⟩
theorem rule_3d12b3eb342e_27 (e : Evidence) :
    review check_3d12b3eb342e_27 e = finding check_3d12b3eb342e_27.role true ↔ e.sameCase = true ∧
    e.identity check_3d12b3eb342e_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3d12b3eb342e_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3d12b3eb342e_27.office check_3d12b3eb342e_27.remit = .yes :=
  seen_iff check_3d12b3eb342e_27 e
example : tests check_3d12b3eb342e_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
