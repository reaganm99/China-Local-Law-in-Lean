import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第三条（节选）　市财政部门负责政府投资项目的工程预算核定、资金拨付与监管。
机构身份与职责记录
-/
def check_e6eb2030c465_3 : Rule :=
  ⟨"市财政部门", "政府投资项目的工程预算核定、资金拨付与监管", .responsible⟩
theorem rule_e6eb2030c465_3 (e : Evidence) :
    review check_e6eb2030c465_3 e = finding check_e6eb2030c465_3.role true ↔ e.sameCase = true ∧
    e.identity check_e6eb2030c465_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e6eb2030c465_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e6eb2030c465_3.office check_e6eb2030c465_3.remit = .yes :=
  seen_iff check_e6eb2030c465_3 e
example : tests check_e6eb2030c465_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第三十九条（节选）　市人民政府可以根据本条例制定实施细则。
机构身份与可选事项记录
-/
def check_e6eb2030c465_39 : Rule :=
  ⟨"市人民政府", "根据本条例制定实施细则", .permission⟩
theorem rule_e6eb2030c465_39 (e : Evidence) :
    review check_e6eb2030c465_39 e = finding check_e6eb2030c465_39.role true ↔ e.sameCase = true ∧
    e.identity check_e6eb2030c465_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e6eb2030c465_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e6eb2030c465_39.office check_e6eb2030c465_39.remit = .yes :=
  seen_iff check_e6eb2030c465_39 e
example : tests check_e6eb2030c465_39 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第五条（节选）　市、区县（市）人民政府应当将物业管理纳入同级现代服务业发展规划和社区治理体系，加强对物业管理活动及其监督管理工作的组织领导，所需经费纳入同级财政预算，建立健全物业管理综合协调机制，研究解决重大事项。
机构身份与应办事项记录
-/
def check_b41c2e8766ba_5 : Rule :=
  ⟨"市、区县（市）人民政府", "将物业管理纳入同级现代服务业发展规划和社区治理体系，加强对物业管理活动及其监督管理工作的组织领导，所需经费纳入同级财政预算，建立健全物业管理综合协调机制，研究解决重大事项", .duty⟩
theorem rule_b41c2e8766ba_5 (e : Evidence) :
    review check_b41c2e8766ba_5 e = finding check_b41c2e8766ba_5.role true ↔ e.sameCase = true ∧
    e.identity check_b41c2e8766ba_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b41c2e8766ba_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b41c2e8766ba_5.office check_b41c2e8766ba_5.remit = .yes :=
  seen_iff check_b41c2e8766ba_5 e
example : tests check_b41c2e8766ba_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第二十三条（节选）　业主大会、业主委员会应当依法履行职责。
机构身份与应办事项记录
-/
def check_b41c2e8766ba_23 : Rule :=
  ⟨"业主大会、业主委员会", "依法履行职责", .duty⟩
theorem rule_b41c2e8766ba_23 (e : Evidence) :
    review check_b41c2e8766ba_23 e = finding check_b41c2e8766ba_23.role true ↔ e.sameCase = true ∧
    e.identity check_b41c2e8766ba_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b41c2e8766ba_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b41c2e8766ba_23.office check_b41c2e8766ba_23.remit = .yes :=
  seen_iff check_b41c2e8766ba_23 e
example : tests check_b41c2e8766ba_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
