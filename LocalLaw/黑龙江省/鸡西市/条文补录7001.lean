import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第二十一条（节选）　地方性法规草案涉及两个以上部门权限的，提案人在提请审议前应当做好协调工作。
条件与规范方向核对
-/
def check_e95efa563557_21 : Rule :=
  ⟨"地方性法规草案涉及两个以上部门权限", .condition, "提案人在提请审议前", .duty, "做好协调工作"⟩
theorem rule_e95efa563557_21 (e : Evidence) :
    (review check_e95efa563557_21 e = .missing ∨ review check_e95efa563557_21 e = .prohibited) ↔
    conflict check_e95efa563557_21 e := conflict_iff check_e95efa563557_21 e
example : tests check_e95efa563557_21 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第六十六条（节选）　向市人民代表大会或者常务委员会提出的地方性法规案，在列入会议议程前，提案人有权撤回。
事项发生阶段核对
-/
def check_e95efa563557_66 : Rule :=
  ⟨"向市人民代表大会或者常务委员会提出的地方性法规案，在列入会议议程", .before, "提案人", .right, "撤回"⟩
theorem rule_e95efa563557_66 (e : Evidence) :
    (review check_e95efa563557_66 e = .missing ∨ review check_e95efa563557_66 e = .prohibited) ↔
    conflict check_e95efa563557_66 e := conflict_iff check_e95efa563557_66 e
example : tests check_e95efa563557_66 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .exercised, .wrongPhase, .wrongPhase] := by rfl

end LocalLaw.Supplement
