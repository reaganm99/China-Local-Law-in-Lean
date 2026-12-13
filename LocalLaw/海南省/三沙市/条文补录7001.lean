import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《三沙市人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dbb52c4097ab9
原文节选
第十四条（节选）　列入市人大常委会会议议程的任免案，在交付表决前，提请机关要求撤回的，应当说明理由，经市人大常委会主任会议同意，对该任免案的审议即行终止。
条件与规范方向核对
-/
def check_6d38f7a3b3a0_14 : Rule :=
  ⟨"列入市人大常委会会议议程的任免案，在交付表决前，提请机关要求撤回", .condition, "", .duty, "说明理由，经市人大常委会主任会议同意，对该任免案的审议即行终止"⟩
theorem rule_6d38f7a3b3a0_14 (e : Evidence) :
    (review check_6d38f7a3b3a0_14 e = .missing ∨ review check_6d38f7a3b3a0_14 e = .prohibited) ↔
    conflict check_6d38f7a3b3a0_14 e := conflict_iff check_6d38f7a3b3a0_14 e
example : tests check_6d38f7a3b3a0_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第三十九条（节选）　市人大常委会会议第一次审议地方性法规案时，提案人应当向全体会议作说明。
事项发生阶段核对
-/
def check_31c058ae6067_39 : Rule :=
  ⟨"市人大常委会会议第一次审议地方性法规案", .during, "提案人", .duty, "向全体会议作说明"⟩
theorem rule_31c058ae6067_39 (e : Evidence) :
    (review check_31c058ae6067_39 e = .missing ∨ review check_31c058ae6067_39 e = .prohibited) ↔
    conflict check_31c058ae6067_39 e := conflict_iff check_31c058ae6067_39 e
example : tests check_31c058ae6067_39 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement
