import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第七条（节选）　市城建档案馆负责跨区、县（市）建设工程档案的接收和管理。
同一办理主体的机构身份与职责记录
-/
def check_0567c9cbefc0_7 : Rule :=
  ⟨"市城建档案馆", "跨区、县（市）建设工程档案的接收和管理", .responsible⟩
theorem rule_0567c9cbefc0_7 (e : Evidence) :
    review check_0567c9cbefc0_7 e = finding check_0567c9cbefc0_7.role true ↔ e.sameCase = true ∧
    e.identity check_0567c9cbefc0_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0567c9cbefc0_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0567c9cbefc0_7.office check_0567c9cbefc0_7.remit = .yes :=
  seen_iff check_0567c9cbefc0_7 e
example : tests check_0567c9cbefc0_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文节选
第七条（节选）　综合档案馆负责收集和永久保管本地区多种门类的档案，并向社会提供利用。
同一办理主体的机构身份与职责记录
-/
def check_f70145dd7620_7 : Rule :=
  ⟨"综合档案馆", "收集和永久保管本地区多种门类的档案，并向社会提供利用", .responsible⟩
theorem rule_f70145dd7620_7 (e : Evidence) :
    review check_f70145dd7620_7 e = finding check_f70145dd7620_7.role true ↔ e.sameCase = true ∧
    e.identity check_f70145dd7620_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f70145dd7620_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f70145dd7620_7.office check_f70145dd7620_7.remit = .yes :=
  seen_iff check_f70145dd7620_7 e
example : tests check_f70145dd7620_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文节选
第八条（节选）　部门档案馆负责收集和长期保管本部门及其所属机构形成的档案，并在一定范围内提供利用。
同一办理主体的机构身份与职责记录
-/
def check_f70145dd7620_8 : Rule :=
  ⟨"部门档案馆", "收集和长期保管本部门及其所属机构形成的档案，并在一定范围内提供利用", .responsible⟩
theorem rule_f70145dd7620_8 (e : Evidence) :
    review check_f70145dd7620_8 e = finding check_f70145dd7620_8.role true ↔ e.sameCase = true ∧
    e.identity check_f70145dd7620_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f70145dd7620_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f70145dd7620_8.office check_f70145dd7620_8.remit = .yes :=
  seen_iff check_f70145dd7620_8 e
example : tests check_f70145dd7620_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
