import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第八十三条（节选）　市、县级市、区人民代表大会常务委员会可以通过听取专项工作报告、执法检查、质询、询问或者组织代表视察等方式，加强本行政区域内优化营商环境工作监督。
可选行为记录
-/
def check_fdb5285a6d90_83 : Rule :=
  ⟨"市、县级市、区人民代表大会常务委员会", "通过听取专项工作报告、执法检查、质询、询问或者组织代表视察等方式，加强本行政区域内优化营商环境工作监督", .ordinary⟩
theorem rule_fdb5285a6d90_83 (e : Evidence) :
    (review check_fdb5285a6d90_83 e = success check_fdb5285a6d90_83.mode ↔
      e.scope check_fdb5285a6d90_83.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_fdb5285a6d90_83 e = .yes ∧ e.actionRecord check_fdb5285a6d90_83.action = .yes) ∧
    (review check_fdb5285a6d90_83 e = .unused ↔
      e.scope check_fdb5285a6d90_83.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_fdb5285a6d90_83 e, unused_iff check_fdb5285a6d90_83 e⟩
example : tests check_fdb5285a6d90_83 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第三十六条（节选）　常务委员会根据需要可以就法规草案中涉及的重点问题或者人民群众关心的热点问题，组织常务委员会组成人员或者有关市人民代表大会代表开展专题调研、视察。
可选行为记录
-/
def check_277a9dd402aa_36 : Rule :=
  ⟨"常务委员会根据需要", "就法规草案中涉及的重点问题或者人民群众关心的热点问题，组织常务委员会组成人员或者有关市人民代表大会代表开展专题调研、视察", .ordinary⟩
theorem rule_277a9dd402aa_36 (e : Evidence) :
    (review check_277a9dd402aa_36 e = success check_277a9dd402aa_36.mode ↔
      e.scope check_277a9dd402aa_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_277a9dd402aa_36 e = .yes ∧ e.actionRecord check_277a9dd402aa_36.action = .yes) ∧
    (review check_277a9dd402aa_36 e = .unused ↔
      e.scope check_277a9dd402aa_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_277a9dd402aa_36 e, unused_iff check_277a9dd402aa_36 e⟩
example : tests check_277a9dd402aa_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第十四条（节选）　城市或者市镇中心向外延伸的新建道路两侧建筑物的门牌号，也可以由中心向外依次编排。
可选行为记录
-/
def check_38bfce2b8504_14 : Rule :=
  ⟨"城市或者市镇中心向外延伸的新建道路两侧建筑物的门牌号，也", "由中心向外依次编排", .ordinary⟩
theorem rule_38bfce2b8504_14 (e : Evidence) :
    (review check_38bfce2b8504_14 e = success check_38bfce2b8504_14.mode ↔
      e.scope check_38bfce2b8504_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_38bfce2b8504_14 e = .yes ∧ e.actionRecord check_38bfce2b8504_14.action = .yes) ∧
    (review check_38bfce2b8504_14 e = .unused ↔
      e.scope check_38bfce2b8504_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_38bfce2b8504_14 e, unused_iff check_38bfce2b8504_14 e⟩
example : tests check_38bfce2b8504_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第二十五条（节选）　市、县级市、区见义勇为基金会可以会同有关单位开展见义勇为人员专项评选奖励活动。
可选会同行为记录
-/
def check_58f8394d5e5b_25 : Rule :=
  ⟨"市、县级市、区见义勇为基金会", "会同有关单位开展见义勇为人员专项评选奖励活动", .joint⟩
theorem rule_58f8394d5e5b_25 (e : Evidence) :
    (review check_58f8394d5e5b_25 e = success check_58f8394d5e5b_25.mode ↔
      e.scope check_58f8394d5e5b_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_58f8394d5e5b_25 e = .yes ∧ e.actionRecord check_58f8394d5e5b_25.action = .yes) ∧
    (review check_58f8394d5e5b_25 e = .unused ↔
      e.scope check_58f8394d5e5b_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_58f8394d5e5b_25 e, unused_iff check_58f8394d5e5b_25 e⟩
example : tests check_58f8394d5e5b_25 =
    [.jointRecord, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .jointRecord, .jointRecord, .wrongRoute, .pending] := by rfl

/- 《无锡市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186
原文节选
第十条（节选）　从事教育督导的工作量以及工作实绩，可以作为具有专业技术职称的督学职称晋升的业绩成果。
可选行为记录
-/
def check_a851c0dc8868_10 : Rule :=
  ⟨"从事教育督导的工作量以及工作实绩，", "作为具有专业技术职称的督学职称晋升的业绩成果", .ordinary⟩
theorem rule_a851c0dc8868_10 (e : Evidence) :
    (review check_a851c0dc8868_10 e = success check_a851c0dc8868_10.mode ↔
      e.scope check_a851c0dc8868_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a851c0dc8868_10 e = .yes ∧ e.actionRecord check_a851c0dc8868_10.action = .yes) ∧
    (review check_a851c0dc8868_10 e = .unused ↔
      e.scope check_a851c0dc8868_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a851c0dc8868_10 e, unused_iff check_a851c0dc8868_10 e⟩
example : tests check_a851c0dc8868_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第十六条（节选）　建筑区划红线内的燃气工程由建设单位负责，建设单位也可以委托燃气经营企业建设。
可选委托记录
-/
def check_4034f05c8b82_16 : Rule :=
  ⟨"建筑区划红线内的燃气工程由建设单位负责，建设单位也", "委托燃气经营企业建设", .delegate⟩
theorem rule_4034f05c8b82_16 (e : Evidence) :
    (review check_4034f05c8b82_16 e = success check_4034f05c8b82_16.mode ↔
      e.scope check_4034f05c8b82_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4034f05c8b82_16 e = .yes ∧ e.actionRecord check_4034f05c8b82_16.action = .yes) ∧
    (review check_4034f05c8b82_16 e = .unused ↔
      e.scope check_4034f05c8b82_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4034f05c8b82_16 e, unused_iff check_4034f05c8b82_16 e⟩
example : tests check_4034f05c8b82_16 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第十四条（节选）　职业学校在专业设置、校企合作、人员招聘、岗位聘用、绩效工资分配等方面依法享有自主权，可以自主设置人员岗位，确定聘用标准，组织招聘考试。
可选行为记录
-/
def check_1b9d89d6a25f_14 : Rule :=
  ⟨"职业学校在专业设置、校企合作、人员招聘、岗位聘用、绩效工资分配等方面依法享有自主权，", "自主设置人员岗位，确定聘用标准，组织招聘考试", .ordinary⟩
theorem rule_1b9d89d6a25f_14 (e : Evidence) :
    (review check_1b9d89d6a25f_14 e = success check_1b9d89d6a25f_14.mode ↔
      e.scope check_1b9d89d6a25f_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1b9d89d6a25f_14 e = .yes ∧ e.actionRecord check_1b9d89d6a25f_14.action = .yes) ∧
    (review check_1b9d89d6a25f_14 e = .unused ↔
      e.scope check_1b9d89d6a25f_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1b9d89d6a25f_14 e, unused_iff check_1b9d89d6a25f_14 e⟩
example : tests check_1b9d89d6a25f_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
