import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《德州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c63d364b3f
原文节选
第十二条（节选）　管道燃气居民用户灶具前燃气设施、连接软管，由燃气经营企业按照国家标准维护和更新，费用纳入配气成本。
明列事项的承办核对
-/
def check_02cc5790fb53_12 : Rule :=
  ⟨"管道燃气居民用户灶具前燃气设施、连接软管", .matter, "燃气经营企业按照国家标准维护和更新，费用纳入配气成本"⟩
theorem rule_02cc5790fb53_12 (e : Evidence) :
    review check_02cc5790fb53_12 e = .recorded ↔ e.scope check_02cc5790fb53_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_02cc5790fb53_12 e = .yes ∧ e.office check_02cc5790fb53_12.handling = .yes ∧
      e.action check_02cc5790fb53_12.handling = .yes :=
  recorded_iff check_02cc5790fb53_12 e
example : tests check_02cc5790fb53_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
