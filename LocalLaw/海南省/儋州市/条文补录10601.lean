import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第二十一条（节选）　一个代表团或者市人大代表十人以上联名提出的地方性法规案，经主席团决定列入会议议程的，由代表团团长或者联名的代表推荐一人向大会全体会议作说明。
明示前提的承办核对
-/
def check_739ad2d3b121_21 : Rule :=
  ⟨"一个代表团或者市人大代表十人以上联名提出的地方性法规案，经主席团决定列入会议议程的", .ifCase, "代表团团长或者联名的代表推荐一人向大会全体会议作说明"⟩
theorem rule_739ad2d3b121_21 (e : Evidence) :
    review check_739ad2d3b121_21 e = .recorded ↔ e.scope check_739ad2d3b121_21.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_739ad2d3b121_21 e = .yes ∧ e.office check_739ad2d3b121_21.handling = .yes ∧
      e.action check_739ad2d3b121_21.handling = .yes :=
  recorded_iff check_739ad2d3b121_21 e
example : tests check_739ad2d3b121_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
