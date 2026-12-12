import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《嘉兴市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc
原文节选
第四条（节选）　对于违反本条例的行为，任何单位和个人有权进行举报和投诉。
单位及个人监督权核对
-/
def check_9afbb6882797_4 : Rule := ⟨.unit, "对于违反本条例的行为，任何单位和个人", "进行举报和投诉",
    .report, [.complain], none⟩
theorem rule_9afbb6882797_4 (e : Evidence) (h : Holder) (a : Act) :
    review check_9afbb6882797_4 e h a = .listed ↔ covered check_9afbb6882797_4 e h a :=
  covered_iff check_9afbb6882797_4 e h a
example : tests check_9afbb6882797_4 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
