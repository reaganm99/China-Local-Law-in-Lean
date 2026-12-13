import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第七条（节选）　任何单位和个人都有保护基本农田的义务，并有权检举和控告侵占、破坏基本农田及其他违反本条例的行为。
单位及个人监督权核对
-/
def check_8cc958491582_7 : Rule := ⟨.unit, "任何单位和个人都有保护基本农田的义务，并", "检举和控告侵占、破坏基本农田及其他违反本条例的行为",
    .denounce, [.accuse], none⟩
theorem rule_8cc958491582_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_8cc958491582_7 e h a = .listed ↔ covered check_8cc958491582_7 e h a :=
  covered_iff check_8cc958491582_7 e h a
example : tests check_8cc958491582_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
