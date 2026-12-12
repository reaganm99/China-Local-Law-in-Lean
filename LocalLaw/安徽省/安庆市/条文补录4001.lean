import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第十条（节选）　任何单位和个人都有保护风景名胜资源和设施的义务，有权制止、举报破坏风景名胜资源和设施的行为。
单位及个人监督权核对
-/
def check_1477b432ceba_10 : Rule := ⟨.unit, "任何单位和个人都有保护风景名胜资源和设施的义务，", "制止、举报破坏风景名胜资源和设施的行为",
    .stop, [.report], none⟩
theorem rule_1477b432ceba_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_1477b432ceba_10 e h a = .listed ↔ covered check_1477b432ceba_10 e h a :=
  covered_iff check_1477b432ceba_10 e h a
example : tests check_1477b432ceba_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文节选
第十条（节选）　任何单位和个人都有保护风景名胜资源的义务，有权制止、检举破坏风景名胜资源的行为。
单位及个人监督权核对
-/
def check_d08131d3167d_10 : Rule := ⟨.unit, "任何单位和个人都有保护风景名胜资源的义务，", "制止、检举破坏风景名胜资源的行为",
    .stop, [.denounce], none⟩
theorem rule_d08131d3167d_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_d08131d3167d_10 e h a = .listed ↔ covered check_d08131d3167d_10 e h a :=
  covered_iff check_d08131d3167d_10 e h a
example : tests check_d08131d3167d_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《安庆市菱湖风景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95
原文节选
第五条（节选）　任何单位和个人都有保护风景区资源和设施的义务，有权制止、检举破坏风景区资源和设施的行为。
单位及个人监督权核对
-/
def check_fd76dc0af5b4_5 : Rule := ⟨.unit, "任何单位和个人都有保护风景区资源和设施的义务，", "制止、检举破坏风景区资源和设施的行为",
    .stop, [.denounce], none⟩
theorem rule_fd76dc0af5b4_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_fd76dc0af5b4_5 e h a = .listed ↔ covered check_fd76dc0af5b4_5 e h a :=
  covered_iff check_fd76dc0af5b4_5 e h a
example : tests check_fd76dc0af5b4_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
