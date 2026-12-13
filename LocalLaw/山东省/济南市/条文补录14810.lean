import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第九条（节选）　市、县（区）人民政府应当将城乡规划的编制和管理经费纳入本级财政预算。
机构身份与应办事项记录
-/
def check_e171b07aa5df_9 : Rule :=
  ⟨"市、县（区）人民政府", "将城乡规划的编制和管理经费纳入本级财政预算", .duty⟩
theorem rule_e171b07aa5df_9 (e : Evidence) :
    review check_e171b07aa5df_9 e = finding check_e171b07aa5df_9.role true ↔ e.sameCase = true ∧
    e.identity check_e171b07aa5df_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e171b07aa5df_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e171b07aa5df_9.office check_e171b07aa5df_9.remit = .yes :=
  seen_iff check_e171b07aa5df_9 e
example : tests check_e171b07aa5df_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《济南市矿产资源管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e145e8153c
原文节选
第三条（节选）　国土资源主管部门负责全市矿产资源勘查、开采的监督管理和矿产品经营的有关监督管理工作。
机构身份与职责记录
-/
def check_beff04350110_3 : Rule :=
  ⟨"国土资源主管部门", "全市矿产资源勘查、开采的监督管理和矿产品经营的有关监督管理工作", .responsible⟩
theorem rule_beff04350110_3 (e : Evidence) :
    review check_beff04350110_3 e = finding check_beff04350110_3.role true ↔ e.sameCase = true ∧
    e.identity check_beff04350110_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_beff04350110_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_beff04350110_3.office check_beff04350110_3.remit = .yes :=
  seen_iff check_beff04350110_3 e
example : tests check_beff04350110_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
