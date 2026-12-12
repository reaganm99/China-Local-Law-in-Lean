import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第九条（节选）　任何单位和个人均有义务协助和支持保护区管理，并有权对破坏、侵占保护区的行为进行举报。
单位及个人监督权核对
-/
def check_8ea69aa23dd1_9 : Rule := ⟨.unit, "任何单位和个人均有义务协助和支持保护区管理，并", "对破坏、侵占保护区的行为进行举报",
    .report, [], none⟩
theorem rule_8ea69aa23dd1_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_8ea69aa23dd1_9 e h a = .listed ↔ covered check_8ea69aa23dd1_9 e h a :=
  covered_iff check_8ea69aa23dd1_9 e h a
example : tests check_8ea69aa23dd1_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
