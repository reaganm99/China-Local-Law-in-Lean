import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第五条（节选）　任何单位和个人都有爱护公路路产的义务,有权检举和控告破坏或者损坏公路路产、影响公路安全的行为。
单位及个人监督权核对
-/
def check_f40cfcc2e551_5 : Rule := ⟨.unit, "任何单位和个人都有爱护公路路产的义务,", "检举和控告破坏或者损坏公路路产、影响公路安全的行为",
    .denounce, [.accuse], none⟩
theorem rule_f40cfcc2e551_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_f40cfcc2e551_5 e h a = .listed ↔ covered check_f40cfcc2e551_5 e h a :=
  covered_iff check_f40cfcc2e551_5 e h a
example : tests check_f40cfcc2e551_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《青岛市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171871096b7626b
原文节选
第十三条（节选）　任何单位和个人都有保护古树名木的义务,对违反本办法的行为有权制止、检举、控告。
单位及个人监督权核对
-/
def check_1a04b8594d5d_13 : Rule := ⟨.unit, "任何单位和个人都有保护古树名木的义务,对违反本办法的行为", "制止、检举、控告",
    .stop, [.denounce, .accuse], none⟩
theorem rule_1a04b8594d5d_13 (e : Evidence) (h : Holder) (a : Act) :
    review check_1a04b8594d5d_13 e h a = .listed ↔ covered check_1a04b8594d5d_13 e h a :=
  covered_iff check_1a04b8594d5d_13 e h a
example : tests check_1a04b8594d5d_13 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第七条（节选）　对破坏城市绿化以及绿化设施的行为，任何单位和个人有权进行劝阻、投诉和举报。
单位及个人监督权核对
-/
def check_12abdb80a507_7 : Rule := ⟨.unit, "对破坏城市绿化以及绿化设施的行为，任何单位和个人", "进行劝阻、投诉和举报",
    .dissuade, [.complain, .report], none⟩
theorem rule_12abdb80a507_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_12abdb80a507_7 e h a = .listed ↔ covered check_12abdb80a507_7 e h a :=
  covered_iff check_12abdb80a507_7 e h a
example : tests check_12abdb80a507_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第五十条（节选）　任何单位和个人都有依法排水和保护排水设施的义务，有权对违反本条例规定的行为进行制止、投诉和举报。
单位及个人监督权核对
-/
def check_4b3429cc2146_50 : Rule := ⟨.unit, "任何单位和个人都有依法排水和保护排水设施的义务，", "对违反本条例规定的行为进行制止、投诉和举报",
    .stop, [.complain, .report], none⟩
theorem rule_4b3429cc2146_50 (e : Evidence) (h : Holder) (a : Act) :
    review check_4b3429cc2146_50 e h a = .listed ↔ covered check_4b3429cc2146_50 e h a :=
  covered_iff check_4b3429cc2146_50 e h a
example : tests check_4b3429cc2146_50 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
原文节选
第五条（节选）　任何单位和个人都有保护大气环境的义务，有权检举和控告污染大气环境的行为。
单位及个人监督权核对
-/
def check_1f8d1c09cb9c_5 : Rule := ⟨.unit, "任何单位和个人都有保护大气环境的义务，", "检举和控告污染大气环境的行为",
    .denounce, [.accuse], none⟩
theorem rule_1f8d1c09cb9c_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_1f8d1c09cb9c_5 e h a = .listed ↔ covered check_1f8d1c09cb9c_5 e h a :=
  covered_iff check_1f8d1c09cb9c_5 e h a
example : tests check_1f8d1c09cb9c_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
