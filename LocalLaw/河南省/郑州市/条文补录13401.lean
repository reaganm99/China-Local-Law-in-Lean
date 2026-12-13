import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第五条（节选）　各级工会会员大会或会员代表大会有权撤换或者罢免其所选举的代表或者工会委员会组成人员。
机构身份与权利行使记录
-/
def check_f4fa7755f77a_5 : Rule :=
  ⟨"各级工会会员大会或会员代表大会", "撤换或者罢免其所选举的代表或者工会委员会组成人员", .entitlement⟩
theorem rule_f4fa7755f77a_5 (e : Evidence) :
    review check_f4fa7755f77a_5 e = finding check_f4fa7755f77a_5.role true ↔ e.sameCase = true ∧
    e.identity check_f4fa7755f77a_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f4fa7755f77a_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f4fa7755f77a_5.office check_f4fa7755f77a_5.remit = .yes :=
  seen_iff check_f4fa7755f77a_5 e
example : tests check_f4fa7755f77a_5 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《郑州市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f13917d6
原文节选
第六条（节选）　市、县（市、区）人民政府教育督导机构代表本级人民政府负责本辖区内的教育督导工作，在业务上接受上级教育督导机构的指导。
机构身份与职责记录
-/
def check_e4da6c259e93_6 : Rule :=
  ⟨"市、县（市、区）人民政府教育督导机构代表本级人民政府", "本辖区内的教育督导工作，在业务上接受上级教育督导机构的指导", .responsible⟩
theorem rule_e4da6c259e93_6 (e : Evidence) :
    review check_e4da6c259e93_6 e = finding check_e4da6c259e93_6.role true ↔ e.sameCase = true ∧
    e.identity check_e4da6c259e93_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e4da6c259e93_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e4da6c259e93_6.office check_e4da6c259e93_6.remit = .yes :=
  seen_iff check_e4da6c259e93_6 e
example : tests check_e4da6c259e93_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
