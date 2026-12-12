import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《江门市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
原文节选
第八条（节选）　任何单位或者个人都有依法保护海丝史迹的义务，有权检举损坏海丝史迹的行为。
单位及个人监督权核对
-/
def check_a943fb54a33d_8 : Rule := ⟨.unit, "任何单位或者个人都有依法保护海丝史迹的义务，", "检举损坏海丝史迹的行为",
    .denounce, [], none⟩
theorem rule_a943fb54a33d_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_a943fb54a33d_8 e h a = .listed ↔ covered check_a943fb54a33d_8 e h a :=
  covered_iff check_a943fb54a33d_8 e h a
example : tests check_a943fb54a33d_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
