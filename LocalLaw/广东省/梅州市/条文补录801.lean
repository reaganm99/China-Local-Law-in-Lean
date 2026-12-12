import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第五条（节选）　市、县级人民政府农业农村主管部门负责指导农村生活垃圾分类工作和村庄保洁长效机制建设。
直接负责事项
-/
def check_cf4c0f4f1741_5 : Rule := ⟨.direct, "市、县级人民政府农业农村主管部门", "指导农村生活垃圾分类工作和村庄保洁长效机制建设"⟩
theorem rule_cf4c0f4f1741_5 (x : Record) :
    assess check_cf4c0f4f1741_5 x = .missing ↔
      x.inScope check_cf4c0f4f1741_5.office check_cf4c0f4f1741_5.matter = .yes ∧
      allocation check_cf4c0f4f1741_5 x = .yes ∧ x.performed check_cf4c0f4f1741_5.office check_cf4c0f4f1741_5.matter = .no :=
  missing_iff _ _
example : tests check_cf4c0f4f1741_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第二十条（节选）　市、县级人民政府负责本行政区域内农村生活垃圾处理设施的建设和日常维护。
直接负责事项
-/
def check_cf4c0f4f1741_20 : Rule := ⟨.direct, "市、县级人民政府", "本行政区域内农村生活垃圾处理设施的建设和日常维护"⟩
theorem rule_cf4c0f4f1741_20 (x : Record) :
    assess check_cf4c0f4f1741_20 x = .missing ↔
      x.inScope check_cf4c0f4f1741_20.office check_cf4c0f4f1741_20.matter = .yes ∧
      allocation check_cf4c0f4f1741_20 x = .yes ∧ x.performed check_cf4c0f4f1741_20.office check_cf4c0f4f1741_20.matter = .no :=
  missing_iff _ _
example : tests check_cf4c0f4f1741_20 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第十八条（节选）　市人民代表大会有关的专门委员会、常务委员会有关工作机构、市人民政府司法行政部门在各自职责范围内组织实施。
职责分工事项
-/
def check_91a94061c1d1_18 : Rule := ⟨.allocated, "市人民代表大会有关的专门委员会、常务委员会有关工作机构、市人民政府司法行政部门", "组织实施"⟩
theorem rule_91a94061c1d1_18 (x : Record) :
    assess check_91a94061c1d1_18 x = .missing ↔
      x.inScope check_91a94061c1d1_18.office check_91a94061c1d1_18.matter = .yes ∧
      allocation check_91a94061c1d1_18 x = .yes ∧ x.performed check_91a94061c1d1_18.office check_91a94061c1d1_18.matter = .no :=
  missing_iff _ _
example : tests check_91a94061c1d1_18 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第五条（节选）　县级人民政府市容和环境卫生行政主管部门负责本行政区域内市容和环境卫生管理工作。
直接负责事项
-/
def check_e4f9fb83b21e_5 : Rule := ⟨.direct, "县级人民政府市容和环境卫生行政主管部门", "本行政区域内市容和环境卫生管理工作"⟩
theorem rule_e4f9fb83b21e_5 (x : Record) :
    assess check_e4f9fb83b21e_5 x = .missing ↔
      x.inScope check_e4f9fb83b21e_5.office check_e4f9fb83b21e_5.matter = .yes ∧
      allocation check_e4f9fb83b21e_5 x = .yes ∧ x.performed check_e4f9fb83b21e_5.office check_e4f9fb83b21e_5.matter = .no :=
  missing_iff _ _
example : tests check_e4f9fb83b21e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文节选
第二十六条（节选）　资金主管部门负责暴雨灾害应急保障资金的分配、管理与监督。
直接负责事项
-/
def check_4ea2c4fcaf04_26 : Rule := ⟨.direct, "资金主管部门", "暴雨灾害应急保障资金的分配、管理与监督"⟩
theorem rule_4ea2c4fcaf04_26 (x : Record) :
    assess check_4ea2c4fcaf04_26 x = .missing ↔
      x.inScope check_4ea2c4fcaf04_26.office check_4ea2c4fcaf04_26.matter = .yes ∧
      allocation check_4ea2c4fcaf04_26 x = .yes ∧ x.performed check_4ea2c4fcaf04_26.office check_4ea2c4fcaf04_26.matter = .no :=
  missing_iff _ _
example : tests check_4ea2c4fcaf04_26 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《梅州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75
原文节选
第五条（节选）　发展改革主管部门负责海绵城市建设中的固定资产投资项目的审批、核准、备案和招投标指导等工作。
直接负责事项
-/
def check_28e0f18d3994_5 : Rule := ⟨.direct, "发展改革主管部门", "海绵城市建设中的固定资产投资项目的审批、核准、备案和招投标指导等工作"⟩
theorem rule_28e0f18d3994_5 (x : Record) :
    assess check_28e0f18d3994_5 x = .missing ↔
      x.inScope check_28e0f18d3994_5.office check_28e0f18d3994_5.matter = .yes ∧
      allocation check_28e0f18d3994_5 x = .yes ∧ x.performed check_28e0f18d3994_5.office check_28e0f18d3994_5.matter = .no :=
  missing_iff _ _
example : tests check_28e0f18d3994_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第六条（节选）　市人民政府文化主管部门负责指导、协调和监督本市行政区域内红色资源的保护、管理和传承等工作。
直接负责事项
-/
def check_dc5c40e35aa3_6 : Rule := ⟨.direct, "市人民政府文化主管部门", "指导、协调和监督本市行政区域内红色资源的保护、管理和传承等工作"⟩
theorem rule_dc5c40e35aa3_6 (x : Record) :
    assess check_dc5c40e35aa3_6 x = .missing ↔
      x.inScope check_dc5c40e35aa3_6.office check_dc5c40e35aa3_6.matter = .yes ∧
      allocation check_dc5c40e35aa3_6 x = .yes ∧ x.performed check_dc5c40e35aa3_6.office check_dc5c40e35aa3_6.matter = .no :=
  missing_iff _ _
example : tests check_dc5c40e35aa3_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第四条（节选）　发展改革、财政、自然资源、住房城乡建设、人力资源社会保障、民政等行政部门在各自职责范围内做好青少年足球发展促进工作。
职责分工事项
-/
def check_3a98f472df22_4 : Rule := ⟨.allocated, "发展改革、财政、自然资源、住房城乡建设、人力资源社会保障、民政等行政部门", "做好青少年足球发展促进工作"⟩
theorem rule_3a98f472df22_4 (x : Record) :
    assess check_3a98f472df22_4 x = .missing ↔
      x.inScope check_3a98f472df22_4.office check_3a98f472df22_4.matter = .yes ∧
      allocation check_3a98f472df22_4 x = .yes ∧ x.performed check_3a98f472df22_4.office check_3a98f472df22_4.matter = .no :=
  missing_iff _ _
example : tests check_3a98f472df22_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
