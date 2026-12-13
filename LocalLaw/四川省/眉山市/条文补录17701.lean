import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第五十二条（节选）　任何单位或者个人有权向城乡规划主管部门或者其他有关部门举报、控告违反城乡规划的行为，城乡规划主管部门或者其他有关部门应当依法及时受理、查处并予以反馈。
相邻行为分别核对权利与义务
-/
def check_adfa622165bf_52 : Rule :=
  ⟨⟨"任何单位或者个人", .right, "向城乡规划主管部门或者其他有关部门举报、控告违反城乡规划的行为"⟩, ⟨"城乡规划主管部门或者其他有关部门", .duty, "依法及时受理、查处并予以反馈"⟩⟩
theorem rule_adfa622165bf_52 (a b : Evidence) :
    review check_adfa622165bf_52 a b =
      (interpret check_adfa622165bf_52.first.mode .yes, interpret check_adfa622165bf_52.second.mode .yes) ↔
      (a.applies check_adfa622165bf_52.first = .yes ∧ a.occurrence check_adfa622165bf_52.first = .yes) ∧
      (b.applies check_adfa622165bf_52.second = .yes ∧ b.occurrence check_adfa622165bf_52.second = .yes) :=
  review_iff check_adfa622165bf_52 a b
example : tests check_adfa622165bf_52 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第三十三条（节选）　从事车辆维修、清洗、装饰和金属加工、石材加工、木材加工、再生资源回收的单位和个人，应当采取有效措施防止污水、粉尘、油污、噪声、有毒有害气体等污染环境，并保持经营场所及周边环境整洁，不得占用道路和公共场所。
相邻行为分别核对义务与禁止
-/
def check_97d3876da6a5_33 : Rule :=
  ⟨⟨"从事车辆维修、清洗、装饰和金属加工、石材加工、木材加工、再生资源回收的单位和个人，", .duty, "采取有效措施防止污水、粉尘、油污、噪声、有毒有害气体等污染环境，并保持经营场所及周边环境整洁"⟩, ⟨"", .ban, "占用道路和公共场所"⟩⟩
theorem rule_97d3876da6a5_33 (a b : Evidence) :
    review check_97d3876da6a5_33 a b =
      (interpret check_97d3876da6a5_33.first.mode .yes, interpret check_97d3876da6a5_33.second.mode .yes) ↔
      (a.applies check_97d3876da6a5_33.first = .yes ∧ a.occurrence check_97d3876da6a5_33.first = .yes) ∧
      (b.applies check_97d3876da6a5_33.second = .yes ∧ b.occurrence check_97d3876da6a5_33.second = .yes) :=
  review_iff check_97d3876da6a5_33 a b
example : tests check_97d3876da6a5_33 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
