import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第三十八条（节选）　物业管理委员会成立后满三年仍未推动成立业主大会、选举产生业主委员会的，或者物业管理委员会成立后因客观原因无法存续的，由街道办事处或者乡镇人民政府在物业管理区域内的显著位置公告解散，并重新组建物业管理委员会。
明示前提的承办核对
-/
def check_cbae8a51b995_38 : Rule :=
  ⟨"物业管理委员会成立后满三年仍未推动成立业主大会、选举产生业主委员会的，或者物业管理委员会成立后因客观原因无法存续的", .ifCase, "街道办事处或者乡镇人民政府在物业管理区域内的显著位置公告解散，并重新组建物业管理委员会"⟩
theorem rule_cbae8a51b995_38 (e : Evidence) :
    review check_cbae8a51b995_38 e = .recorded ↔ e.scope check_cbae8a51b995_38.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_cbae8a51b995_38 e = .yes ∧ e.office check_cbae8a51b995_38.handling = .yes ∧
      e.action check_cbae8a51b995_38.handling = .yes :=
  recorded_iff check_cbae8a51b995_38 e
example : tests check_cbae8a51b995_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
