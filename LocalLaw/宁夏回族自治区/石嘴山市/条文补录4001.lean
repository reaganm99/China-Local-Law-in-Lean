import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文节选
第九条（节选）　任何单位和个人对违反停车管理服务的行为，有权投诉、举报。
单位及个人监督权核对
-/
def check_7678dc79ca7b_9 : Rule := ⟨.unit, "任何单位和个人对违反停车管理服务的行为，", "投诉、举报",
    .complain, [.report], none⟩
theorem rule_7678dc79ca7b_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_7678dc79ca7b_9 e h a = .listed ↔ covered check_7678dc79ca7b_9 e h a :=
  covered_iff check_7678dc79ca7b_9 e h a
example : tests check_7678dc79ca7b_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
