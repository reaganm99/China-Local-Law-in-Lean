import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第四十六条（节选）　任何单位和个人对违反生活垃圾分类管理的行为有权进行制止、投诉和举报。
单位及个人监督权核对
-/
def check_bf401be61809_46 : Rule := ⟨.unit, "任何单位和个人对违反生活垃圾分类管理的行为", "进行制止、投诉和举报",
    .stop, [.complain, .report], none⟩
theorem rule_bf401be61809_46 (e : Evidence) (h : Holder) (a : Act) :
    review check_bf401be61809_46 e h a = .listed ↔ covered check_bf401be61809_46 e h a :=
  covered_iff check_bf401be61809_46 e h a
example : tests check_bf401be61809_46 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
