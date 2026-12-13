import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《金华市“后陈经验”传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be49115af212c
原文节选
第四条（节选）　基层群众自治指导监督部门负责做好相关日常工作。
机构身份与职责记录
-/
def check_57f679e08763_4 : Rule :=
  ⟨"基层群众自治指导监督部门", "做好相关日常工作", .responsible⟩
theorem rule_57f679e08763_4 (e : Evidence) :
    review check_57f679e08763_4 e = finding check_57f679e08763_4.role true ↔ e.sameCase = true ∧
    e.identity check_57f679e08763_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_57f679e08763_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_57f679e08763_4.office check_57f679e08763_4.remit = .yes :=
  seen_iff check_57f679e08763_4 e
example : tests check_57f679e08763_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《金华市“后陈经验”传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be49115af212c
原文节选
第十六条（节选）　人民法院、人民检察院应当发挥司法监督作用，采用司法建议、检察建议等监督方式，保障“后陈经验”传承发展。
机构身份与应办事项记录
-/
def check_57f679e08763_16 : Rule :=
  ⟨"人民法院、人民检察院", "发挥司法监督作用，采用司法建议、检察建议等监督方式，保障“后陈经验”传承发展", .duty⟩
theorem rule_57f679e08763_16 (e : Evidence) :
    review check_57f679e08763_16 e = finding check_57f679e08763_16.role true ↔ e.sameCase = true ∧
    e.identity check_57f679e08763_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_57f679e08763_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_57f679e08763_16.office check_57f679e08763_16.remit = .yes :=
  seen_iff check_57f679e08763_16 e
example : tests check_57f679e08763_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
