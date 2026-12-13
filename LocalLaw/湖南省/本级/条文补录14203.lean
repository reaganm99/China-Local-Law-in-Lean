import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第五十八条（节选）　省人民政府应当组织有关部门对条例中省科学技术奖奖项设置、科技成果先试用后转化、新产品研发和应用支持等需要进一步明确的问题在条例通过之日起一年内作出具体规定。
机构身份与应办事项记录
-/
def check_93489db5f353_58 : Rule :=
  ⟨"省人民政府", "组织有关部门对条例中省科学技术奖奖项设置、科技成果先试用后转化、新产品研发和应用支持等需要进一步明确的问题在条例通过之日起一年内作出具体规定", .duty⟩
theorem rule_93489db5f353_58 (e : Evidence) :
    review check_93489db5f353_58 e = finding check_93489db5f353_58.role true ↔ e.sameCase = true ∧
    e.identity check_93489db5f353_58.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_93489db5f353_58.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_93489db5f353_58.office check_93489db5f353_58.remit = .yes :=
  seen_iff check_93489db5f353_58 e
example : tests check_93489db5f353_58 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
