import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第十三条（节选）　牡丹种植者应当科学合理使用农药、肥料，不得使用剧毒、高毒、高残留农药。
相邻行为分别核对义务与禁止
-/
def check_7028c42ba2d4_13 : Rule :=
  ⟨⟨"牡丹种植者", .duty, "科学合理使用农药、肥料"⟩, ⟨"", .ban, "使用剧毒、高毒、高残留农药"⟩⟩
theorem rule_7028c42ba2d4_13 (a b : Evidence) :
    review check_7028c42ba2d4_13 a b =
      (interpret check_7028c42ba2d4_13.first.mode .yes, interpret check_7028c42ba2d4_13.second.mode .yes) ↔
      (a.applies check_7028c42ba2d4_13.first = .yes ∧ a.occurrence check_7028c42ba2d4_13.first = .yes) ∧
      (b.applies check_7028c42ba2d4_13.second = .yes ∧ b.occurrence check_7028c42ba2d4_13.second = .yes) :=
  review_iff check_7028c42ba2d4_13 a b
example : tests check_7028c42ba2d4_13 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第七条（节选）　市、县（市、区）人民政府聘用的协助维护道路交通秩序的人员，应当在公安机关交通管理部门的组织指挥下，协助交通警察参与维护道路交通秩序、疏导交通、劝阻违法行为等道路交通管理工作，但是不得行使交通警察的行政执法权。
相邻行为分别核对义务与禁止
-/
def check_1a070ede4f66_7 : Rule :=
  ⟨⟨"市、县（市、区）人民政府聘用的协助维护道路交通秩序的人员，", .duty, "在公安机关交通管理部门的组织指挥下，协助交通警察参与维护道路交通秩序、疏导交通、劝阻违法行为等道路交通管理工作"⟩, ⟨"但是", .ban, "行使交通警察的行政执法权"⟩⟩
theorem rule_1a070ede4f66_7 (a b : Evidence) :
    review check_1a070ede4f66_7 a b =
      (interpret check_1a070ede4f66_7.first.mode .yes, interpret check_1a070ede4f66_7.second.mode .yes) ↔
      (a.applies check_1a070ede4f66_7.first = .yes ∧ a.occurrence check_1a070ede4f66_7.first = .yes) ∧
      (b.applies check_1a070ede4f66_7.second = .yes ∧ b.occurrence check_1a070ede4f66_7.second = .yes) :=
  review_iff check_1a070ede4f66_7 a b
example : tests check_1a070ede4f66_7 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第三十四条（节选）　市、县（市）供热行政主管部门应当会同市场监督、应急管理等行政管理部门，按照国家有关标准和规范划定供热设施安全保护范围，热生产企业和热经营企业应当设置安全保护范围界限标志。
相邻行为分别核对义务与义务
-/
def check_1a591a385af0_34 : Rule :=
  ⟨⟨"市、县（市）供热行政主管部门", .duty, "会同市场监督、应急管理等行政管理部门，按照国家有关标准和规范划定供热设施安全保护范围"⟩, ⟨"热生产企业和热经营企业", .duty, "设置安全保护范围界限标志"⟩⟩
theorem rule_1a591a385af0_34 (a b : Evidence) :
    review check_1a591a385af0_34 a b =
      (interpret check_1a591a385af0_34.first.mode .yes, interpret check_1a591a385af0_34.second.mode .yes) ↔
      (a.applies check_1a591a385af0_34.first = .yes ∧ a.occurrence check_1a591a385af0_34.first = .yes) ∧
      (b.applies check_1a591a385af0_34.second = .yes ∧ b.occurrence check_1a591a385af0_34.second = .yes) :=
  review_iff check_1a591a385af0_34 a b
example : tests check_1a591a385af0_34 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第四十三条（节选）　热用户有权就供热质量、服务、收费等问题向供热、价格等相关行政管理部门投诉，相关部门应当在接到投诉后及时处理，七日内将处理结果告知投诉人。
相邻行为分别核对权利与义务
-/
def check_1a591a385af0_43 : Rule :=
  ⟨⟨"热用户", .right, "就供热质量、服务、收费等问题向供热、价格等相关行政管理部门投诉"⟩, ⟨"相关部门", .duty, "在接到投诉后及时处理，七日内将处理结果告知投诉人"⟩⟩
theorem rule_1a591a385af0_43 (a b : Evidence) :
    review check_1a591a385af0_43 a b =
      (interpret check_1a591a385af0_43.first.mode .yes, interpret check_1a591a385af0_43.second.mode .yes) ↔
      (a.applies check_1a591a385af0_43.first = .yes ∧ a.occurrence check_1a591a385af0_43.first = .yes) ∧
      (b.applies check_1a591a385af0_43.second = .yes ∧ b.occurrence check_1a591a385af0_43.second = .yes) :=
  review_iff check_1a591a385af0_43 a b
example : tests check_1a591a385af0_43 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

end LocalLaw.Supplement
