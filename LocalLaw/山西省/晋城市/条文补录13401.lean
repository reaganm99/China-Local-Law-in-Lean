import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第四十七条（节选）　市、县（市、区）人民政府可以依据本条例制定具体实施办法。
机构身份与可选事项记录
-/
def check_efc1c5e5ae5d_47 : Rule :=
  ⟨"市、县（市、区）人民政府", "依据本条例制定具体实施办法", .permission⟩
theorem rule_efc1c5e5ae5d_47 (e : Evidence) :
    review check_efc1c5e5ae5d_47 e = finding check_efc1c5e5ae5d_47.role true ↔ e.sameCase = true ∧
    e.identity check_efc1c5e5ae5d_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_efc1c5e5ae5d_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_efc1c5e5ae5d_47.office check_efc1c5e5ae5d_47.remit = .yes :=
  seen_iff check_efc1c5e5ae5d_47 e
example : tests check_efc1c5e5ae5d_47 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文节选
第三十六条（节选）　市、县（市、区）人民政府可以依据本条例制定具体实施办法。
机构身份与可选事项记录
-/
def check_e810d1c5a589_36 : Rule :=
  ⟨"市、县（市、区）人民政府", "依据本条例制定具体实施办法", .permission⟩
theorem rule_e810d1c5a589_36 (e : Evidence) :
    review check_e810d1c5a589_36 e = finding check_e810d1c5a589_36.role true ↔ e.sameCase = true ∧
    e.identity check_e810d1c5a589_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e810d1c5a589_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e810d1c5a589_36.office check_e810d1c5a589_36.remit = .yes :=
  seen_iff check_e810d1c5a589_36 e
example : tests check_e810d1c5a589_36 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当按照“谁保护、谁受益”的原则，多渠道筹集资金，建立健全饮用水水源生态保护补偿机制。
机构身份与应办事项记录
-/
def check_597826c4111f_23 : Rule :=
  ⟨"市、县（市、区）人民政府", "按照“谁保护、谁受益”的原则，多渠道筹集资金，建立健全饮用水水源生态保护补偿机制", .duty⟩
theorem rule_597826c4111f_23 (e : Evidence) :
    review check_597826c4111f_23 e = finding check_597826c4111f_23.role true ↔ e.sameCase = true ∧
    e.identity check_597826c4111f_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_597826c4111f_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_597826c4111f_23.office check_597826c4111f_23.remit = .yes :=
  seen_iff check_597826c4111f_23 e
example : tests check_597826c4111f_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
