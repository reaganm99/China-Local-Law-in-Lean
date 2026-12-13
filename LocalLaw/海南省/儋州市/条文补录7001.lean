import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第三十七条（节选）　市人大常委会会议第一次审议地方性法规案时，提案人应当向全体会议作说明。
事项发生阶段核对
-/
def check_739ad2d3b121_37 : Rule :=
  ⟨"市人大常委会会议第一次审议地方性法规案", .during, "提案人", .duty, "向全体会议作说明"⟩
theorem rule_739ad2d3b121_37 (e : Evidence) :
    (review check_739ad2d3b121_37 e = .missing ∨ review check_739ad2d3b121_37 e = .prohibited) ↔
    conflict check_739ad2d3b121_37 e := conflict_iff check_739ad2d3b121_37 e
example : tests check_739ad2d3b121_37 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement
