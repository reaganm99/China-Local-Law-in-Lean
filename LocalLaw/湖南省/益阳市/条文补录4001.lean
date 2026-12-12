import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《益阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181867dc1c90186810030e9551f
原文节选
第八条（节选）　任何单位和个人都有保护山体水体的义务，有权制止、检举破坏山体水体的行为。
单位及个人监督权核对
-/
def check_0aa0c0866e5c_8 : Rule := ⟨.unit, "任何单位和个人都有保护山体水体的义务，", "制止、检举破坏山体水体的行为",
    .stop, [.denounce], none⟩
theorem rule_0aa0c0866e5c_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_0aa0c0866e5c_8 e h a = .listed ↔ covered check_0aa0c0866e5c_8 e h a :=
  covered_iff check_0aa0c0866e5c_8 e h a
example : tests check_0aa0c0866e5c_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《益阳市安化黑茶文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448
原文节选
第六条（节选）　任何单位和个人都有依法保护安化黑茶文化遗产的义务，对破坏、损害安化黑茶文化遗产的行为有权进行劝阻和举报。
单位及个人监督权核对
-/
def check_7b9782f5cf34_6 : Rule := ⟨.unit, "任何单位和个人都有依法保护安化黑茶文化遗产的义务，对破坏、损害安化黑茶文化遗产的行为", "进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_7b9782f5cf34_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_7b9782f5cf34_6 e h a = .listed ↔ covered check_7b9782f5cf34_6 e h a :=
  covered_iff check_7b9782f5cf34_6 e h a
example : tests check_7b9782f5cf34_6 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第九条（节选）　任何单位和个人对违反资江保护规定的行为都有权投诉、举报。
单位及个人监督权核对
-/
def check_3903067399c5_9 : Rule := ⟨.unit, "任何单位和个人对违反资江保护规定的行为都", "投诉、举报",
    .complain, [.report], none⟩
theorem rule_3903067399c5_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_3903067399c5_9 e h a = .listed ↔ covered check_3903067399c5_9 e h a :=
  covered_iff check_3903067399c5_9 e h a
example : tests check_3903067399c5_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
