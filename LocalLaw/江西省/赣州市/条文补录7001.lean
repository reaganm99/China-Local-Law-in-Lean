import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第六十六条（节选）　代表在大会全体会议上发言的，每人可以发言两次，第一次不超过十分钟，第二次不超过五分钟。
条件与规范方向核对
-/
def check_f0f6c9e5c15a_66 : Rule :=
  ⟨"代表在大会全体会议上发言", .condition, "每人", .option, "发言两次，第一次不超过十分钟，第二次不超过五分钟"⟩
theorem rule_f0f6c9e5c15a_66 (e : Evidence) :
    (review check_f0f6c9e5c15a_66 e = .missing ∨ review check_f0f6c9e5c15a_66 e = .prohibited) ↔
    conflict check_f0f6c9e5c15a_66 e := conflict_iff check_f0f6c9e5c15a_66 e
example : tests check_f0f6c9e5c15a_66 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第六十七条（节选）　主席团成员和代表团团长或者代表团推选的代表在主席团会议上发言的，每次会议每人可以就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟。
条件与规范方向核对
-/
def check_f0f6c9e5c15a_67 : Rule :=
  ⟨"主席团成员和代表团团长或者代表团推选的代表在主席团会议上发言", .condition, "每次会议每人", .option, "就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟"⟩
theorem rule_f0f6c9e5c15a_67 (e : Evidence) :
    (review check_f0f6c9e5c15a_67 e = .missing ∨ review check_f0f6c9e5c15a_67 e = .prohibited) ↔
    conflict check_f0f6c9e5c15a_67 e := conflict_iff check_f0f6c9e5c15a_67 e
example : tests check_f0f6c9e5c15a_67 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
