import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第四条（节选）　发展改革、自然资源、住房和城乡建设、财政、农业农村、交通运输、生态环境、公安、应急管理等部门应当按照各自职责，做好赣南客家围屋保护的相关工作。
职责分工事项
-/
def check_c6344acd3aa4_4 : Rule := ⟨.allocated, "发展改革、自然资源、住房和城乡建设、财政、农业农村、交通运输、生态环境、公安、应急管理等部门", "做好赣南客家围屋保护的相关工作"⟩
theorem rule_c6344acd3aa4_4 (x : Record) :
    assess check_c6344acd3aa4_4 x = .missing ↔
      x.inScope check_c6344acd3aa4_4.office check_c6344acd3aa4_4.matter = .yes ∧
      allocation check_c6344acd3aa4_4 x = .yes ∧ x.performed check_c6344acd3aa4_4.office check_c6344acd3aa4_4.matter = .no :=
  missing_iff _ _
example : tests check_c6344acd3aa4_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第五条（节选）　水利、林业、乡村振兴、文广新旅、交通运输、生态环境、应急管理、财政、民政、气象等部门按照各自职责，共同做好农村住房建设管理相关工作。
职责分工事项
-/
def check_714b3f54f059_5 : Rule := ⟨.allocated, "水利、林业、乡村振兴、文广新旅、交通运输、生态环境、应急管理、财政、民政、气象等部门", "共同做好农村住房建设管理相关工作"⟩
theorem rule_714b3f54f059_5 (x : Record) :
    assess check_714b3f54f059_5 x = .missing ↔
      x.inScope check_714b3f54f059_5.office check_714b3f54f059_5.matter = .yes ∧
      allocation check_714b3f54f059_5 x = .yes ∧ x.performed check_714b3f54f059_5.office check_714b3f54f059_5.matter = .no :=
  missing_iff _ _
example : tests check_714b3f54f059_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《赣州市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192e16bd4024271
原文节选
第五条（节选）　发展改革部门负责实行政府定价和政府指导价的机动车停车服务收费标准制定等工作。
直接负责事项
-/
def check_c3134cfab60c_5 : Rule := ⟨.direct, "发展改革部门", "实行政府定价和政府指导价的机动车停车服务收费标准制定等工作"⟩
theorem rule_c3134cfab60c_5 (x : Record) :
    assess check_c3134cfab60c_5 x = .missing ↔
      x.inScope check_c3134cfab60c_5.office check_c3134cfab60c_5.matter = .yes ∧
      allocation check_c3134cfab60c_5 x = .yes ∧ x.performed check_c3134cfab60c_5.office check_c3134cfab60c_5.matter = .no :=
  missing_iff _ _
example : tests check_c3134cfab60c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《赣州市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192e16bd4024271
原文节选
第十二条（节选）　县（市、区）人民政府城市管理部门负责停车综合管理信息服务平台中本行政区域相关模块的运行、管理。
直接负责事项
-/
def check_c3134cfab60c_12 : Rule := ⟨.direct, "县（市、区）人民政府城市管理部门", "停车综合管理信息服务平台中本行政区域相关模块的运行、管理"⟩
theorem rule_c3134cfab60c_12 (x : Record) :
    assess check_c3134cfab60c_12 x = .missing ↔
      x.inScope check_c3134cfab60c_12.office check_c3134cfab60c_12.matter = .yes ∧
      allocation check_c3134cfab60c_12 x = .yes ∧ x.performed check_c3134cfab60c_12.office check_c3134cfab60c_12.matter = .no :=
  missing_iff _ _
example : tests check_c3134cfab60c_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文节选
第五条（节选）　城市管理部门负责城区内建筑垃圾和工程渣土运输处置、城市道路保洁、取（弃）土场内作业以及园林绿化、市政基础设施养护施工等扬尘污染防治的监督管理。
直接负责事项
-/
def check_7c48223a669e_5 : Rule := ⟨.direct, "城市管理部门", "城区内建筑垃圾和工程渣土运输处置、城市道路保洁、取（弃）土场内作业以及园林绿化、市政基础设施养护施工等扬尘污染防治的监督管理"⟩
theorem rule_7c48223a669e_5 (x : Record) :
    assess check_7c48223a669e_5 x = .missing ↔
      x.inScope check_7c48223a669e_5.office check_7c48223a669e_5.matter = .yes ∧
      allocation check_7c48223a669e_5 x = .yes ∧ x.performed check_7c48223a669e_5.office check_7c48223a669e_5.matter = .no :=
  missing_iff _ _
