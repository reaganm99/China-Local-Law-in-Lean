import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文节选
第九条（节选）　任何单位和个人均有保护河道堤防安全、保护水环境和依法参加防汛抢险的义务，并有权制止和举报违反河道管理的行为。
单位及个人监督权核对
-/
def check_a8855950f0cf_9 : Rule := ⟨.unit, "任何单位和个人均有保护河道堤防安全、保护水环境和依法参加防汛抢险的义务，并", "制止和举报违反河道管理的行为",
    .stop, [.report], none⟩
theorem rule_a8855950f0cf_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_a8855950f0cf_9 e h a = .listed ↔ covered check_a8855950f0cf_9 e h a :=
  covered_iff check_a8855950f0cf_9 e h a
example : tests check_a8855950f0cf_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文节选
第十一条（节选）　任何组织和个人都有依法保护照金革命旧址的义务，并有权对损坏行为进行劝阻、举报。
组织及个人监督权核对
-/
def check_0b59817a509b_11 : Rule := ⟨.organization, "任何组织和个人都有依法保护照金革命旧址的义务，并", "对损坏行为进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_0b59817a509b_11 (e : Evidence) (h : Holder) (a : Act) :
    review check_0b59817a509b_11 e h a = .listed ↔ covered check_0b59817a509b_11 e h a :=
  covered_iff check_0b59817a509b_11 e h a
example : tests check_0b59817a509b_11 =
    [.listed, .unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
