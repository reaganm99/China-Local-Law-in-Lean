import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第十四条（节选）　分开居住的，赡养人应当经常看望或者问候老年人；
条件与规范方向核对
-/
def check_ee2f43aacf4d_14 : Rule :=
  ⟨"分开居住", .condition, "赡养人", .duty, "经常看望或者问候老年人"⟩
theorem rule_ee2f43aacf4d_14 (e : Evidence) :
    (review check_ee2f43aacf4d_14 e = .missing ∨ review check_ee2f43aacf4d_14 e = .prohibited) ↔
    conflict check_ee2f43aacf4d_14 e := conflict_iff check_ee2f43aacf4d_14 e
example : tests check_ee2f43aacf4d_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
