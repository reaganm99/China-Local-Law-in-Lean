import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第九条（节选）　任何单位和个人都有保护涑水河流域生态环境的义务，并有权对损害流域生态环境的行为进行检举和制止。
单位及个人监督权核对
-/
def check_9e1b5bf1216a_9 : Rule := ⟨.unit, "任何单位和个人都有保护涑水河流域生态环境的义务，并", "对损害流域生态环境的行为进行检举和制止",
    .denounce, [.stop], none⟩
theorem rule_9e1b5bf1216a_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_9e1b5bf1216a_9 e h a = .listed ↔ covered check_9e1b5bf1216a_9 e h a :=
  covered_iff check_9e1b5bf1216a_9 e h a
example : tests check_9e1b5bf1216a_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《运城市蒲津渡与蒲州故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8756000e47ba
原文节选
第十二条（节选）　任何单位和个人都有依法保护遗址的义务，有权对破坏、损毁遗址及其保护设施的行为进行制止和举报。
单位及个人监督权核对
-/
def check_66cb47dcb11d_12 : Rule := ⟨.unit, "任何单位和个人都有依法保护遗址的义务，", "对破坏、损毁遗址及其保护设施的行为进行制止和举报",
    .stop, [.report], none⟩
theorem rule_66cb47dcb11d_12 (e : Evidence) (h : Holder) (a : Act) :
    review check_66cb47dcb11d_12 e h a = .listed ↔ covered check_66cb47dcb11d_12 e h a :=
  covered_iff check_66cb47dcb11d_12 e h a
example : tests check_66cb47dcb11d_12 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
