import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文节选
第十条（节选）　任何单位和个人都有依法保护灵渠的义务，并有权对违反本条例的行为进行制止和举报。
单位及个人监督权核对
-/
def check_7d08e748f54f_10 : Rule := ⟨.unit, "任何单位和个人都有依法保护灵渠的义务，并", "对违反本条例的行为进行制止和举报",
    .stop, [.report], none⟩
theorem rule_7d08e748f54f_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_7d08e748f54f_10 e h a = .listed ↔ covered check_7d08e748f54f_10 e h a :=
  covered_iff check_7d08e748f54f_10 e h a
example : tests check_7d08e748f54f_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
