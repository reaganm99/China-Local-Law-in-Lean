import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文节选
第十条（节选）　犬只免疫证明丢失或者损毁的，养犬人应当持本人身份证到发放免疫证明的单位申请补办。
条件与规范方向核对
-/
def check_95e45d76a4ab_10 : Rule :=
  ⟨"犬只免疫证明丢失或者损毁", .condition, "养犬人", .duty, "持本人身份证到发放免疫证明的单位申请补办"⟩
theorem rule_95e45d76a4ab_10 (e : Evidence) :
    (review check_95e45d76a4ab_10 e = .missing ∨ review check_95e45d76a4ab_10 e = .prohibited) ↔
    conflict check_95e45d76a4ab_10 e := conflict_iff check_95e45d76a4ab_10 e
example : tests check_95e45d76a4ab_10 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
