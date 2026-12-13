import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第二十一条（节选）　海域使用权终止后，原海域使用权人应当停止经营活动，拆除可能造成海洋环境污染或者影响其他用海项目的用海设施和构筑物。
事项发生阶段核对
-/
def check_a6b684cc7f61_21 : Rule :=
  ⟨"海域使用权终止", .after, "原海域使用权人", .duty, "停止经营活动，拆除可能造成海洋环境污染或者影响其他用海项目的用海设施和构筑物"⟩
theorem rule_a6b684cc7f61_21 (e : Evidence) :
    (review check_a6b684cc7f61_21 e = .missing ∨ review check_a6b684cc7f61_21 e = .prohibited) ↔
    conflict check_a6b684cc7f61_21 e := conflict_iff check_a6b684cc7f61_21 e
example : tests check_a6b684cc7f61_21 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

end LocalLaw.Supplement
