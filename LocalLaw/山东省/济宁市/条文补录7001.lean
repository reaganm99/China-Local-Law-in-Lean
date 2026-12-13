import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第四十一条（节选）　违反本条例规定，造成树木花草或者绿化设施损毁的，应当依法予以赔偿。
条件与规范方向核对
-/
def check_ff61b9dc1ac9_41 : Rule :=
  ⟨"违反本条例规定，造成树木花草或者绿化设施损毁", .condition, "", .duty, "依法予以赔偿"⟩
theorem rule_ff61b9dc1ac9_41 (e : Evidence) :
    (review check_ff61b9dc1ac9_41 e = .missing ∨ review check_ff61b9dc1ac9_41 e = .prohibited) ↔
    conflict check_ff61b9dc1ac9_41 e := conflict_iff check_ff61b9dc1ac9_41 e
example : tests check_ff61b9dc1ac9_41 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
