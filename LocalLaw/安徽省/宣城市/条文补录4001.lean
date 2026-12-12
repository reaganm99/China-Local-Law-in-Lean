import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文节选
第六条（节选）　任何组织和个人对危害宣纸保护和发展的行为有权举报。
组织及个人监督权核对
-/
def check_408092141103_6 : Rule := ⟨.organization, "任何组织和个人对危害宣纸保护和发展的行为", "举报",
    .report, [], none⟩
theorem rule_408092141103_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_408092141103_6 e h a = .listed ↔ covered check_408092141103_6 e h a :=
  covered_iff check_408092141103_6 e h a
example : tests check_408092141103_6 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
