import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文节选
第十条（节选）　任何单位和个人都有保护仙女湖水体的义务，有权制止和检举污染和破坏仙女湖水体的行为。
单位及个人监督权核对
-/
def check_2b5c4e9dd3b9_10 : Rule := ⟨.unit, "任何单位和个人都有保护仙女湖水体的义务，", "制止和检举污染和破坏仙女湖水体的行为",
    .stop, [.denounce], none⟩
theorem rule_2b5c4e9dd3b9_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_2b5c4e9dd3b9_10 e h a = .listed ↔ covered check_2b5c4e9dd3b9_10 e h a :=
  covered_iff check_2b5c4e9dd3b9_10 e h a
example : tests check_2b5c4e9dd3b9_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《江西仰天岗国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0900b9d11ed7
原文节选
第七条（节选）　任何单位和个人都有权制止、检举破坏森林公园内资源与环境的行为。
单位及个人监督权核对
-/
def check_cc1afb0255c4_7 : Rule := ⟨.unit, "任何单位和个人都", "制止、检举破坏森林公园内资源与环境的行为",
    .stop, [.denounce], none⟩
theorem rule_cc1afb0255c4_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_cc1afb0255c4_7 e h a = .listed ↔ covered check_cc1afb0255c4_7 e h a :=
  covered_iff check_cc1afb0255c4_7 e h a
example : tests check_cc1afb0255c4_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
