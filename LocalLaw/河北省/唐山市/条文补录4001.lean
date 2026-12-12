import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《唐山市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070
原文节选
第十一条（节选）　任何单位和个人有权对违反本条例的行为进行制止和举报。
单位及个人监督权核对
-/
def check_7a147b275d23_11 : Rule := ⟨.unit, "任何单位和个人", "对违反本条例的行为进行制止和举报",
    .stop, [.report], none⟩
theorem rule_7a147b275d23_11 (e : Evidence) (h : Holder) (a : Act) :
    review check_7a147b275d23_11 e h a = .listed ↔ covered check_7a147b275d23_11 e h a :=
  covered_iff check_7a147b275d23_11 e h a
example : tests check_7a147b275d23_11 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第七条（节选）　任何单位和个人都有依法参加防震减灾活动的义务，并有权制止和举报阻碍、破坏防震减灾工作的行为。
单位及个人监督权核对
-/
def check_514c960d3cd1_7 : Rule := ⟨.unit, "任何单位和个人都有依法参加防震减灾活动的义务，并", "制止和举报阻碍、破坏防震减灾工作的行为",
    .stop, [.report], none⟩
theorem rule_514c960d3cd1_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_514c960d3cd1_7 e h a = .listed ↔ covered check_514c960d3cd1_7 e h a :=
  covered_iff check_514c960d3cd1_7 e h a
example : tests check_514c960d3cd1_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
