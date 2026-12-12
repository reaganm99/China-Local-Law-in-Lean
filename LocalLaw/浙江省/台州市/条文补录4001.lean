import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《台州市长潭水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907c9d646d5cf3
原文节选
第八条（节选）　任何单位和个人都有保护饮用水水源的义务，对污染饮用水水源和破坏饮用水水源保护设施的行为有权劝阻和举报。
单位及个人监督权核对
-/
def check_b34c6488b7fd_8 : Rule := ⟨.unit, "任何单位和个人都有保护饮用水水源的义务，对污染饮用水水源和破坏饮用水水源保护设施的行为", "劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_b34c6488b7fd_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_b34c6488b7fd_8 e h a = .listed ↔ covered check_b34c6488b7fd_8 e h a :=
  covered_iff check_b34c6488b7fd_8 e h a
example : tests check_b34c6488b7fd_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《台州府城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1a9c0b17707
原文节选
第六条（节选）　任何单位和个人都有保护城墙的权利和义务，对损害城墙的行为有权劝阻和举报。
单位及个人监督权核对
-/
def check_898bf84f1a66_6 : Rule := ⟨.unit, "任何单位和个人都有保护城墙的权利和义务，对损害城墙的行为", "劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_898bf84f1a66_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_898bf84f1a66_6 e h a = .listed ↔ covered check_898bf84f1a66_6 e h a :=
  covered_iff check_898bf84f1a66_6 e h a
example : tests check_898bf84f1a66_6 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
