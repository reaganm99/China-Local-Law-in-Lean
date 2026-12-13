import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文节选
第二十九条（节选）　列入会议议程前，提案人有权撤回法规案。
事项发生阶段核对
-/
def check_820c4fada633_29 : Rule :=
  ⟨"列入会议议程", .before, "提案人", .right, "撤回法规案"⟩
theorem rule_820c4fada633_29 (e : Evidence) :
    (review check_820c4fada633_29 e = .missing ∨ review check_820c4fada633_29 e = .prohibited) ↔
    conflict check_820c4fada633_29 e := conflict_iff check_820c4fada633_29 e
example : tests check_820c4fada633_29 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .exercised, .wrongPhase, .wrongPhase] := by rfl

end LocalLaw.Supplement
