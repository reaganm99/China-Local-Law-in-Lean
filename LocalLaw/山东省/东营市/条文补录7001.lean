import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第十五条（节选）　新建、改建、扩建商住综合建筑的，商用和住宅的供水管道应当分别铺设，单独计量。
条件与规范方向核对
-/
def check_b2664fadfd5f_15 : Rule :=
  ⟨"新建、改建、扩建商住综合建筑", .condition, "商用和住宅的供水管道", .duty, "分别铺设，单独计量"⟩
theorem rule_b2664fadfd5f_15 (e : Evidence) :
    (review check_b2664fadfd5f_15 e = .missing ∨ review check_b2664fadfd5f_15 e = .prohibited) ↔
    conflict check_b2664fadfd5f_15 e := conflict_iff check_b2664fadfd5f_15 e
example : tests check_b2664fadfd5f_15 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
