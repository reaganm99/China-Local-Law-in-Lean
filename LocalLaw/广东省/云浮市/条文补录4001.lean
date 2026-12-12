import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第九条（节选）　任何单位和个人有依法排水和保护排水与污水处理设施的义务，有权对违反本条例的行为进行举报和投诉。
单位及个人监督权核对
-/
def check_a17d194bf51c_9 : Rule := ⟨.unit, "任何单位和个人有依法排水和保护排水与污水处理设施的义务，", "对违反本条例的行为进行举报和投诉",
    .report, [.complain], none⟩
theorem rule_a17d194bf51c_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_a17d194bf51c_9 e h a = .listed ↔ covered check_a17d194bf51c_9 e h a :=
  covered_iff check_a17d194bf51c_9 e h a
example : tests check_a17d194bf51c_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文节选
第十八条（节选）　任何单位和个人对违反本条例规定的行为有权进行举报。
单位及个人监督权核对
-/
def check_4f588c050059_18 : Rule := ⟨.unit, "任何单位和个人对违反本条例规定的行为", "进行举报",
    .report, [], none⟩
theorem rule_4f588c050059_18 (e : Evidence) (h : Holder) (a : Act) :
    review check_4f588c050059_18 e h a = .listed ↔ covered check_4f588c050059_18 e h a :=
  covered_iff check_4f588c050059_18 e h a
example : tests check_4f588c050059_18 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
