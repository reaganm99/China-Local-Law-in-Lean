import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文节选
第二十三条（节选）　单位或者个人对保护责任人的确定提出异议的，由县（区）人民政府根据具体情况决定。
明示前提的承办核对
-/
def check_a45f5beba1f6_23 : Rule :=
  ⟨"单位或者个人对保护责任人的确定提出异议的", .ifCase, "县（区）人民政府根据具体情况决定"⟩
theorem rule_a45f5beba1f6_23 (e : Evidence) :
    review check_a45f5beba1f6_23 e = .recorded ↔ e.scope check_a45f5beba1f6_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a45f5beba1f6_23 e = .yes ∧ e.office check_a45f5beba1f6_23.handling = .yes ∧
      e.action check_a45f5beba1f6_23.handling = .yes :=
  recorded_iff check_a45f5beba1f6_23 e
example : tests check_a45f5beba1f6_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
