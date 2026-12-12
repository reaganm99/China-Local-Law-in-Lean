import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文节选
第六条（节选）　任何单位和个人都有享受良好市容和环境卫生的权利，同时负有维护市容和环境卫生、爱护公共设施的义务，对违反本条例的行为有权进行劝阻、举报。
单位及个人监督权核对
-/
def check_706c2240a204_6 : Rule := ⟨.unit, "任何单位和个人都有享受良好市容和环境卫生的权利，同时负有维护市容和环境卫生、爱护公共设施的义务，对违反本条例的行为", "进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_706c2240a204_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_706c2240a204_6 e h a = .listed ↔ covered check_706c2240a204_6 e h a :=
  covered_iff check_706c2240a204_6 e h a
example : tests check_706c2240a204_6 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第七条（节选）　任何单位和个人都有遵守城市规划的义务，并有权对违反城市规划的行为进行检举和控告。
单位及个人监督权核对
-/
def check_2665932de1b0_7 : Rule := ⟨.unit, "任何单位和个人都有遵守城市规划的义务，并", "对违反城市规划的行为进行检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_2665932de1b0_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_2665932de1b0_7 e h a = .listed ↔ covered check_2665932de1b0_7 e h a :=
  covered_iff check_2665932de1b0_7 e h a
example : tests check_2665932de1b0_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第六条（节选）　任何单位和个人都有爱护市政设施的义务，并有权对违反本条例的行为进行制止和举报。
单位及个人监督权核对
-/
def check_e302e78354fc_6 : Rule := ⟨.unit, "任何单位和个人都有爱护市政设施的义务，并", "对违反本条例的行为进行制止和举报",
    .stop, [.report], none⟩
theorem rule_e302e78354fc_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_e302e78354fc_6 e h a = .listed ↔ covered check_e302e78354fc_6 e h a :=
  covered_iff check_e302e78354fc_6 e h a
example : tests check_e302e78354fc_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《本溪市枫树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaf01490a8d
原文节选
第七条（节选）　任何单位和个人都有保护枫树的义务，对侵占或者破坏枫树及其生长环境的行为有权检举和控告。
单位及个人监督权核对
-/
def check_3a9ad7149e42_7 : Rule := ⟨.unit, "任何单位和个人都有保护枫树的义务，对侵占或者破坏枫树及其生长环境的行为", "检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_3a9ad7149e42_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_3a9ad7149e42_7 e h a = .listed ↔ covered check_3a9ad7149e42_7 e h a :=
  covered_iff check_3a9ad7149e42_7 e h a
example : tests check_3a9ad7149e42_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
原文节选
第八条（节选）　任何单位和个人都有保护电力设施的义务，对危害电力设施的行为，有权制止和举报。
单位及个人监督权核对
-/
def check_fd4160b97f50_8 : Rule := ⟨.unit, "任何单位和个人都有保护电力设施的义务，对危害电力设施的行为，", "制止和举报",
    .stop, [.report], none⟩
theorem rule_fd4160b97f50_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_fd4160b97f50_8 e h a = .listed ↔ covered check_fd4160b97f50_8 e h a :=
  covered_iff check_fd4160b97f50_8 e h a
example : tests check_fd4160b97f50_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
