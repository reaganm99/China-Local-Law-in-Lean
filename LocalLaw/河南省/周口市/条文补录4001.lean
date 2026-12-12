import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文节选
第八条（节选）　任何单位和个人都有依法保护城市绿化及设施的义务，对破坏城市绿化及设施的行为，有权进行劝阻、投诉和举报。
单位及个人监督权核对
-/
def check_c638dae2c9b7_8 : Rule := ⟨.unit, "任何单位和个人都有依法保护城市绿化及设施的义务，对破坏城市绿化及设施的行为，", "进行劝阻、投诉和举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_c638dae2c9b7_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_c638dae2c9b7_8 e h a = .listed ↔ covered check_c638dae2c9b7_8 e h a :=
  covered_iff check_c638dae2c9b7_8 e h a
example : tests check_c638dae2c9b7_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第九条（节选）　对损坏或者非法占用港口和航道及其设施的行为，任何单位和个人都有权举报。
单位及个人监督权核对
-/
def check_d8893af754f2_9 : Rule := ⟨.unit, "对损坏或者非法占用港口和航道及其设施的行为，任何单位和个人都", "举报",
    .report, [], none⟩
theorem rule_d8893af754f2_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_d8893af754f2_9 e h a = .listed ↔ covered check_d8893af754f2_9 e h a :=
  covered_iff check_d8893af754f2_9 e h a
example : tests check_d8893af754f2_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
