import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《哈尔滨市城市环卫作业人员安全保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c98715dc5
原文节选
第十八条（节选）　环卫部门、环卫作业单位不得安排年龄或者身体健康状况等不适合的人员，在车行道、桥梁上从事环卫作业。
机构身份与禁止事项记录
-/
def check_9f4c47e96ee3_18 : Rule :=
  ⟨"环卫部门、环卫作业单位", "安排年龄或者身体健康状况等不适合的人员，在车行道、桥梁上从事环卫作业", .prohibition⟩
theorem rule_9f4c47e96ee3_18 (e : Evidence) :
    review check_9f4c47e96ee3_18 e = finding check_9f4c47e96ee3_18.role true ↔ e.sameCase = true ∧
    e.identity check_9f4c47e96ee3_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9f4c47e96ee3_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9f4c47e96ee3_18.office check_9f4c47e96ee3_18.remit = .yes :=
  seen_iff check_9f4c47e96ee3_18 e
example : tests check_9f4c47e96ee3_18 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第十九条（节选）　农村集体经济组织不得因妇女未婚、结婚、离婚、丧偶等原因，侵害其在本集体经济组织中的各项权益。
机构身份与禁止事项记录
-/
def check_7cb2c352e524_19 : Rule :=
  ⟨"农村集体经济组织", "因妇女未婚、结婚、离婚、丧偶等原因，侵害其在本集体经济组织中的各项权益", .prohibition⟩
theorem rule_7cb2c352e524_19 (e : Evidence) :
    review check_7cb2c352e524_19 e = finding check_7cb2c352e524_19.role true ↔ e.sameCase = true ∧
    e.identity check_7cb2c352e524_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7cb2c352e524_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7cb2c352e524_19.office check_7cb2c352e524_19.remit = .yes :=
  seen_iff check_7cb2c352e524_19 e
example : tests check_7cb2c352e524_19 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
