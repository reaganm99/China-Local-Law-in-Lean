import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第二十六条（节选）　公证机构根据当事人的申请，依法办理合同、继承、亲属关系、财产分割、证据保全等公证，及时明确权利义务，预防和减少纠纷的发生。
分句明示机构与承办事项
-/
def check_4a84919ae7a7_26 : Rule :=
  ⟨"公证机构", "根据当事人的申请，依法办理合同、继承、亲属关系、财产分割、证据保全等公证，及时明确权利义务，预防和减少纠纷的发生", .responsible⟩
theorem rule_4a84919ae7a7_26 (e : Evidence) :
    review check_4a84919ae7a7_26 e = finding check_4a84919ae7a7_26.role true ↔ e.sameCase = true ∧
    e.identity check_4a84919ae7a7_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4a84919ae7a7_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4a84919ae7a7_26.office check_4a84919ae7a7_26.remit = .yes :=
  seen_iff check_4a84919ae7a7_26 e
example : tests check_4a84919ae7a7_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
