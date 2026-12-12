import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第二十五条（节选）　市人民政府司法行政部门负责由政府各部门承担的立法规划、年度立法计划、专项立法计划组织、协调、督促和落实工作。
直接负责事项
-/
def check_6afa2c987780_25 : Rule := ⟨.direct, "市人民政府司法行政部门", "由政府各部门承担的立法规划、年度立法计划、专项立法计划组织、协调、督促和落实工作"⟩
theorem rule_6afa2c987780_25 (x : Record) :
    assess check_6afa2c987780_25 x = .missing ↔
      x.inScope check_6afa2c987780_25.office check_6afa2c987780_25.matter = .yes ∧
      allocation check_6afa2c987780_25 x = .yes ∧ x.performed check_6afa2c987780_25.office check_6afa2c987780_25.matter = .no :=
  missing_iff _ _
example : tests check_6afa2c987780_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第五条（节选）　发改、公安、财政、自然资源、生态环境、住建、水务、卫生健康、应急管理、市场监管、营商、城管执法等部门在各自的职责范围内，做好城市供水用水的相关管理工作。
职责分工事项
-/
def check_d8e0969f6ada_5 : Rule := ⟨.allocated, "发改、公安、财政、自然资源、生态环境、住建、水务、卫生健康、应急管理、市场监管、营商、城管执法等部门", "做好城市供水用水的相关管理工作"⟩
theorem rule_d8e0969f6ada_5 (x : Record) :
    assess check_d8e0969f6ada_5 x = .missing ↔
      x.inScope check_d8e0969f6ada_5.office check_d8e0969f6ada_5.matter = .yes ∧
      allocation check_d8e0969f6ada_5 x = .yes ∧ x.performed check_d8e0969f6ada_5.office check_d8e0969f6ada_5.matter = .no :=
  missing_iff _ _
example : tests check_d8e0969f6ada_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《绥化市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163
原文节选
第四条（节选）　发改、住建、财政、国土、规划、林业、水务、环保、公安、安监、工商、质监、体育、文化旅游、地震、民宗、民政等有关部门按照各自职责，做好城市公园的相关工作。
职责分工事项
-/
def check_e1337683b5ad_4 : Rule := ⟨.allocated, "发改、住建、财政、国土、规划、林业、水务、环保、公安、安监、工商、质监、体育、文化旅游、地震、民宗、民政等有关部门", "做好城市公园的相关工作"⟩
theorem rule_e1337683b5ad_4 (x : Record) :
    assess check_e1337683b5ad_4 x = .missing ↔
      x.inScope check_e1337683b5ad_4.office check_e1337683b5ad_4.matter = .yes ∧
      allocation check_e1337683b5ad_4 x = .yes ∧ x.performed check_e1337683b5ad_4.office check_e1337683b5ad_4.matter = .no :=
  missing_iff _ _
example : tests check_e1337683b5ad_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文节选
第五条（节选）　各相关部门应当在各自职责范围内，共同做好城市市容和环境卫生管理的相关工作。
职责分工事项
-/
def check_210b5451dcb0_5 : Rule := ⟨.allocated, "各相关部门", "共同做好城市市容和环境卫生管理的相关工作"⟩
theorem rule_210b5451dcb0_5 (x : Record) :
    assess check_210b5451dcb0_5 x = .missing ↔
      x.inScope check_210b5451dcb0_5.office check_210b5451dcb0_5.matter = .yes ∧
      allocation check_210b5451dcb0_5 x = .yes ∧ x.performed check_210b5451dcb0_5.office check_210b5451dcb0_5.matter = .no :=
  missing_iff _ _
example : tests check_210b5451dcb0_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《绥化市小型农田水利设施建设与管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9d148ef4e6f
原文节选
第五条（节选）　农业农村主管部门负责本行政区域内小型农田水利设施建设、管护以及有效运行等监督管理工作。
直接负责事项
-/
def check_eb61a839c594_5 : Rule := ⟨.direct, "农业农村主管部门", "本行政区域内小型农田水利设施建设、管护以及有效运行等监督管理工作"⟩
theorem rule_eb61a839c594_5 (x : Record) :
    assess check_eb61a839c594_5 x = .missing ↔
      x.inScope check_eb61a839c594_5.office check_eb61a839c594_5.matter = .yes ∧
      allocation check_eb61a839c594_5 x = .yes ∧ x.performed check_eb61a839c594_5.office check_eb61a839c594_5.matter = .no :=
  missing_iff _ _
example : tests check_eb61a839c594_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文节选
第六条（节选）　各级人民政府市容环境卫生主管部门负责本行政区域餐厨废弃物投放、收集、运输、处置的监督管理工作。
直接负责事项
-/
def check_da97ba154304_6 : Rule := ⟨.direct, "各级人民政府市容环境卫生主管部门", "本行政区域餐厨废弃物投放、收集、运输、处置的监督管理工作"⟩
theorem rule_da97ba154304_6 (x : Record) :
    assess check_da97ba154304_6 x = .missing ↔
      x.inScope check_da97ba154304_6.office check_da97ba154304_6.matter = .yes ∧
      allocation check_da97ba154304_6 x = .yes ∧ x.performed check_da97ba154304_6.office check_da97ba154304_6.matter = .no :=
  missing_iff _ _
example : tests check_da97ba154304_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
