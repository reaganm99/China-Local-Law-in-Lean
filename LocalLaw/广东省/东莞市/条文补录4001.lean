import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文节选
第七条（节选）　任何单位和个人都有环境保护义务，有权对零散工业废水污染环境的行为进行检举。
单位及个人监督权核对
-/
def check_5075cc15ef91_7 : Rule := ⟨.unit, "任何单位和个人都有环境保护义务，", "对零散工业废水污染环境的行为进行检举",
    .denounce, [], none⟩
theorem rule_5075cc15ef91_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_5075cc15ef91_7 e h a = .listed ↔ covered check_5075cc15ef91_7 e h a :=
  covered_iff check_5075cc15ef91_7 e h a
example : tests check_5075cc15ef91_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
