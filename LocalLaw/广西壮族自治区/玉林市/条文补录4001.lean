import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《玉林市苏烟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
原文节选
第九条（节选）　任何单位和个人都有义务保护苏烟水库饮用水水源，有权对污染和破坏苏烟水库饮用水水源的行为进行劝阻、投诉和举报。
单位及个人监督权核对
-/
def check_f9cf6eaa915d_9 : Rule := ⟨.unit, "任何单位和个人都有义务保护苏烟水库饮用水水源，", "对污染和破坏苏烟水库饮用水水源的行为进行劝阻、投诉和举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_f9cf6eaa915d_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_f9cf6eaa915d_9 e h a = .listed ↔ covered check_f9cf6eaa915d_9 e h a :=
  covered_iff check_f9cf6eaa915d_9 e h a
example : tests check_f9cf6eaa915d_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
