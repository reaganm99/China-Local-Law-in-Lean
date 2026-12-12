import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文节选
第七条（节选）　任何单位和个人，都有依法保护鲇鱼山水库饮用水水源的义务，有权对污染和破坏鲇鱼山水库饮用水水源的行为进行制止和检举。
单位及个人监督权核对
-/
def check_d080b10cadfd_7 : Rule := ⟨.unit, "任何单位和个人，都有依法保护鲇鱼山水库饮用水水源的义务，", "对污染和破坏鲇鱼山水库饮用水水源的行为进行制止和检举",
    .stop, [.denounce], none⟩
theorem rule_d080b10cadfd_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_d080b10cadfd_7 e h a = .listed ↔ covered check_d080b10cadfd_7 e h a :=
  covered_iff check_d080b10cadfd_7 e h a
example : tests check_d080b10cadfd_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
