import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
原文节选
第十二条（节选）　外地犬只进入本市的，养犬人应当持有效的狂犬病免疫证明，遵守本市养犬规定。
条件与规范方向核对
-/
def check_87a1d7fc743c_12 : Rule :=
  ⟨"外地犬只进入本市", .condition, "养犬人", .duty, "持有效的狂犬病免疫证明，遵守本市养犬规定"⟩
theorem rule_87a1d7fc743c_12 (e : Evidence) :
    (review check_87a1d7fc743c_12 e = .missing ∨ review check_87a1d7fc743c_12 e = .prohibited) ↔
    conflict check_87a1d7fc743c_12 e := conflict_iff check_87a1d7fc743c_12 e
example : tests check_87a1d7fc743c_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
