import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第三十四条（节选）　市人民代表大会常务委员会分组会议、联组会议或者全体会议审议法规案时，提案人应当派人听取意见，回答询问。
事项发生阶段核对
-/
def check_fd807b6b9127_34 : Rule :=
  ⟨"市人民代表大会常务委员会分组会议、联组会议或者全体会议审议法规案", .during, "提案人", .duty, "派人听取意见，回答询问"⟩
theorem rule_fd807b6b9127_34 (e : Evidence) :
    (review check_fd807b6b9127_34 e = .missing ∨ review check_fd807b6b9127_34 e = .prohibited) ↔
    conflict check_fd807b6b9127_34 e := conflict_iff check_fd807b6b9127_34 e
example : tests check_fd807b6b9127_34 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement
