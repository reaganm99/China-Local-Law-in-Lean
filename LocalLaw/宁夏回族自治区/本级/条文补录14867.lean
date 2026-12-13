import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《宁夏回族自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01639107d449534b
原文节选
第十二条（节选）　任何组织和个人对违反本条例的行为有权进行举报和控告。
组织及个人监督权核对
-/
def check_09f06efc14a4_12 : Rule := ⟨.organization, "任何组织和个人对违反本条例的行为", "进行举报和控告",
    .report, [.accuse], none⟩
theorem rule_09f06efc14a4_12 (e : Evidence) (h : Holder) (a : Act) :
    review check_09f06efc14a4_12 e h a = .listed ↔ covered check_09f06efc14a4_12 e h a :=
  covered_iff check_09f06efc14a4_12 e h a
example : tests check_09f06efc14a4_12 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
