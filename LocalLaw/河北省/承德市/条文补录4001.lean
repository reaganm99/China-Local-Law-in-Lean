import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文节选
第八条（节选）　任何单位和个人对违法从事停车场经营、违法停车、违法收费、擅自设置障碍物等违法行为，有权投诉举报。
单位及个人监督权核对
-/
def check_7715a93d7ca0_8 : Rule := ⟨.unit, "任何单位和个人对违法从事停车场经营、违法停车、违法收费、擅自设置障碍物等违法行为，", "投诉举报",
    .complain, [.report], none⟩
theorem rule_7715a93d7ca0_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_7715a93d7ca0_8 e h a = .listed ↔ covered check_7715a93d7ca0_8 e h a :=
  covered_iff check_7715a93d7ca0_8 e h a
example : tests check_7715a93d7ca0_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
