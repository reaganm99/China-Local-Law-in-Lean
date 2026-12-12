import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第六条（节选）　任何单位和个人都有权对破坏或者污染供水水源、损害供水设施和违法用水的行为进行举报。
单位及个人监督权核对
-/
def check_26073ceee461_6 : Rule := ⟨.unit, "任何单位和个人都", "对破坏或者污染供水水源、损害供水设施和违法用水的行为进行举报",
    .report, [], none⟩
theorem rule_26073ceee461_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_26073ceee461_6 e h a = .listed ↔ covered check_26073ceee461_6 e h a :=
  covered_iff check_26073ceee461_6 e h a
example : tests check_26073ceee461_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第五条（节选）　任何单位和个人都有保护基本农田的义务，并有权检举、控告侵占、破坏基本农田和其他违反本条例的行为。
单位及个人监督权核对
-/
def check_3f953737490f_5 : Rule := ⟨.unit, "任何单位和个人都有保护基本农田的义务，并", "检举、控告侵占、破坏基本农田和其他违反本条例的行为",
    .denounce, [.accuse], none⟩
theorem rule_3f953737490f_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_3f953737490f_5 e h a = .listed ↔ covered check_3f953737490f_5 e h a :=
  covered_iff check_3f953737490f_5 e h a
example : tests check_3f953737490f_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文节选
第五条（节选）　任何单位和个人都有保护大气环境的义务，并有权对污染大气环境的单位和个人进行检举和控告；
单位及个人监督权核对
-/
def check_efcd18cdaea5_5 : Rule := ⟨.unit, "任何单位和个人都有保护大气环境的义务，并", "对污染大气环境的单位和个人进行检举和控告",
    .denounce, [.accuse], none⟩
theorem rule_efcd18cdaea5_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_efcd18cdaea5_5 e h a = .listed ↔ covered check_efcd18cdaea5_5 e h a :=
  covered_iff check_efcd18cdaea5_5 e h a
example : tests check_efcd18cdaea5_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第八条（节选）　任何单位和个人都有享受良好的市容和环境卫生的权利，有维护市容和环境卫生、爱护公共环境卫生设施的义务，有权对违反本条例的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_de04d8fbddfd_8 : Rule := ⟨.unit, "任何单位和个人都有享受良好的市容和环境卫生的权利，有维护市容和环境卫生、爱护公共环境卫生设施的义务，", "对违反本条例的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_de04d8fbddfd_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_de04d8fbddfd_8 e h a = .listed ↔ covered check_de04d8fbddfd_8 e h a :=
  covered_iff check_de04d8fbddfd_8 e h a
example : tests check_de04d8fbddfd_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《合肥市水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d
原文节选
第五条（节选）　任何单位和个人都有保护水工程设施的义务，对危害水工程设施安全和侵占水工程设施的行为，有权制止、检举和控告。
单位及个人监督权核对
-/
def check_5f508ca6ec35_5 : Rule := ⟨.unit, "任何单位和个人都有保护水工程设施的义务，对危害水工程设施安全和侵占水工程设施的行为，", "制止、检举和控告",
    .stop, [.denounce, .accuse], none⟩
theorem rule_5f508ca6ec35_5 (e : Evidence) (h : Holder) (a : Act) :
    review check_5f508ca6ec35_5 e h a = .listed ↔ covered check_5f508ca6ec35_5 e h a :=
  covered_iff check_5f508ca6ec35_5 e h a
example : tests check_5f508ca6ec35_5 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第七条（节选）　任何单位和个人都有依法保护水资源、水工程和节约用水的义务，并有权制止、控告和检举违反本办法的行为。
单位及个人监督权核对
-/
def check_c6737056e579_7 : Rule := ⟨.unit, "任何单位和个人都有依法保护水资源、水工程和节约用水的义务，并", "制止、控告和检举违反本办法的行为",
    .stop, [.accuse, .denounce], none⟩
theorem rule_c6737056e579_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_c6737056e579_7 e h a = .listed ↔ covered check_c6737056e579_7 e h a :=
  covered_iff check_c6737056e579_7 e h a
example : tests check_c6737056e579_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文节选
第六条（节选）　任何单位和个人都有保护环城公园资源和设施的义务，并有权制止、检举破坏环城公园资源和设施的行为。
单位及个人监督权核对
-/
def check_f0ff3d26269a_6 : Rule := ⟨.unit, "任何单位和个人都有保护环城公园资源和设施的义务，并", "制止、检举破坏环城公园资源和设施的行为",
    .stop, [.denounce], none⟩
theorem rule_f0ff3d26269a_6 (e : Evidence) (h : Holder) (a : Act) :
    review check_f0ff3d26269a_6 e h a = .listed ↔ covered check_f0ff3d26269a_6 e h a :=
  covered_iff check_f0ff3d26269a_6 e h a
example : tests check_f0ff3d26269a_6 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .listed, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第七条（节选）　任何单位和个人均有保护饮用水水源环境和饮用水水源及其相关设施的义务，并有权对污染和破坏饮用水水源环境和饮用水水源相关设施的行为进行举报。
单位及个人监督权核对
-/
def check_a377b3df02c0_7 : Rule := ⟨.unit, "任何单位和个人均有保护饮用水水源环境和饮用水水源及其相关设施的义务，并", "对污染和破坏饮用水水源环境和饮用水水源相关设施的行为进行举报",
    .report, [], none⟩
theorem rule_a377b3df02c0_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_a377b3df02c0_7 e h a = .listed ↔ covered check_a377b3df02c0_7 e h a :=
  covered_iff check_a377b3df02c0_7 e h a
example : tests check_a377b3df02c0_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
