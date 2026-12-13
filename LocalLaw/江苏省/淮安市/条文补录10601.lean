import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第十八条（节选）　住宅物业管理区域内业主户数较少且经全体业主一致同意，决定不成立业主大会的，由业主共同履行业主大会、业主委员会的职责。
明示前提的承办核对
-/
def check_103ab5ba880e_18 : Rule :=
  ⟨"住宅物业管理区域内业主户数较少且经全体业主一致同意，决定不成立业主大会的", .ifCase, "业主共同履行业主大会、业主委员会的职责"⟩
theorem rule_103ab5ba880e_18 (e : Evidence) :
    review check_103ab5ba880e_18 e = .recorded ↔ e.scope check_103ab5ba880e_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_103ab5ba880e_18 e = .yes ∧ e.office check_103ab5ba880e_18.handling = .yes ∧
      e.action check_103ab5ba880e_18.handling = .yes :=
  recorded_iff check_103ab5ba880e_18 e
example : tests check_103ab5ba880e_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
