import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第八条（节选）　任何单位和个人都有依法保护历史文化名城名镇的义务，并有权检举、控告和制止破坏、损害历史文化名城名镇的行为。
单位及个人监督权核对
-/
def check_906544868dc1_8 : Rule := ⟨.unit, "任何单位和个人都有依法保护历史文化名城名镇的义务，并", "检举、控告和制止破坏、损害历史文化名城名镇的行为",
    .denounce, [.accuse, .stop], none⟩
theorem rule_906544868dc1_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_906544868dc1_8 e h a = .listed ↔ covered check_906544868dc1_8 e h a :=
  covered_iff check_906544868dc1_8 e h a
example : tests check_906544868dc1_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《泰州市垛田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
原文节选
第八条（节选）　任何单位和个人都有保护垛田的义务，有权对损害垛田的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_3da8cfe813da_8 : Rule := ⟨.unit, "任何单位和个人都有保护垛田的义务，", "对损害垛田的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_3da8cfe813da_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_3da8cfe813da_8 e h a = .listed ↔ covered check_3da8cfe813da_8 e h a :=
  covered_iff check_3da8cfe813da_8 e h a
example : tests check_3da8cfe813da_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
