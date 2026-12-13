import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《鞍山市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821c86b639a
原文节选
第十五条（节选）　市人民代表大会常务委员会讨论、审议重大事项时，提请机关主要负责人应当到会作说明，回答询问。
事项发生阶段核对
-/
def check_b0c5f2f61d67_15 : Rule :=
  ⟨"市人民代表大会常务委员会讨论、审议重大事项", .during, "提请机关主要负责人", .duty, "到会作说明，回答询问"⟩
theorem rule_b0c5f2f61d67_15 (e : Evidence) :
    (review check_b0c5f2f61d67_15 e = .missing ∨ review check_b0c5f2f61d67_15 e = .prohibited) ↔
    conflict check_b0c5f2f61d67_15 e := conflict_iff check_b0c5f2f61d67_15 e
example : tests check_b0c5f2f61d67_15 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement
