import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第四十四条（节选）　任何组织和个人对于违反工资支付法律、法规的行为有权向人力资源主管部门举报。
组织及个人监督权核对
-/
def check_6ddc9235b69d_44 : Rule := ⟨.organization, "任何组织和个人对于违反工资支付法律、法规的行为", "向人力资源主管部门举报",
    .report, [], some "人力资源主管部门"⟩
theorem rule_6ddc9235b69d_44 (e : Evidence) (h : Holder) (a : Act) :
    review check_6ddc9235b69d_44 e h a = .listed ↔ covered check_6ddc9235b69d_44 e h a :=
  covered_iff check_6ddc9235b69d_44 e h a
example : tests check_6ddc9235b69d_44 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
