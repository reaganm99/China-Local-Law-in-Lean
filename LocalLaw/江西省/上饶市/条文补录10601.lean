import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第十六条（节选）　一个物业管理区域内业主人数较少且经全体业主一致同意，决定不成立业主大会的，由业主共同履行业主大会、业主委员会职责。
明示前提的承办核对
-/
def check_59faf37ad97a_16 : Rule :=
  ⟨"一个物业管理区域内业主人数较少且经全体业主一致同意，决定不成立业主大会的", .ifCase, "业主共同履行业主大会、业主委员会职责"⟩
theorem rule_59faf37ad97a_16 (e : Evidence) :
    review check_59faf37ad97a_16 e = .recorded ↔ e.scope check_59faf37ad97a_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_59faf37ad97a_16 e = .yes ∧ e.office check_59faf37ad97a_16.handling = .yes ∧
      e.action check_59faf37ad97a_16.handling = .yes :=
  recorded_iff check_59faf37ad97a_16 e
example : tests check_59faf37ad97a_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
