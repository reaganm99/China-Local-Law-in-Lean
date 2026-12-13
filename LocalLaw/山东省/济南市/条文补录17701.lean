import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第八十三条（节选）　对涂改、伪造、变造、非法印制的房屋所有权证、房屋他项权证或者登记证明，房屋登记机构应当依法予以收缴，违法行为人应当承担相应的法律责任。
相邻行为分别核对义务与义务
-/
def check_94a182d77e32_83 : Rule :=
  ⟨⟨"对涂改、伪造、变造、非法印制的房屋所有权证、房屋他项权证或者登记证明，房屋登记机构", .duty, "依法予以收缴"⟩, ⟨"违法行为人", .duty, "承担相应的法律责任"⟩⟩
theorem rule_94a182d77e32_83 (a b : Evidence) :
    review check_94a182d77e32_83 a b =
      (interpret check_94a182d77e32_83.first.mode .yes, interpret check_94a182d77e32_83.second.mode .yes) ↔
      (a.applies check_94a182d77e32_83.first = .yes ∧ a.occurrence check_94a182d77e32_83.first = .yes) ∧
      (b.applies check_94a182d77e32_83.second = .yes ∧ b.occurrence check_94a182d77e32_83.second = .yes) :=
  review_iff check_94a182d77e32_83 a b
example : tests check_94a182d77e32_83 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《济南市绩效管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
原文节选
第十七条（节选）　绩效管理工作机构、绩效管理专项考核部门、绩效责任单位应当针对绩效管理中的突出问题，系统分析，研究对策，改进工作，提升绩效管理水平，必要时应当邀请有关专家、利害关系人参加。
相邻行为分别核对义务与义务
-/
def check_183554a0a20c_17 : Rule :=
  ⟨⟨"绩效管理工作机构、绩效管理专项考核部门、绩效责任单位", .duty, "针对绩效管理中的突出问题，系统分析，研究对策，改进工作，提升绩效管理水平"⟩, ⟨"必要时", .duty, "邀请有关专家、利害关系人参加"⟩⟩
theorem rule_183554a0a20c_17 (a b : Evidence) :
    review check_183554a0a20c_17 a b =
      (interpret check_183554a0a20c_17.first.mode .yes, interpret check_183554a0a20c_17.second.mode .yes) ↔
      (a.applies check_183554a0a20c_17.first = .yes ∧ a.occurrence check_183554a0a20c_17.first = .yes) ∧
      (b.applies check_183554a0a20c_17.second = .yes ∧ b.occurrence check_183554a0a20c_17.second = .yes) :=
  review_iff check_183554a0a20c_17 a b
example : tests check_183554a0a20c_17 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
