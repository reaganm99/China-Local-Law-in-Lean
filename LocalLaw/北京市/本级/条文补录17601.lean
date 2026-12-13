import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第六条（节选）　司法行政部门负责统筹、协调、指导戒毒管理机关做好戒毒工作；
同一办理主体的机构身份与职责记录
-/
def check_ea0d759128f0_6 : Rule :=
  ⟨"司法行政部门", "统筹、协调、指导戒毒管理机关做好戒毒工作", .responsible⟩
theorem rule_ea0d759128f0_6 (e : Evidence) :
    review check_ea0d759128f0_6 e = finding check_ea0d759128f0_6.role true ↔ e.sameCase = true ∧
    e.identity check_ea0d759128f0_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ea0d759128f0_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ea0d759128f0_6.office check_ea0d759128f0_6.remit = .yes :=
  seen_iff check_ea0d759128f0_6 e
example : tests check_ea0d759128f0_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第三十四条（节选）　公安机关、司法行政部门应当设立专门的强制隔离戒毒场所，或者指定强制隔离戒毒场所开辟专门区域，接收病残吸毒人员，并配备相应的医疗设施和安保、医务人员。
同一办理主体的机构身份与应办事项记录
-/
def check_ea0d759128f0_34 : Rule :=
  ⟨"公安机关、司法行政部门", "设立专门的强制隔离戒毒场所，或者指定强制隔离戒毒场所开辟专门区域，接收病残吸毒人员，并配备相应的医疗设施和安保、医务人员", .duty⟩
theorem rule_ea0d759128f0_34 (e : Evidence) :
    review check_ea0d759128f0_34 e = finding check_ea0d759128f0_34.role true ↔ e.sameCase = true ∧
    e.identity check_ea0d759128f0_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ea0d759128f0_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ea0d759128f0_34.office check_ea0d759128f0_34.remit = .yes :=
  seen_iff check_ea0d759128f0_34 e
example : tests check_ea0d759128f0_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
