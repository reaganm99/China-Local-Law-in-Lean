import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第三十六条（节选）　任何组织和个人都有保护黄河河道的义务，并有权对涉河违法违规的行为投诉、举报。
组织及个人监督权核对
-/
def check_149fc2916d13_36 : Rule := ⟨.organization, "任何组织和个人都有保护黄河河道的义务，并", "对涉河违法违规的行为投诉、举报",
    .complain, [.report], none⟩
theorem rule_149fc2916d13_36 (e : Evidence) (h : Holder) (a : Act) :
    review check_149fc2916d13_36 e h a = .listed ↔ covered check_149fc2916d13_36 e h a :=
  covered_iff check_149fc2916d13_36 e h a
example : tests check_149fc2916d13_36 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
