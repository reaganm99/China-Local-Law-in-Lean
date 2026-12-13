import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《黄山市太平湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123
原文节选
第七条（节选）　组织编制的具体工作由管委会承担。
办理事项与权限核对
-/
def check_11481a4da9fc_7 : Rule :=
  ⟨"组织编制的具体工作", "管委会", none, "承担", false⟩
theorem rule_11481a4da9fc_7 (e : Evidence) :
    review check_11481a4da9fc_7 e = seen check_11481a4da9fc_7 ↔
    e.scope check_11481a4da9fc_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_11481a4da9fc_7.principal = .yes ∧ e.competent check_11481a4da9fc_7.principal check_11481a4da9fc_7.act = .yes ∧
    partnerStatus check_11481a4da9fc_7 e = .yes ∧ e.recorded check_11481a4da9fc_7.act = .yes :=
  seen_iff check_11481a4da9fc_7 e
example : tests check_11481a4da9fc_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《齐云山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59
原文节选
第十六条（节选）　月华街居民自备车辆进出核心景区由管委会另行制定实施办法。
办理事项与权限核对
-/
def check_cd4986b2bce7_16 : Rule :=
  ⟨"月华街居民自备车辆进出核心景区", "管委会", none, "另行制定实施办法", false⟩
theorem rule_cd4986b2bce7_16 (e : Evidence) :
    review check_cd4986b2bce7_16 e = seen check_cd4986b2bce7_16 ↔
    e.scope check_cd4986b2bce7_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_cd4986b2bce7_16.principal = .yes ∧ e.competent check_cd4986b2bce7_16.principal check_cd4986b2bce7_16.act = .yes ∧
    partnerStatus check_cd4986b2bce7_16 e = .yes ∧ e.recorded check_cd4986b2bce7_16.act = .yes :=
  seen_iff check_cd4986b2bce7_16 e
example : tests check_cd4986b2bce7_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
