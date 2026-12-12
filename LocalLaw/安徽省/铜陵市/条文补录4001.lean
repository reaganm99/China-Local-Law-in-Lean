import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《铜陵市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d6ff3095b3b
原文节选
第十六条（节选）　任何单位和个人对违反本条例的行为有权向城市管理部门投诉、举报。
单位及个人监督权核对
-/
def check_0a50ec50996c_16 : Rule := ⟨.unit, "任何单位和个人对违反本条例的行为", "向城市管理部门投诉、举报",
    .complain, [.report], some "城市管理部门"⟩
theorem rule_0a50ec50996c_16 (e : Evidence) (h : Holder) (a : Act) :
    review check_0a50ec50996c_16 e h a = .listed ↔ covered check_0a50ec50996c_16 e h a :=
  covered_iff check_0a50ec50996c_16 e h a
example : tests check_0a50ec50996c_16 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
