import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《珠海市社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854232913ac
原文节选
第二十条（节选）　任何单位和个人对社会保险基金管理中的违法行为有权投诉和检举。
单位及个人监督权核对
-/
def check_dca747e4086d_20 : Rule := ⟨.unit, "任何单位和个人对社会保险基金管理中的违法行为", "投诉和检举",
    .complain, [.denounce], none⟩
theorem rule_dca747e4086d_20 (e : Evidence) (h : Holder) (a : Act) :
    review check_dca747e4086d_20 e h a = .listed ↔ covered check_dca747e4086d_20 e h a :=
  covered_iff check_dca747e4086d_20 e h a
example : tests check_dca747e4086d_20 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
