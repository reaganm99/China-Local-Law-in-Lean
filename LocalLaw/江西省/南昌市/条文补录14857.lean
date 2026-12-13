import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第三十一条（节选）　任何单位和个人对违反本条例的行为有权向市交通运输主管部门投诉。
单位及个人监督权核对
-/
def check_abe2e8cb0423_31 : Rule := ⟨.unit, "任何单位和个人对违反本条例的行为", "向市交通运输主管部门投诉",
    .complain, [], some "市交通运输主管部门"⟩
theorem rule_abe2e8cb0423_31 (e : Evidence) (h : Holder) (a : Act) :
    review check_abe2e8cb0423_31 e h a = .listed ↔ covered check_abe2e8cb0423_31 e h a :=
  covered_iff check_abe2e8cb0423_31 e h a
example : tests check_abe2e8cb0423_31 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
