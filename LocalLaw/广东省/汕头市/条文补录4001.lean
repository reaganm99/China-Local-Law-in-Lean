import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第五条（节选）　任何单位和个人都有依法使用市政设施的权利和保护市政设施的义务，对违反本条例的行为有权制止或者举报。
单位及个人监督权核对
-/
def check_cd6c3d1270a5_5 : Rule := ⟨.unit, "任何单位和个人都有依法使用市政设施的权利和保护市政设施的义务，对违反本条例的行为", "制止或者举报",
    .stop, [.report], none⟩
theorem rule_cd6c3d1270a5_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_cd6c3d1270a5_5 e h a = .listed ↔ covered check_cd6c3d1270a5_5 e h a :=
  covered_iff check_cd6c3d1270a5_5 e h a
example : tests check_cd6c3d1270a5_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
