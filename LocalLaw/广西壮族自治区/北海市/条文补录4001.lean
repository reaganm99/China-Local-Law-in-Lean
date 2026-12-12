import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《北海市合浦汉墓群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
原文节选
第十一条（节选）　任何单位和个人都有保护合浦汉墓群的义务，有权劝阻和举报破坏合浦汉墓群的行为。
单位及个人监督权核对
-/
def check_8db319d20e08_11 : Rule := ⟨.unit, "任何单位和个人都有保护合浦汉墓群的义务，", "劝阻和举报破坏合浦汉墓群的行为",
    .dissuade, [.report], none⟩
theorem rule_8db319d20e08_11 (e : Evidence) (h : Holder) (a : Act) :
    review check_8db319d20e08_11 e h a = .listed ↔ covered check_8db319d20e08_11 e h a :=
  covered_iff check_8db319d20e08_11 e h a
example : tests check_8db319d20e08_11 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
