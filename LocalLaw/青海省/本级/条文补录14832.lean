import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第二十八条（节选）　公办学校财产属于国有资产，县级以上人民政府教育行政部门和学校应当按照国有资产管理的法律、法规及有关规定保护公办学校财产，任何单位和个人不得非法占有、使用、处分。
同句分段核对义务与禁止
-/
def check_824ff4829c3a_28 : Rule :=
  ⟨⟨"公办学校财产属于国有资产，县级以上人民政府教育行政部门和学校", .duty, "按照国有资产管理的法律、法规及有关规定保护公办学校财产"⟩, ⟨"任何单位和个人", .ban, "非法占有、使用、处分"⟩⟩
theorem rule_824ff4829c3a_28 (a b : Evidence) :
    review check_824ff4829c3a_28 a b =
      (interpret check_824ff4829c3a_28.first.mode .yes, interpret check_824ff4829c3a_28.second.mode .yes) ↔
      (a.applies check_824ff4829c3a_28.first = .yes ∧ a.occurrence check_824ff4829c3a_28.first = .yes) ∧
      (b.applies check_824ff4829c3a_28.second = .yes ∧ b.occurrence check_824ff4829c3a_28.second = .yes) :=
  review_iff check_824ff4829c3a_28 a b
example : tests check_824ff4829c3a_28 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第三十二条（节选）　任何单位不得占用教师编制，不得安排教师从事与教育教学无关的工作。
同句分段核对禁止与禁止
-/
def check_824ff4829c3a_32 : Rule :=
  ⟨⟨"任何单位", .ban, "占用教师编制"⟩, ⟨"", .ban, "安排教师从事与教育教学无关的工作"⟩⟩
theorem rule_824ff4829c3a_32 (a b : Evidence) :
    review check_824ff4829c3a_32 a b =
      (interpret check_824ff4829c3a_32.first.mode .yes, interpret check_824ff4829c3a_32.second.mode .yes) ↔
      (a.applies check_824ff4829c3a_32.first = .yes ∧ a.occurrence check_824ff4829c3a_32.first = .yes) ∧
      (b.applies check_824ff4829c3a_32.second = .yes ∧ b.occurrence check_824ff4829c3a_32.second = .yes) :=
  review_iff check_824ff4829c3a_32 a b
example : tests check_824ff4829c3a_32 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第三十一条（节选）　草原承包经营者或者草原使用者应当合理利用草原，不得超载放牧。
同句分段核对义务与禁止
-/
def check_d4ff5d87c899_31 : Rule :=
  ⟨⟨"草原承包经营者或者草原使用者", .duty, "合理利用草原"⟩, ⟨"", .ban, "超载放牧"⟩⟩
theorem rule_d4ff5d87c899_31 (a b : Evidence) :
    review check_d4ff5d87c899_31 a b =
      (interpret check_d4ff5d87c899_31.first.mode .yes, interpret check_d4ff5d87c899_31.second.mode .yes) ↔
      (a.applies check_d4ff5d87c899_31.first = .yes ∧ a.occurrence check_d4ff5d87c899_31.first = .yes) ∧
      (b.applies check_d4ff5d87c899_31.second = .yes ∧ b.occurrence check_d4ff5d87c899_31.second = .yes) :=
  review_iff check_d4ff5d87c899_31 a b
example : tests check_d4ff5d87c899_31 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第四十一条（节选）　任何单位和个人不得破坏草原保护标志和围栏等草原保护设施，不得擅自占用或者改变用途。
同句分段核对禁止与禁止
-/
def check_d4ff5d87c899_41 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "破坏草原保护标志和围栏等草原保护设施"⟩, ⟨"", .ban, "擅自占用或者改变用途"⟩⟩
theorem rule_d4ff5d87c899_41 (a b : Evidence) :
    review check_d4ff5d87c899_41 a b =
      (interpret check_d4ff5d87c899_41.first.mode .yes, interpret check_d4ff5d87c899_41.second.mode .yes) ↔
      (a.applies check_d4ff5d87c899_41.first = .yes ∧ a.occurrence check_d4ff5d87c899_41.first = .yes) ∧
      (b.applies check_d4ff5d87c899_41.second = .yes ∧ b.occurrence check_d4ff5d87c899_41.second = .yes) :=
  review_iff check_d4ff5d87c899_41 a b
example : tests check_d4ff5d87c899_41 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第十条（节选）　交通行政部门应当依法实施对从事道路客运、货运、机动车维修、机动车驾驶人培训的单位、个人的资格管理和道路运输站（场）的行业管理；对设置的交通标志、标线，应当保持清晰、醒目、规范、完整。
同句分段核对义务与义务
-/
def check_066e86fbdc3a_10 : Rule :=
  ⟨⟨"交通行政部门", .duty, "依法实施对从事道路客运、货运、机动车维修、机动车驾驶人培训的单位、个人的资格管理和道路运输站（场）的行业管理"⟩, ⟨"对设置的交通标志、标线，", .duty, "保持清晰、醒目、规范、完整"⟩⟩
