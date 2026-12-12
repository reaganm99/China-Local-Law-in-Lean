import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第九条（节选）　任何单位和个人都有保护本市华侨历史遗存的义务，有权制止和举报破坏、损毁、侵占华侨历史遗存的行为。
单位及个人监督权核对
-/
def check_498a603c3610_9 : Rule := ⟨.unit, "任何单位和个人都有保护本市华侨历史遗存的义务，", "制止和举报破坏、损毁、侵占华侨历史遗存的行为",
    .stop, [.report], none⟩
theorem rule_498a603c3610_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_498a603c3610_9 e h a = .listed ↔ covered check_498a603c3610_9 e h a :=
  covered_iff check_498a603c3610_9 e h a
example : tests check_498a603c3610_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第七条（节选）　任何单位和个人都有保护历史文化名城的义务，对违反本条例的行为有权进行劝阻、举报和控告。
单位及个人监督权核对
-/
def check_5233eeaf1b03_7 : Rule := ⟨.unit, "任何单位和个人都有保护历史文化名城的义务，对违反本条例的行为", "进行劝阻、举报和控告",
    .dissuade, [.report, .accuse], none⟩
theorem rule_5233eeaf1b03_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_5233eeaf1b03_7 e h a = .listed ↔ covered check_5233eeaf1b03_7 e h a :=
  covered_iff check_5233eeaf1b03_7 e h a
example : tests check_5233eeaf1b03_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文节选
第九条（节选）　任何单位和个人有依法保护内沟河环境的义务，有权对违反本条例的行为进行劝阻、举报和控告。
单位及个人监督权核对
-/
def check_e0bd56d29013_9 : Rule := ⟨.unit, "任何单位和个人有依法保护内沟河环境的义务，", "对违反本条例的行为进行劝阻、举报和控告",
    .dissuade, [.report, .accuse], none⟩
theorem rule_e0bd56d29013_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_e0bd56d29013_9 e h a = .listed ↔ covered check_e0bd56d29013_9 e h a :=
  covered_iff check_e0bd56d29013_9 e h a
example : tests check_e0bd56d29013_9 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文节选
第七条（节选）　任何单位和个人都有依法保护海丝史迹的义务，并有权对破坏海丝史迹的行为进行劝阻、检举和控告。
单位及个人监督权核对
-/
def check_65606d3832da_7 : Rule := ⟨.unit, "任何单位和个人都有依法保护海丝史迹的义务，并", "对破坏海丝史迹的行为进行劝阻、检举和控告",
    .dissuade, [.denounce, .accuse], none⟩
theorem rule_65606d3832da_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_65606d3832da_7 e h a = .listed ↔ covered check_65606d3832da_7 e h a :=
  covered_iff check_65606d3832da_7 e h a
example : tests check_65606d3832da_7 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
