import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《大同市大清河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1
原文节选
第四条（节选）　市、流域内县人民政府负责大清河流域生态修复与保护的组织、管理、协调和监督，将流域生态修复与保护工作纳入国民经济和社会发展规划，将流域生态修复与保护资金纳入同级财政预算。
机构身份与职责记录
-/
def check_347b81e41c5a_4 : Rule :=
  ⟨"市、流域内县人民政府", "大清河流域生态修复与保护的组织、管理、协调和监督，将流域生态修复与保护工作纳入国民经济和社会发展规划，将流域生态修复与保护资金纳入同级财政预算", .responsible⟩
theorem rule_347b81e41c5a_4 (e : Evidence) :
    review check_347b81e41c5a_4 e = finding check_347b81e41c5a_4.role true ↔ e.sameCase = true ∧
    e.identity check_347b81e41c5a_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_347b81e41c5a_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_347b81e41c5a_4.office check_347b81e41c5a_4.remit = .yes :=
  seen_iff check_347b81e41c5a_4 e
example : tests check_347b81e41c5a_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《大同市户外广告管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66
原文节选
第二十四条（节选）　公民和组织有权对违反户外广告管理规定的行为进行举报，有关机关查证属实后，应对举报者给予奖励。
机构身份与权利行使记录
-/
def check_bb825c5980f3_24 : Rule :=
  ⟨"公民和组织", "对违反户外广告管理规定的行为进行举报，有关机关查证属实后，应对举报者给予奖励", .entitlement⟩
theorem rule_bb825c5980f3_24 (e : Evidence) :
    review check_bb825c5980f3_24 e = finding check_bb825c5980f3_24.role true ↔ e.sameCase = true ∧
    e.identity check_bb825c5980f3_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bb825c5980f3_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bb825c5980f3_24.office check_bb825c5980f3_24.remit = .yes :=
  seen_iff check_bb825c5980f3_24 e
example : tests check_bb825c5980f3_24 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文节选
第四条（节选）　市、县（区）档案主管部门负责本行政区域内的档案管理工作，对本行政区域内机关、团体、企业事业单位和其他组织的档案工作实行监督和指导。
机构身份与职责记录
-/
def check_ce4ce292a7cb_4 : Rule :=
  ⟨"市、县（区）档案主管部门", "本行政区域内的档案管理工作，对本行政区域内机关、团体、企业事业单位和其他组织的档案工作实行监督和指导", .responsible⟩
theorem rule_ce4ce292a7cb_4 (e : Evidence) :
    review check_ce4ce292a7cb_4 e = finding check_ce4ce292a7cb_4.role true ↔ e.sameCase = true ∧
    e.identity check_ce4ce292a7cb_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ce4ce292a7cb_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ce4ce292a7cb_4.office check_ce4ce292a7cb_4.remit = .yes :=
  seen_iff check_ce4ce292a7cb_4 e
example : tests check_ce4ce292a7cb_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
