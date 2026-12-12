import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文节选
第九条（节选）　任何单位和个人均有权对违反本条例规定的行为进行举报、投诉。
单位及个人监督权核对
-/
def check_856b8d6d6417_9 : Rule := ⟨.unit, "任何单位和个人均", "对违反本条例规定的行为进行举报、投诉",
    .report, [.complain], none⟩
theorem rule_856b8d6d6417_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_856b8d6d6417_9 e h a = .listed ↔ covered check_856b8d6d6417_9 e h a :=
  covered_iff check_856b8d6d6417_9 e h a
example : tests check_856b8d6d6417_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《鹤壁市浚县古城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463
原文节选
第十条（节选）　任何单位和个人都有依法保护浚县古城的义务，有权对破坏浚县古城的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_a41118621cb2_10 : Rule := ⟨.unit, "任何单位和个人都有依法保护浚县古城的义务，", "对破坏浚县古城的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_a41118621cb2_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_a41118621cb2_10 e h a = .listed ↔ covered check_a41118621cb2_10 e h a :=
  covered_iff check_a41118621cb2_10 e h a
example : tests check_a41118621cb2_10 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
