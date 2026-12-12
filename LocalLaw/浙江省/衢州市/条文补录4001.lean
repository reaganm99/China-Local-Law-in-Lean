import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文节选
第十条（节选）　任何组织和个人，对破坏历史文化街区及其历史建筑的违法行为，有权劝阻、举报。
组织及个人监督权核对
-/
def check_4b0f51f78fb4_10 : Rule := ⟨.organization, "任何组织和个人，对破坏历史文化街区及其历史建筑的违法行为，", "劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_4b0f51f78fb4_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_4b0f51f78fb4_10 e h a = .listed ↔ covered check_4b0f51f78fb4_10 e h a :=
  covered_iff check_4b0f51f78fb4_10 e h a
example : tests check_4b0f51f78fb4_10 =
    [.listed, .unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
