import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《贵港市古码头保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
原文节选
第九条（节选）　任何单位和个人有保护古码头的义务，对破坏或者危害古码头的行为有权劝阻、举报。
单位及个人监督权核对
-/
def check_1956de628438_9 : Rule := ⟨.unit, "任何单位和个人有保护古码头的义务，对破坏或者危害古码头的行为", "劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_1956de628438_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_1956de628438_9 e h a = .listed ↔ covered check_1956de628438_9 e h a :=
  covered_iff check_1956de628438_9 e h a
example : tests check_1956de628438_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文节选
第六条（节选）　任何单位和个人对侵占、损坏城市道路的行为有权举报和投诉。
单位及个人监督权核对
-/
def check_64044345efd6_6 : Rule := ⟨.unit, "任何单位和个人对侵占、损坏城市道路的行为", "举报和投诉",
    .report, [.complain], none⟩
theorem rule_64044345efd6_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_64044345efd6_6 e h a = .listed ↔ covered check_64044345efd6_6 e h a :=
  covered_iff check_64044345efd6_6 e h a
example : tests check_64044345efd6_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
