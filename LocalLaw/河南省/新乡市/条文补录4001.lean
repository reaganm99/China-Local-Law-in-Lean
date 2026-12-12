import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文节选
第三十四条（节选）　任何组织和个人有权对违反本条例的行为向有关部门检举或者投诉。
组织及个人监督权核对
-/
def check_bc5d833a08e2_34 : Rule := ⟨.organization, "任何组织和个人", "对违反本条例的行为向有关部门检举或者投诉",
    .denounce, [.complain], some "有关部门"⟩
theorem rule_bc5d833a08e2_34 (e : Evidence) (h : Holder) (a : Act) :
    review check_bc5d833a08e2_34 e h a = .listed ↔ covered check_bc5d833a08e2_34 e h a :=
  covered_iff check_bc5d833a08e2_34 e h a
example : tests check_bc5d833a08e2_34 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第九条（节选）　任何单位和个人均有权对违反本条例规定的行为进行举报、投诉。
单位及个人监督权核对
-/
def check_83843349cb10_9 : Rule := ⟨.unit, "任何单位和个人均", "对违反本条例规定的行为进行举报、投诉",
    .report, [.complain], none⟩
theorem rule_83843349cb10_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_83843349cb10_9 e h a = .listed ↔ covered check_83843349cb10_9 e h a :=
  covered_iff check_83843349cb10_9 e h a
example : tests check_83843349cb10_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
