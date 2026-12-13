import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第二十二条（节选）　企业可以通过综合管理服务平台一次性递交口岸监管部门需要的标准化电子信息，口岸监管部门应当将处理结果通过平台向企业反馈。
并列分句核对可选行为与义务
-/
def check_8238a70eabf2_22 : Rule :=
  ⟨⟨"企业", .option, "通过综合管理服务平台一次性递交口岸监管部门需要的标准化电子信息"⟩, ⟨"口岸监管部门", .duty, "将处理结果通过平台向企业反馈"⟩⟩
theorem rule_8238a70eabf2_22 (a b : Evidence) :
    review check_8238a70eabf2_22 a b =
      (interpret check_8238a70eabf2_22.first.mode .yes, interpret check_8238a70eabf2_22.second.mode .yes) ↔
      (a.applies check_8238a70eabf2_22.first = .yes ∧ a.occurrence check_8238a70eabf2_22.first = .yes) ∧
      (b.applies check_8238a70eabf2_22.second = .yes ∧ b.occurrence check_8238a70eabf2_22.second = .yes) :=
  review_iff check_8238a70eabf2_22 a b
example : tests check_8238a70eabf2_22 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第三十八条（节选）　对涉嫌妨碍公平竞争行为，任何单位和个人有权向监督检查部门举报，监督检查部门应当为举报人保密。
并列分句核对权利与义务
-/
def check_189e56389d61_38 : Rule :=
  ⟨⟨"对涉嫌妨碍公平竞争行为，任何单位和个人", .right, "向监督检查部门举报"⟩, ⟨"监督检查部门", .duty, "为举报人保密"⟩⟩
theorem rule_189e56389d61_38 (a b : Evidence) :
    review check_189e56389d61_38 a b =
      (interpret check_189e56389d61_38.first.mode .yes, interpret check_189e56389d61_38.second.mode .yes) ↔
      (a.applies check_189e56389d61_38.first = .yes ∧ a.occurrence check_189e56389d61_38.first = .yes) ∧
      (b.applies check_189e56389d61_38.second = .yes ∧ b.occurrence check_189e56389d61_38.second = .yes) :=
  review_iff check_189e56389d61_38 a b
example : tests check_189e56389d61_38 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第四十六条（节选）　车辆在高速公路行驶中遇前方车辆停车排队等候或者缓慢行驶时，应当依次排队，开启危险报警闪光灯，不得占用应急车道或者在路肩上行驶、停车。
并列分句核对义务与禁止
-/
def check_cfc84faa2a5f_46 : Rule :=
  ⟨⟨"车辆在高速公路行驶中遇前方车辆停车排队等候或者缓慢行驶时，", .duty, "依次排队，开启危险报警闪光灯"⟩, ⟨"", .ban, "占用应急车道或者在路肩上行驶、停车"⟩⟩
theorem rule_cfc84faa2a5f_46 (a b : Evidence) :
    review check_cfc84faa2a5f_46 a b =
      (interpret check_cfc84faa2a5f_46.first.mode .yes, interpret check_cfc84faa2a5f_46.second.mode .yes) ↔
      (a.applies check_cfc84faa2a5f_46.first = .yes ∧ a.occurrence check_cfc84faa2a5f_46.first = .yes) ∧
      (b.applies check_cfc84faa2a5f_46.second = .yes ∧ b.occurrence check_cfc84faa2a5f_46.second = .yes) :=
  review_iff check_cfc84faa2a5f_46 a b
example : tests check_cfc84faa2a5f_46 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第二十条（节选）　学校、幼儿园应当建立未成年人体质健康监测制度，发现未成年人出现营养不良、近视、超重肥胖、脊柱侧弯等倾向或者有导致体质下降的不良行为习惯，应当进行必要的管理、干预，并通知其父母或者其他监护人实施矫治。
并列分句核对义务与义务
-/
def check_db4030f7699c_20 : Rule :=
  ⟨⟨"学校、幼儿园", .duty, "建立未成年人体质健康监测制度，发现未成年人出现营养不良、近视、超重肥胖、脊柱侧弯等倾向或者有导致体质下降的不良行为习惯"⟩, ⟨"", .duty, "进行必要的管理、干预，并通知其父母或者其他监护人实施矫治"⟩⟩
theorem rule_db4030f7699c_20 (a b : Evidence) :
    review check_db4030f7699c_20 a b =
      (interpret check_db4030f7699c_20.first.mode .yes, interpret check_db4030f7699c_20.second.mode .yes) ↔
      (a.applies check_db4030f7699c_20.first = .yes ∧ a.occurrence check_db4030f7699c_20.first = .yes) ∧
      (b.applies check_db4030f7699c_20.second = .yes ∧ b.occurrence check_db4030f7699c_20.second = .yes) :=
  review_iff check_db4030f7699c_20 a b
example : tests check_db4030f7699c_20 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《福建省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c679531dd68df
原文节选
第十九条（节选）　水利工程所有者或者管理者应当在水利工程管理范围和保护范围的边界设立界桩、公告牌、警示标志等标识，任何组织和个人不得擅自移动、破坏。
并列分句核对义务与禁止
-/
def check_9d12f80c5e90_19 : Rule :=
  ⟨⟨"水利工程所有者或者管理者", .duty, "在水利工程管理范围和保护范围的边界设立界桩、公告牌、警示标志等标识"⟩, ⟨"任何组织和个人", .ban, "擅自移动、破坏"⟩⟩
theorem rule_9d12f80c5e90_19 (a b : Evidence) :
    review check_9d12f80c5e90_19 a b =
      (interpret check_9d12f80c5e90_19.first.mode .yes, interpret check_9d12f80c5e90_19.second.mode .yes) ↔
      (a.applies check_9d12f80c5e90_19.first = .yes ∧ a.occurrence check_9d12f80c5e90_19.first = .yes) ∧
      (b.applies check_9d12f80c5e90_19.second = .yes ∧ b.occurrence check_9d12f80c5e90_19.second = .yes) :=
  review_iff check_9d12f80c5e90_19 a b
example : tests check_9d12f80c5e90_19 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
