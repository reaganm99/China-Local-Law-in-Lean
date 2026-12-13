import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第三十六条（节选）　未经县（区）供热用热行政主管部门同意，任何单位和个人不得擅自处置热源和供热共用管网的所有权和经营权。
明示同意或批准门槛核对
-/
def check_196f303b1151_36 : Rule :=
  ⟨"未经县（区）供热用热行政主管部门同意，任何单位和个人不得擅自", "县（区）供热用热行政主管部门", (some .consent), true, "处置热源和供热共用管网的所有权和经营权"⟩
theorem rule_196f303b1151_36 (e : Evidence) :
    review check_196f303b1151_36 e = .triggered ↔ triggered check_196f303b1151_36 e :=
  triggered_iff check_196f303b1151_36 e
example : tests check_196f303b1151_36 =
    [.triggered, .notTriggered, .pending, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered] := by rfl

/- 《兰州市城市园林绿化管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d602722a3176
原文节选
第十五条（节选）　本办法适用范围内所种的树木，均不得擅自砍伐、移植。
擅自行为禁止核对
-/
def check_ea376b4fdee0_15 : Rule :=
  ⟨"本办法适用范围内所种的树木，均不得擅自", "", none, true, "砍伐、移植"⟩
theorem rule_ea376b4fdee0_15 (e : Evidence) :
    review check_ea376b4fdee0_15 e = .triggered ↔ triggered check_ea376b4fdee0_15 e :=
  triggered_iff check_ea376b4fdee0_15 e
example : tests check_ea376b4fdee0_15 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《兰州市城市园林绿化管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d602722a3176
原文节选
第二十条（节选）　市、区（县）城市园林绿化专业单位应对行道树和干道绿带的树木适时修剪，其他单位和个人不得擅自处置。
擅自行为禁止核对
-/
def check_ea376b4fdee0_20 : Rule :=
  ⟨"市、区（县）城市园林绿化专业单位应对行道树和干道绿带的树木适时修剪，其他单位和个人不得擅自", "", none, true, "处置"⟩
theorem rule_ea376b4fdee0_20 (e : Evidence) :
    review check_ea376b4fdee0_20 e = .triggered ↔ triggered check_ea376b4fdee0_20 e :=
  triggered_iff check_ea376b4fdee0_20 e
example : tests check_ea376b4fdee0_20 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《兰州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1
原文节选
第十七条（节选）　任何单位和个人未经批准，不得擅自建设公墓、骨灰堂、农村公益性墓地。
明示同意或批准门槛核对
-/
def check_1bbf353f357e_17 : Rule :=
  ⟨"任何单位和个人未经批准，不得擅自", "", (some .approval), true, "建设公墓、骨灰堂、农村公益性墓地"⟩
theorem rule_1bbf353f357e_17 (e : Evidence) :
    review check_1bbf353f357e_17 e = .triggered ↔ triggered check_1bbf353f357e_17 e :=
  triggered_iff check_1bbf353f357e_17 e
example : tests check_1bbf353f357e_17 =
    [.triggered, .notTriggered, .pending, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .notTriggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
