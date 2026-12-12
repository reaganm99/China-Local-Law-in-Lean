import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《金昌市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8
原文节选
第九条（节选）　任何单位和个人都有义务维护乡村清洁，有权劝阻、投诉、举报影响乡村清洁工作的行为。
单位及个人监督权核对
-/
def check_5a0cacbf064b_9 : Rule := ⟨.unit, "任何单位和个人都有义务维护乡村清洁，", "劝阻、投诉、举报影响乡村清洁工作的行为",
    .dissuade, [.complain, .report], none⟩
theorem rule_5a0cacbf064b_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_5a0cacbf064b_9 e h a = .listed ↔ covered check_5a0cacbf064b_9 e h a :=
  covered_iff check_5a0cacbf064b_9 e h a
example : tests check_5a0cacbf064b_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
