import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《衡水湖水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
原文节选
第九条（节选）　任何单位和个人都有保护衡水湖水质的义务，并有权对违反本条例规定的行为进行投诉或者举报。
单位及个人监督权核对
-/
def check_d15d64d8fec7_9 : Rule := ⟨.unit, "任何单位和个人都有保护衡水湖水质的义务，并", "对违反本条例规定的行为进行投诉或者举报",
    .complain, [.report], none⟩
theorem rule_d15d64d8fec7_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_d15d64d8fec7_9 e h a = .listed ↔ covered check_d15d64d8fec7_9 e h a :=
  covered_iff check_d15d64d8fec7_9 e h a
example : tests check_d15d64d8fec7_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
