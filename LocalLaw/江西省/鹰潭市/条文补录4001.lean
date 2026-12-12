import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文节选
第九条（节选）　任何单位和个人都有保护信江饮用水水源的义务，有权制止和举报污染饮用水水源、破坏饮用水水源保护设施的行为。
单位及个人监督权核对
-/
def check_b61346a612a5_9 : Rule := ⟨.unit, "任何单位和个人都有保护信江饮用水水源的义务，", "制止和举报污染饮用水水源、破坏饮用水水源保护设施的行为",
    .stop, [.report], none⟩
theorem rule_b61346a612a5_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_b61346a612a5_9 e h a = .listed ↔ covered check_b61346a612a5_9 e h a :=
  covered_iff check_b61346a612a5_9 e h a
example : tests check_b61346a612a5_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
