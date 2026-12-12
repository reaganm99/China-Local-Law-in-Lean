import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《三明市万寿岩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820be686263
原文节选
第二十一条（节选）　任何单位和个人都有依法保护万寿岩遗址的义务，对危及、损害遗址及其环境的行为都有权劝阻和举报。
单位及个人监督权核对
-/
def check_c289e5bf08d1_21 : Rule := ⟨.unit, "任何单位和个人都有依法保护万寿岩遗址的义务，对危及、损害遗址及其环境的行为都", "劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_c289e5bf08d1_21 (e : Evidence) (h : Holder) (a : Act) :
    review check_c289e5bf08d1_21 e h a = .listed ↔ covered check_c289e5bf08d1_21 e h a :=
  covered_iff check_c289e5bf08d1_21 e h a
example : tests check_c289e5bf08d1_21 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
