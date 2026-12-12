import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文节选
第九条（节选）　任何单位和个人都负有保护山体的义务，有权举报和控告破坏山体生态环境行为。
单位及个人监督权核对
-/
def check_d1635d5953e7_9 : Rule := ⟨.unit, "任何单位和个人都负有保护山体的义务，", "举报和控告破坏山体生态环境行为",
    .report, [.accuse], none⟩
theorem rule_d1635d5953e7_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_d1635d5953e7_9 e h a = .listed ↔ covered check_d1635d5953e7_9 e h a :=
  covered_iff check_d1635d5953e7_9 e h a
example : tests check_d1635d5953e7_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文节选
第五条（节选）　任何单位和个人都有保护海砂资源的义务，有权对海砂资源保护、利用与管理活动中的违法行为进行投诉和举报。
单位及个人监督权核对
-/
def check_6e496d53be81_5 : Rule := ⟨.unit, "任何单位和个人都有保护海砂资源的义务，", "对海砂资源保护、利用与管理活动中的违法行为进行投诉和举报",
    .complain, [.report], none⟩
theorem rule_6e496d53be81_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_6e496d53be81_5 e h a = .listed ↔ covered check_6e496d53be81_5 e h a :=
  covered_iff check_6e496d53be81_5 e h a
example : tests check_6e496d53be81_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
