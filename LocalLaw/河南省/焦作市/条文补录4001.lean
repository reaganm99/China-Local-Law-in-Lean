import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第九条（节选）　任何单位和个人都有依法保护公园的义务，对违反本条例的行为有权劝阻、举报和控告。
单位及个人监督权核对
-/
def check_d5c8356ed507_9 : Rule := ⟨.unit, "任何单位和个人都有依法保护公园的义务，对违反本条例的行为", "劝阻、举报和控告",
    .dissuade, [.report, .accuse], none⟩
theorem rule_d5c8356ed507_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_d5c8356ed507_9 e h a = .listed ↔ covered check_d5c8356ed507_9 e h a :=
  covered_iff check_d5c8356ed507_9 e h a
example : tests check_d5c8356ed507_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第九条（节选）　任何单位和个人都有权制止、检举破坏北山生态环境的行为。
单位及个人监督权核对
-/
def check_1083206f7556_9 : Rule := ⟨.unit, "任何单位和个人都", "制止、检举破坏北山生态环境的行为",
    .stop, [.denounce], none⟩
theorem rule_1083206f7556_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_1083206f7556_9 e h a = .listed ↔ covered check_1083206f7556_9 e h a :=
  covered_iff check_1083206f7556_9 e h a
example : tests check_1083206f7556_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文节选
第九条（节选）　任何单位和个人都有权对损害城市绿化及其设施的行为进行劝阻、投诉和举报。
单位及个人监督权核对
-/
def check_49d37d16ddd2_9 : Rule := ⟨.unit, "任何单位和个人都", "对损害城市绿化及其设施的行为进行劝阻、投诉和举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_49d37d16ddd2_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_49d37d16ddd2_9 e h a = .listed ↔ covered check_49d37d16ddd2_9 e h a :=
  covered_iff check_49d37d16ddd2_9 e h a
example : tests check_49d37d16ddd2_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