theorem rule_066e86fbdc3a_10 (a b : Evidence) :
    review check_066e86fbdc3a_10 a b =
      (interpret check_066e86fbdc3a_10.first.mode .yes, interpret check_066e86fbdc3a_10.second.mode .yes) ↔
      (a.applies check_066e86fbdc3a_10.first = .yes ∧ a.occurrence check_066e86fbdc3a_10.first = .yes) ∧
      (b.applies check_066e86fbdc3a_10.second = .yes ∧ b.occurrence check_066e86fbdc3a_10.second = .yes) :=
  review_iff check_066e86fbdc3a_10 a b
example : tests check_066e86fbdc3a_10 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第十三条（节选）　班线客运经营者取得经营许可后，应当向公众连续提供运输服务，不得擅自暂停、终止或者转让班线运输。
同句分段核对义务与禁止
-/
def check_2b44766a6920_13 : Rule :=
  ⟨⟨"班线客运经营者取得经营许可后，", .duty, "向公众连续提供运输服务"⟩, ⟨"", .ban, "擅自暂停、终止或者转让班线运输"⟩⟩
theorem rule_2b44766a6920_13 (a b : Evidence) :
    review check_2b44766a6920_13 a b =
      (interpret check_2b44766a6920_13.first.mode .yes, interpret check_2b44766a6920_13.second.mode .yes) ↔
      (a.applies check_2b44766a6920_13.first = .yes ∧ a.occurrence check_2b44766a6920_13.first = .yes) ∧
      (b.applies check_2b44766a6920_13.second = .yes ∧ b.occurrence check_2b44766a6920_13.second = .yes) :=
  review_iff check_2b44766a6920_13 a b
example : tests check_2b44766a6920_13 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第三十一条（节选）　道路运输车辆驾驶人员应当随车携带道路运输证、从业资格证，道路运输证上载明的名称应当与车辆行驶证和道路运输经营许可证上的名称一致。
同句分段核对义务与义务
-/
def check_2b44766a6920_31 : Rule :=
  ⟨⟨"道路运输车辆驾驶人员", .duty, "随车携带道路运输证、从业资格证"⟩, ⟨"道路运输证上载明的名称", .duty, "与车辆行驶证和道路运输经营许可证上的名称一致"⟩⟩
theorem rule_2b44766a6920_31 (a b : Evidence) :
    review check_2b44766a6920_31 a b =
      (interpret check_2b44766a6920_31.first.mode .yes, interpret check_2b44766a6920_31.second.mode .yes) ↔
      (a.applies check_2b44766a6920_31.first = .yes ∧ a.occurrence check_2b44766a6920_31.first = .yes) ∧
      (b.applies check_2b44766a6920_31.second = .yes ∧ b.occurrence check_2b44766a6920_31.second = .yes) :=
  review_iff check_2b44766a6920_31 a b
example : tests check_2b44766a6920_31 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第四十二条（节选）　客运站（场）经营者应当公示营运线路、里程、起止停靠站点、班次和客车类型等级、始发时间、票价以及服务收费项目、收费标准等，不得自立名目向进站发班车辆收取费用。
同句分段核对义务与禁止
-/
def check_2b44766a6920_42 : Rule :=
  ⟨⟨"客运站（场）经营者", .duty, "公示营运线路、里程、起止停靠站点、班次和客车类型等级、始发时间、票价以及服务收费项目、收费标准等"⟩, ⟨"", .ban, "自立名目向进站发班车辆收取费用"⟩⟩
theorem rule_2b44766a6920_42 (a b : Evidence) :
    review check_2b44766a6920_42 a b =
      (interpret check_2b44766a6920_42.first.mode .yes, interpret check_2b44766a6920_42.second.mode .yes) ↔
      (a.applies check_2b44766a6920_42.first = .yes ∧ a.occurrence check_2b44766a6920_42.first = .yes) ∧
      (b.applies check_2b44766a6920_42.second = .yes ∧ b.occurrence check_2b44766a6920_42.second = .yes) :=
  review_iff check_2b44766a6920_42 a b
example : tests check_2b44766a6920_42 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第四十条（节选）　高速公路入口处应当标明允许通行的车辆行驶速度，驶入高速公路的车辆应当按照交通标志行驶。
同句分段核对义务与义务
-/
def check_32250ed8d37c_40 : Rule :=
  ⟨⟨"高速公路入口处", .duty, "标明允许通行的车辆行驶速度"⟩, ⟨"驶入高速公路的车辆", .duty, "按照交通标志行驶"⟩⟩
theorem rule_32250ed8d37c_40 (a b : Evidence) :
    review check_32250ed8d37c_40 a b =
      (interpret check_32250ed8d37c_40.first.mode .yes, interpret check_32250ed8d37c_40.second.mode .yes) ↔
      (a.applies check_32250ed8d37c_40.first = .yes ∧ a.occurrence check_32250ed8d37c_40.first = .yes) ∧
      (b.applies check_32250ed8d37c_40.second = .yes ∧ b.occurrence check_32250ed8d37c_40.second = .yes) :=
  review_iff check_32250ed8d37c_40 a b
example : tests check_32250ed8d37c_40 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
