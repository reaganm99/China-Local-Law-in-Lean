import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第七条（节选）　上级人民政府对所属部门和下级人民政府年度消防安全责任制落实情况进行检查，检查结果纳入政府年度工作考核内容。
明示公共机构与工作事项核对
-/
def check_d236f17a97c9_7 : Rule :=
  ⟨"上级人民政府", "对所属部门和下级人民政府年度消防安全责任制落实情况进行检查，检查结果纳入政府年度工作考核内容", .responsible⟩
theorem rule_d236f17a97c9_7 (e : Evidence) :
    review check_d236f17a97c9_7 e = finding check_d236f17a97c9_7.role true ↔ e.sameCase = true ∧
    e.identity check_d236f17a97c9_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d236f17a97c9_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d236f17a97c9_7.office check_d236f17a97c9_7.remit = .yes :=
  seen_iff check_d236f17a97c9_7 e
example : tests check_d236f17a97c9_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《合肥市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845a43a04e3
原文节选
第十四条（节选）　居民委员会、村民委员会对社会治安综合治理实行主任负责制，或确定专人负责。
明示公共机构与工作事项核对
-/
def check_4938627d94e0_14 : Rule :=
  ⟨"居民委员会、村民委员会", "对社会治安综合治理实行主任负责制，或确定专人负责", .responsible⟩
theorem rule_4938627d94e0_14 (e : Evidence) :
    review check_4938627d94e0_14 e = finding check_4938627d94e0_14.role true ↔ e.sameCase = true ∧
    e.identity check_4938627d94e0_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4938627d94e0_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4938627d94e0_14.office check_4938627d94e0_14.remit = .yes :=
  seen_iff check_4938627d94e0_14 e
example : tests check_4938627d94e0_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
