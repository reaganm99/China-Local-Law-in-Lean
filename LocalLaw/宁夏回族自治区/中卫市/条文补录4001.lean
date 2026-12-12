import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《中卫市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a93479a93d07
原文节选
第六条（节选）　任何单位和个人对违法养犬行为有权进行劝阻、举报和投诉。
单位及个人监督权核对
-/
def check_b8e19ce71264_6 : Rule := ⟨.unit, "任何单位和个人对违法养犬行为", "进行劝阻、举报和投诉",
    .dissuade, [.report, .complain], none⟩
theorem rule_b8e19ce71264_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_b8e19ce71264_6 e h a = .listed ↔ covered check_b8e19ce71264_6 e h a :=
  covered_iff check_b8e19ce71264_6 e h a
example : tests check_b8e19ce71264_6 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
