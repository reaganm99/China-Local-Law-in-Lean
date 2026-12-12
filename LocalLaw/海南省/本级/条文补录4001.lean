import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第九条（节选）　任何单位和个人都有依法使用市政设施的权利和保护市政设施的义务，并有权制止、检举和控告破坏、盗窃市政设施的行为和其他违反本条例的行为。
单位及个人监督权核对
-/
def check_814bb514de71_9 : Rule := ⟨.unit, "任何单位和个人都有依法使用市政设施的权利和保护市政设施的义务，并", "制止、检举和控告破坏、盗窃市政设施的行为和其他违反本条例的行为",
    .stop, [.denounce, .accuse], none⟩
theorem rule_814bb514de71_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_814bb514de71_9 e h a = .listed ↔ covered check_814bb514de71_9 e h a :=
  covered_iff check_814bb514de71_9 e h a
example : tests check_814bb514de71_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文节选
第八条（节选）　任何单位和个人都有保护沿海防护林的义务，对破坏沿海防护林的违法行为，有权制止和检举。
单位及个人监督权核对
-/
def check_8e65e8c1b75f_8 : Rule := ⟨.unit, "任何单位和个人都有保护沿海防护林的义务，对破坏沿海防护林的违法行为，", "制止和检举",
    .stop, [.denounce], none⟩
theorem rule_8e65e8c1b75f_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_8e65e8c1b75f_8 e h a = .listed ↔ covered check_8e65e8c1b75f_8 e h a :=
  covered_iff check_8e65e8c1b75f_8 e h a
example : tests check_8e65e8c1b75f_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
