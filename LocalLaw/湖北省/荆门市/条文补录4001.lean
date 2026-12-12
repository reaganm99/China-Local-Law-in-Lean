import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《荆门市屈家岭遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018497f2b15027cd
原文节选
第十条（节选）　任何单位和个人都有义务保护屈家岭遗址，并有权对危害屈家岭遗址及其保护设施的行为进行劝阻、举报。
单位及个人监督权核对
-/
def check_7f8ef39a9961_10 : Rule := ⟨.unit, "任何单位和个人都有义务保护屈家岭遗址，并", "对危害屈家岭遗址及其保护设施的行为进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_7f8ef39a9961_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_7f8ef39a9961_10 e h a = .listed ↔ covered check_7f8ef39a9961_10 e h a :=
  covered_iff check_7f8ef39a9961_10 e h a
example : tests check_7f8ef39a9961_10 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
