import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第三十一条（节选）　法规草案中涉及两个以上部门权限的，提案人在提请审议前应当做好协调工作。
条件与规范方向核对
-/
def check_b49fe23c210b_31 : Rule :=
  ⟨"法规草案中涉及两个以上部门权限", .condition, "提案人在提请审议前", .duty, "做好协调工作"⟩
theorem rule_b49fe23c210b_31 (e : Evidence) :
    (review check_b49fe23c210b_31 e = .missing ∨ review check_b49fe23c210b_31 e = .prohibited) ↔
    conflict check_b49fe23c210b_31 e := conflict_iff check_b49fe23c210b_31 e
example : tests check_b49fe23c210b_31 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第六十七条（节选）　向市人民代表大会或者市人民代表大会常务委员会提出的法规案，在列入会议议程前，提案人有权撤回。
事项发生阶段核对
-/
def check_b49fe23c210b_67 : Rule :=
  ⟨"向市人民代表大会或者市人民代表大会常务委员会提出的法规案，在列入会议议程", .before, "提案人", .right, "撤回"⟩
theorem rule_b49fe23c210b_67 (e : Evidence) :
    (review check_b49fe23c210b_67 e = .missing ∨ review check_b49fe23c210b_67 e = .prohibited) ↔
    conflict check_b49fe23c210b_67 e := conflict_iff check_b49fe23c210b_67 e
example : tests check_b49fe23c210b_67 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .exercised, .wrongPhase, .wrongPhase] := by rfl

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第五十七条（节选）　逾期不改正的，可以拆除。
条件与规范方向核对
-/
def check_e661935c6fa3_57 : Rule :=
  ⟨"逾期不改正", .condition, "", .option, "拆除"⟩
theorem rule_e661935c6fa3_57 (e : Evidence) :
    (review check_e661935c6fa3_57 e = .missing ∨ review check_e661935c6fa3_57 e = .prohibited) ↔
    conflict check_e661935c6fa3_57 e := conflict_iff check_e661935c6fa3_57 e
example : tests check_e661935c6fa3_57 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
