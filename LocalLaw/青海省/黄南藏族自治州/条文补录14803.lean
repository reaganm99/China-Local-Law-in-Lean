import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第十三条（节选）　州、县（市）人民政府应当按照相关法律法规规定，加强对本行政区域入河（湖）排污口设置的监督管理。
机构身份与应办事项记录
-/
def check_77c69c4c8cf1_13 : Rule :=
  ⟨"州、县（市）人民政府", "按照相关法律法规规定，加强对本行政区域入河（湖）排污口设置的监督管理", .duty⟩
theorem rule_77c69c4c8cf1_13 (e : Evidence) :
    review check_77c69c4c8cf1_13 e = finding check_77c69c4c8cf1_13.role true ↔ e.sameCase = true ∧
    e.identity check_77c69c4c8cf1_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_77c69c4c8cf1_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_77c69c4c8cf1_13.office check_77c69c4c8cf1_13.remit = .yes :=
  seen_iff check_77c69c4c8cf1_13 e
example : tests check_77c69c4c8cf1_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
