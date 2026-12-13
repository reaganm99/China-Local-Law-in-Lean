import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第十九条（节选）　在常务委员会主任因为健康情况不能工作或者缺位的时候，根据主任会议的提名，由常务委员会在副主任中推选一人代理主任的职务，直到主任恢复健康或者省人民代表大会选出新的主任为止。
明列事项的承办核对
-/
def check_8b1f4985a375_19 : Rule :=
  ⟨"在常务委员会主任因为健康情况不能工作或者缺位的时候，根据主任会议的提名", .matter, "常务委员会在副主任中推选一人代理主任的职务，直到主任恢复健康或者省人民代表大会选出新的主任为止"⟩
theorem rule_8b1f4985a375_19 (e : Evidence) :
    review check_8b1f4985a375_19 e = .recorded ↔ e.scope check_8b1f4985a375_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8b1f4985a375_19 e = .yes ∧ e.office check_8b1f4985a375_19.handling = .yes ∧
      e.action check_8b1f4985a375_19.handling = .yes :=
  recorded_iff check_8b1f4985a375_19 e
example : tests check_8b1f4985a375_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第四十九条（节选）　常务委员会任命的国家机关工作人员的任命证书，由常务委员会主任签署。
明列事项的承办核对
-/
def check_fce6857bffaa_49 : Rule :=
  ⟨"常务委员会任命的国家机关工作人员的任命证书", .matter, "常务委员会主任签署"⟩
theorem rule_fce6857bffaa_49 (e : Evidence) :
    review check_fce6857bffaa_49 e = .recorded ↔ e.scope check_fce6857bffaa_49.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_fce6857bffaa_49 e = .yes ∧ e.office check_fce6857bffaa_49.handling = .yes ∧
      e.action check_fce6857bffaa_49.handling = .yes :=
  recorded_iff check_fce6857bffaa_49 e
example : tests check_fce6857bffaa_49 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
