import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第四十一条（节选）　停车供求矛盾突出的住宅小区，其周边道路临时停车泊位为小区业主提供停车服务的，夜间、节假日应当实行免费或者低收费。
条件与规范方向核对
-/
def check_ce0b4a0c23b1_41 : Rule :=
  ⟨"停车供求矛盾突出的住宅小区，其周边道路临时停车泊位为小区业主提供停车服务", .condition, "夜间、节假日", .duty, "实行免费或者低收费"⟩
theorem rule_ce0b4a0c23b1_41 (e : Evidence) :
    (review check_ce0b4a0c23b1_41 e = .missing ∨ review check_ce0b4a0c23b1_41 e = .prohibited) ↔
    conflict check_ce0b4a0c23b1_41 e := conflict_iff check_ce0b4a0c23b1_41 e
example : tests check_ce0b4a0c23b1_41 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
