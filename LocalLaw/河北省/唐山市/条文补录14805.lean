import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第十五条（节选）　法规修改的内容涉及条文数量超过原法规条文数量百分之四十的，或者对篇章结构等作出重大修改的，可以直接对法规进行全面修改用修订文本替代原法规文本；
条件与规范方向核对
-/
def check_f42f8f9dbd44_15 : Rule :=
  ⟨"法规修改的内容涉及条文数量超过原法规条文数量百分之四十的，或者对篇章结构等作出重大修改", .condition, "", .option, "直接对法规进行全面修改用修订文本替代原法规文本"⟩
theorem rule_f42f8f9dbd44_15 (e : Evidence) :
    (review check_f42f8f9dbd44_15 e = .missing ∨ review check_f42f8f9dbd44_15 e = .prohibited) ↔
    conflict check_f42f8f9dbd44_15 e := conflict_iff check_f42f8f9dbd44_15 e
example : tests check_f42f8f9dbd44_15 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
