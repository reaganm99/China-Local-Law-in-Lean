import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《肇庆市农业水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a206826a914bfb
原文节选
第七条（节选）　任何单位和个人都有权对农业水污染行为进行劝阻、举报或者投诉。
单位及个人监督权核对
-/
def check_9a6424013e15_7 : Rule := ⟨.unit, "任何单位和个人都", "对农业水污染行为进行劝阻、举报或者投诉",
    .dissuade, [.report, .complain], none⟩
theorem rule_9a6424013e15_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_9a6424013e15_7 e h a = .listed ↔ covered check_9a6424013e15_7 e h a :=
  covered_iff check_9a6424013e15_7 e h a
example : tests check_9a6424013e15_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