example : tests check_7c48223a669e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文节选
第五条（节选）　县级以上人民政府发展改革、工业和信息化、财政、审计、农业农村、林业、自然资源、生态环境、交通运输、住房和城乡建设、气象等有关部门按照各自职责，依法做好水土流失预防和治理的有关工作。
职责分工事项
-/
def check_184970c0b804_5 : Rule := ⟨.allocated, "县级以上人民政府发展改革、工业和信息化、财政、审计、农业农村、林业、自然资源、生态环境、交通运输、住房和城乡建设、气象等有关部门", "依法做好水土流失预防和治理的有关工作"⟩
theorem rule_184970c0b804_5 (x : Record) :
    assess check_184970c0b804_5 x = .missing ↔
      x.inScope check_184970c0b804_5.office check_184970c0b804_5.matter = .yes ∧
      allocation check_184970c0b804_5 x = .yes ∧ x.performed check_184970c0b804_5.office check_184970c0b804_5.matter = .no :=
  missing_iff _ _
example : tests check_184970c0b804_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文节选
第五条（节选）　市、县（市、区）人民政府消防救援机构负责对燃气经营、使用场所的消防安全情况进行监督检查。
直接负责事项
-/
def check_0193af348d4b_5 : Rule := ⟨.direct, "市、县（市、区）人民政府消防救援机构", "对燃气经营、使用场所的消防安全情况进行监督检查"⟩
theorem rule_0193af348d4b_5 (x : Record) :
    assess check_0193af348d4b_5 x = .missing ↔
      x.inScope check_0193af348d4b_5.office check_0193af348d4b_5.matter = .yes ∧
      allocation check_0193af348d4b_5 x = .yes ∧ x.performed check_0193af348d4b_5.office check_0193af348d4b_5.matter = .no :=
  missing_iff _ _
example : tests check_0193af348d4b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文节选
第五条（节选）　市、县（市、区）人民政府科学技术主管部门负责本行政区域内科技创新发展规划的拟定以及科技创新工作的统筹协调、服务保障和监督实施。
直接负责事项
-/
def check_ebc53005dcdc_5 : Rule := ⟨.direct, "市、县（市、区）人民政府科学技术主管部门", "本行政区域内科技创新发展规划的拟定以及科技创新工作的统筹协调、服务保障和监督实施"⟩
theorem rule_ebc53005dcdc_5 (x : Record) :
    assess check_ebc53005dcdc_5 x = .missing ↔
      x.inScope check_ebc53005dcdc_5.office check_ebc53005dcdc_5.matter = .yes ∧
      allocation check_ebc53005dcdc_5 x = .yes ∧ x.performed check_ebc53005dcdc_5.office check_ebc53005dcdc_5.matter = .no :=
  missing_iff _ _
example : tests check_ebc53005dcdc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文节选
第三十三条（节选）　市、县（市、区）人民政府科学技术主管部门负责科研诚信工作的统筹协调和指导。
直接负责事项
-/
def check_ebc53005dcdc_33 : Rule := ⟨.direct, "市、县（市、区）人民政府科学技术主管部门", "科研诚信工作的统筹协调和指导"⟩
theorem rule_ebc53005dcdc_33 (x : Record) :
    assess check_ebc53005dcdc_33 x = .missing ↔
      x.inScope check_ebc53005dcdc_33.office check_ebc53005dcdc_33.matter = .yes ∧
      allocation check_ebc53005dcdc_33 x = .yes ∧ x.performed check_ebc53005dcdc_33.office check_ebc53005dcdc_33.matter = .no :=
  missing_iff _ _
example : tests check_ebc53005dcdc_33 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文节选
第二十条（节选）　市、县级人民政府交通运输主管部门负责饮用水水源保护区内交通设施的管理。
直接负责事项
-/
def check_a65a7667c67c_20 : Rule := ⟨.direct, "市、县级人民政府交通运输主管部门", "饮用水水源保护区内交通设施的管理"⟩
theorem rule_a65a7667c67c_20 (x : Record) :
    assess check_a65a7667c67c_20 x = .missing ↔
      x.inScope check_a65a7667c67c_20.office check_a65a7667c67c_20.matter = .yes ∧
      allocation check_a65a7667c67c_20 x = .yes ∧ x.performed check_a65a7667c67c_20.office check_a65a7667c67c_20.matter = .no :=
  missing_iff _ _
example : tests check_a65a7667c67c_20 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
