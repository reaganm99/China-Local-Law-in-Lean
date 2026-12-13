import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《无锡市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2
原文节选
第十六条（节选）　市、县级市、区人民政府及其有关部门应当平等对待线上线下体育经营活动，支持发展“互联网+体育”的服务新模式，引导线上消费、定制消费、智能消费，支持建设智慧体育示范场馆，培育发展云健身、云赛事、线上培训等新业态。
机构身份与应办事项记录
-/
def check_5ca36d02107e_16 : Rule :=
  ⟨"市、县级市、区人民政府及其有关部门", "平等对待线上线下体育经营活动，支持发展“互联网+体育”的服务新模式，引导线上消费、定制消费、智能消费，支持建设智慧体育示范场馆，培育发展云健身、云赛事、线上培训等新业态", .duty⟩
theorem rule_5ca36d02107e_16 (e : Evidence) :
    review check_5ca36d02107e_16 e = finding check_5ca36d02107e_16.role true ↔ e.sameCase = true ∧
    e.identity check_5ca36d02107e_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5ca36d02107e_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5ca36d02107e_16.office check_5ca36d02107e_16.remit = .yes :=
  seen_iff check_5ca36d02107e_16 e
example : tests check_5ca36d02107e_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第八条（节选）　市人民代表大会及其常务委员会负责立法工作的组织协调，发挥在立法工作中的主导作用。
机构身份与职责记录
-/
def check_277a9dd402aa_8 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "立法工作的组织协调，发挥在立法工作中的主导作用", .responsible⟩
theorem rule_277a9dd402aa_8 (e : Evidence) :
    review check_277a9dd402aa_8 e = finding check_277a9dd402aa_8.role true ↔ e.sameCase = true ∧
    e.identity check_277a9dd402aa_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_277a9dd402aa_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_277a9dd402aa_8.office check_277a9dd402aa_8.remit = .yes :=
  seen_iff check_277a9dd402aa_8 e
example : tests check_277a9dd402aa_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
