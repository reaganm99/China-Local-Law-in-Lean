import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
原文节选
第五条（节选）　任何单位和个人都有权对有损刘公岛保护的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_c4c35e0d212c_5 : Rule := ⟨.unit, "任何单位和个人都", "对有损刘公岛保护的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_c4c35e0d212c_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_c4c35e0d212c_5 e h a = .listed ↔ covered check_c4c35e0d212c_5 e h a :=
  covered_iff check_c4c35e0d212c_5 e h a
example : tests check_c4c35e0d212c_5 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第八条（节选）　任何单位和个人都有节水的义务，并有权对浪费水资源的行为进行举报。
单位及个人监督权核对
-/
def check_96c2df1d4fe3_8 : Rule := ⟨.unit, "任何单位和个人都有节水的义务，并", "对浪费水资源的行为进行举报",
    .report, [], none⟩
theorem rule_96c2df1d4fe3_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_96c2df1d4fe3_8 e h a = .listed ↔ covered check_96c2df1d4fe3_8 e h a :=
  covered_iff check_96c2df1d4fe3_8 e h a
example : tests check_96c2df1d4fe3_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
