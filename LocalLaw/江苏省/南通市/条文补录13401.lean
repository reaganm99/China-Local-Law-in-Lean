import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第二十二条（节选）　市、县（市、区）人民政府以及有关部门应当创新政务服务方式，实行政务服务事项清单管理，加强业务协同，强化公共数据共享应用，实行政务服务“马上办、网上办、就近办、一次办、自助办”，构建标准化、规范化、便利化的政务服务体系。
机构身份与应办事项记录
-/
def check_2def7840c361_22 : Rule :=
  ⟨"市、县（市、区）人民政府以及有关部门", "创新政务服务方式，实行政务服务事项清单管理，加强业务协同，强化公共数据共享应用，实行政务服务“马上办、网上办、就近办、一次办、自助办”，构建标准化、规范化、便利化的政务服务体系", .duty⟩
theorem rule_2def7840c361_22 (e : Evidence) :
    review check_2def7840c361_22 e = finding check_2def7840c361_22.role true ↔ e.sameCase = true ∧
    e.identity check_2def7840c361_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2def7840c361_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2def7840c361_22.office check_2def7840c361_22.remit = .yes :=
  seen_iff check_2def7840c361_22 e
example : tests check_2def7840c361_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第四十一条（节选）　海关、商务、税务、海事、边检等部门应当推动口岸和国际贸易领域等相关业务通过国际贸易“单一窗口”办理。
机构身份与应办事项记录
-/
def check_2def7840c361_41 : Rule :=
  ⟨"海关、商务、税务、海事、边检等部门", "推动口岸和国际贸易领域等相关业务通过国际贸易“单一窗口”办理", .duty⟩
theorem rule_2def7840c361_41 (e : Evidence) :
    review check_2def7840c361_41 e = finding check_2def7840c361_41.role true ↔ e.sameCase = true ∧
    e.identity check_2def7840c361_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2def7840c361_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2def7840c361_41.office check_2def7840c361_41.remit = .yes :=
  seen_iff check_2def7840c361_41 e
example : tests check_2def7840c361_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第二十条（节选）　市、县（市、区）人民政府应当聚焦重点产业和紧缺人才，制定和实施科技人才发展规划，培育壮大创新型、应用型、技能型人才队伍，对入选省“双创人才”、市“江海英才”等计划的科技人才给予政策支持。
机构身份与应办事项记录
-/
def check_84f95c50e780_20 : Rule :=
  ⟨"市、县（市、区）人民政府", "聚焦重点产业和紧缺人才，制定和实施科技人才发展规划，培育壮大创新型、应用型、技能型人才队伍，对入选省“双创人才”、市“江海英才”等计划的科技人才给予政策支持", .duty⟩
theorem rule_84f95c50e780_20 (e : Evidence) :
    review check_84f95c50e780_20 e = finding check_84f95c50e780_20.role true ↔ e.sameCase = true ∧
    e.identity check_84f95c50e780_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84f95c50e780_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84f95c50e780_20.office check_84f95c50e780_20.remit = .yes :=
  seen_iff check_84f95c50e780_20 e
example : tests check_84f95c50e780_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
