import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第八条（节选）　任何单位和个人都有对保护区内自然环境和自然资源进行保护的义务，并有权对破坏、侵占保护区的单位和个人进行检举、控告。
单位及个人监督权核对
-/
def check_6c24c17b7428_8 : Rule := ⟨.unit, "任何单位和个人都有对保护区内自然环境和自然资源进行保护的义务，并", "对破坏、侵占保护区的单位和个人进行检举、控告",
    .denounce, [.accuse], none⟩
theorem rule_6c24c17b7428_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_6c24c17b7428_8 e h a = .listed ↔ covered check_6c24c17b7428_8 e h a :=
  covered_iff check_6c24c17b7428_8 e h a
example : tests check_6c24c17b7428_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《岳阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4587a2e6ddd
原文节选
第八条（节选）　任何单位和个人都有保护山体水体的义务，有权制止、检举侵占、破坏山体水体的行为。
单位及个人监督权核对
-/
def check_0a46cba3cfdc_8 : Rule := ⟨.unit, "任何单位和个人都有保护山体水体的义务，", "制止、检举侵占、破坏山体水体的行为",
    .stop, [.denounce], none⟩
theorem rule_0a46cba3cfdc_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_0a46cba3cfdc_8 e h a = .listed ↔ covered check_0a46cba3cfdc_8 e h a :=
  covered_iff check_0a46cba3cfdc_8 e h a
example : tests check_0a46cba3cfdc_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
