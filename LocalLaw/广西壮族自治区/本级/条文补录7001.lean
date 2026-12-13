import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第六十四条（节选）　主席团成员、代表团团长或者列席主席团会议的代表在主席团每次会议上发言的，每人可以就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟。
条件与规范方向核对
-/
def check_b0c84ee8f95e_64 : Rule :=
  ⟨"主席团成员、代表团团长或者列席主席团会议的代表在主席团每次会议上发言", .condition, "每人", .option, "就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟"⟩
theorem rule_b0c84ee8f95e_64 (e : Evidence) :
    (review check_b0c84ee8f95e_64 e = .missing ∨ review check_b0c84ee8f95e_64 e = .prohibited) ↔
    conflict check_b0c84ee8f95e_64 e := conflict_iff check_b0c84ee8f95e_64 e
example : tests check_b0c84ee8f95e_64 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第七十九条（节选）　向自治区人民代表大会及其常务委员会提出的法规案或者向自治区人民代表大会提出的自治条例和单行条例案，在列入会议议程前，提案人有权撤回。
事项发生阶段核对
-/
def check_0c4bde179be1_79 : Rule :=
  ⟨"向自治区人民代表大会及其常务委员会提出的法规案或者向自治区人民代表大会提出的自治条例和单行条例案，在列入会议议程", .before, "提案人", .right, "撤回"⟩
theorem rule_0c4bde179be1_79 (e : Evidence) :
    (review check_0c4bde179be1_79 e = .missing ∨ review check_0c4bde179be1_79 e = .prohibited) ↔
    conflict check_0c4bde179be1_79 e := conflict_iff check_0c4bde179be1_79 e
example : tests check_0c4bde179be1_79 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .exercised, .wrongPhase, .wrongPhase] := by rfl

end LocalLaw.Supplement
