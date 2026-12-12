import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《齐齐哈尔市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a78a5b36480
原文节选
第六条（节选）　任何单位和个人都有权对破坏城镇排水与污水处理设施的行为进行举报和投诉。
单位及个人监督权核对
-/
def check_e7ff7a4e0033_6 : Rule := ⟨.unit, "任何单位和个人都", "对破坏城镇排水与污水处理设施的行为进行举报和投诉",
    .report, [.complain], none⟩
theorem rule_e7ff7a4e0033_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_e7ff7a4e0033_6 e h a = .listed ↔ covered check_e7ff7a4e0033_6 e h a :=
  covered_iff check_e7ff7a4e0033_6 e h a
example : tests check_e7ff7a4e0033_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
