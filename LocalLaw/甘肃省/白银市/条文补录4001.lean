import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《白银市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0
原文节选
第二十六条（节选）　任何单位和个人对违反本条例的行为，有权制止、投诉或者举报。
单位及个人监督权核对
-/
def check_e01d2490cd33_26 : Rule := ⟨.unit, "任何单位和个人对违反本条例的行为，", "制止、投诉或者举报",
    .stop, [.complain, .report], none⟩
theorem rule_e01d2490cd33_26 (e : Evidence) (h : Holder) (a : Act) :
    review check_e01d2490cd33_26 e h a = .listed ↔ covered check_e01d2490cd33_26 e h a :=
  covered_iff check_e01d2490cd33_26 e h a
example : tests check_e01d2490cd33_26 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第九条（节选）　任何单位和个人都有义务保护水环境，并有权对破坏祖厉河流域水环境的行为进行检举。
单位及个人监督权核对
-/
def check_0dfddc58cb18_9 : Rule := ⟨.unit, "任何单位和个人都有义务保护水环境，并", "对破坏祖厉河流域水环境的行为进行检举",
    .denounce, [], none⟩
theorem rule_0dfddc58cb18_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_0dfddc58cb18_9 e h a = .listed ↔ covered check_0dfddc58cb18_9 e h a :=
  covered_iff check_0dfddc58cb18_9 e h a
example : tests check_0dfddc58cb18_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
