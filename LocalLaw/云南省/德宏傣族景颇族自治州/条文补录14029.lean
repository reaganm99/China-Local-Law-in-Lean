import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《德宏傣族景颇族自治州野生鸟类保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec5b24a530a54
原文节选
第十三条（节选）　任何单位和个人都有保护野生鸟类及其栖息地的义务，并有权劝阻、投诉、举报违反本条例的行为。
单位及个人监督权核对
-/
def check_5ae52315fb27_13 : Rule := ⟨.unit, "任何单位和个人都有保护野生鸟类及其栖息地的义务，并", "劝阻、投诉、举报违反本条例的行为",
    .dissuade, [.complain, .report], none⟩
theorem rule_5ae52315fb27_13 (e : Evidence) (h : Holder) (a : Act) :
    review check_5ae52315fb27_13 e h a = .listed ↔ covered check_5ae52315fb27_13 e h a :=
  covered_iff check_5ae52315fb27_13 e h a
example : tests check_5ae52315fb27_13 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
