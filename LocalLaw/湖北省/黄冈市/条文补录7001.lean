import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《黄冈市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
原文节选
第十一条（节选）　初步审查通过后，加装人应当就加装电梯的配置、资金筹集、设计施工、竣工验收、使用管理、维护保养和费用分摊等相关事宜达成共识，签订协议。
事项发生阶段核对
-/
def check_9b64ef0f7cd7_11 : Rule :=
  ⟨"初步审查通过", .after, "加装人", .duty, "就加装电梯的配置、资金筹集、设计施工、竣工验收、使用管理、维护保养和费用分摊等相关事宜达成共识，签订协议"⟩
theorem rule_9b64ef0f7cd7_11 (e : Evidence) :
    (review check_9b64ef0f7cd7_11 e = .missing ∨ review check_9b64ef0f7cd7_11 e = .prohibited) ↔
    conflict check_9b64ef0f7cd7_11 e := conflict_iff check_9b64ef0f7cd7_11 e
example : tests check_9b64ef0f7cd7_11 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

end LocalLaw.Supplement
