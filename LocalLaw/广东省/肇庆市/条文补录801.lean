import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《肇庆市供电设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c
原文节选
第四条（节选）　市、县（市、区）公安机关负责依法查处违反国家规定收购废旧电力设施器材、破坏电力设施、扰乱供用电秩序、盗窃电能等案件。
直接负责事项
-/
def check_0ce5bdf6fc37_4 : Rule := ⟨.direct, "市、县（市、区）公安机关", "依法查处违反国家规定收购废旧电力设施器材、破坏电力设施、扰乱供用电秩序、盗窃电能等案件"⟩
theorem rule_0ce5bdf6fc37_4 (x : Record) :
    assess check_0ce5bdf6fc37_4 x = .missing ↔
      x.inScope check_0ce5bdf6fc37_4.office check_0ce5bdf6fc37_4.matter = .yes ∧
      allocation check_0ce5bdf6fc37_4 x = .yes ∧ x.performed check_0ce5bdf6fc37_4.office check_0ce5bdf6fc37_4.matter = .no :=
  missing_iff _ _
example : tests check_0ce5bdf6fc37_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《肇庆市农业水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a206826a914bfb
原文节选
第四条（节选）　市、县（市、区）人民政府发展和改革、财政、自然资源、水利、林业、住房和城乡建设、市场监督管理等部门在各自职责范围内对农业水污染防治实施监督管理。
职责分工事项
-/
def check_9a6424013e15_4 : Rule := ⟨.allocated, "市、县（市、区）人民政府发展和改革、财政、自然资源、水利、林业、住房和城乡建设、市场监督管理等部门", "对农业水污染防治实施监督管理"⟩
theorem rule_9a6424013e15_4 (x : Record) :
    assess check_9a6424013e15_4 x = .missing ↔
      x.inScope check_9a6424013e15_4.office check_9a6424013e15_4.matter = .yes ∧
      allocation check_9a6424013e15_4 x = .yes ∧ x.performed check_9a6424013e15_4.office check_9a6424013e15_4.matter = .no :=
  missing_iff _ _
example : tests check_9a6424013e15_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第五条（节选）　市、县（市、区）人民政府农业农村主管部门负责本行政区域内农村人居环境治理的统筹协调、指导、监督检查等工作。
直接负责事项
-/
def check_2049b3595901_5 : Rule := ⟨.direct, "市、县（市、区）人民政府农业农村主管部门", "本行政区域内农村人居环境治理的统筹协调、指导、监督检查等工作"⟩
theorem rule_2049b3595901_5 (x : Record) :
    assess check_2049b3595901_5 x = .missing ↔
      x.inScope check_2049b3595901_5.office check_2049b3595901_5.matter = .yes ∧
      allocation check_2049b3595901_5 x = .yes ∧ x.performed check_2049b3595901_5.office check_2049b3595901_5.matter = .no :=
  missing_iff _ _
example : tests check_2049b3595901_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第二十五条（节选）　县（市、区）人民政府负责统筹安排农村生活垃圾的收运处置工作。
直接负责事项
-/
def check_2049b3595901_25 : Rule := ⟨.direct, "县（市、区）人民政府", "统筹安排农村生活垃圾的收运处置工作"⟩
theorem rule_2049b3595901_25 (x : Record) :
    assess check_2049b3595901_25 x = .missing ↔
      x.inScope check_2049b3595901_25.office check_2049b3595901_25.matter = .yes ∧
      allocation check_2049b3595901_25 x = .yes ∧ x.performed check_2049b3595901_25.office check_2049b3595901_25.matter = .no :=
  missing_iff _ _
example : tests check_2049b3595901_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第十八条（节选）　市人民代表大会有关的专门委员会、常务委员会有关工作机构在各自职责范围内组织实施。
职责分工事项
-/
def check_b2c79f8cedf7_18 : Rule := ⟨.allocated, "市人民代表大会有关的专门委员会、常务委员会有关工作机构", "组织实施"⟩
theorem rule_b2c79f8cedf7_18 (x : Record) :
    assess check_b2c79f8cedf7_18 x = .missing ↔
      x.inScope check_b2c79f8cedf7_18.office check_b2c79f8cedf7_18.matter = .yes ∧
      allocation check_b2c79f8cedf7_18 x = .yes ∧ x.performed check_b2c79f8cedf7_18.office check_b2c79f8cedf7_18.matter = .no :=
  missing_iff _ _
example : tests check_b2c79f8cedf7_18 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第四条（节选）　街道办事处、乡镇人民政府负责本辖区内的市容和环境卫生管理工作。
直接负责事项
-/
def check_6d9a4a2ff15a_4 : Rule := ⟨.direct, "街道办事处、乡镇人民政府", "本辖区内的市容和环境卫生管理工作"⟩
theorem rule_6d9a4a2ff15a_4 (x : Record) :
    assess check_6d9a4a2ff15a_4 x = .missing ↔
      x.inScope check_6d9a4a2ff15a_4.office check_6d9a4a2ff15a_4.matter = .yes ∧
      allocation check_6d9a4a2ff15a_4 x = .yes ∧ x.performed check_6d9a4a2ff15a_4.office check_6d9a4a2ff15a_4.matter = .no :=
  missing_iff _ _
example : tests check_6d9a4a2ff15a_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第五条（节选）　街道办事处、乡镇人民政府负责本辖区内生活垃圾分类的指导和日常管理工作。
直接负责事项
-/
def check_6b16d6615c3e_5 : Rule := ⟨.direct, "街道办事处、乡镇人民政府", "本辖区内生活垃圾分类的指导和日常管理工作"⟩
theorem rule_6b16d6615c3e_5 (x : Record) :
    assess check_6b16d6615c3e_5 x = .missing ↔
      x.inScope check_6b16d6615c3e_5.office check_6b16d6615c3e_5.matter = .yes ∧
      allocation check_6b16d6615c3e_5 x = .yes ∧ x.performed check_6b16d6615c3e_5.office check_6b16d6615c3e_5.matter = .no :=
  missing_iff _ _
example : tests check_6b16d6615c3e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第六条（节选）　各县（市、区）人民政府环境卫生主管部门负责本辖区内的城市生活垃圾分类管理工作。
直接负责事项
-/
def check_6b16d6615c3e_6 : Rule := ⟨.direct, "各县（市、区）人民政府环境卫生主管部门", "本辖区内的城市生活垃圾分类管理工作"⟩
theorem rule_6b16d6615c3e_6 (x : Record) :
    assess check_6b16d6615c3e_6 x = .missing ↔
      x.inScope check_6b16d6615c3e_6.office check_6b16d6615c3e_6.matter = .yes ∧
      allocation check_6b16d6615c3e_6 x = .yes ∧ x.performed check_6b16d6615c3e_6.office check_6b16d6615c3e_6.matter = .no :=
  missing_iff _ _
example : tests check_6b16d6615c3e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文节选
第五条（节选）　交通运输行政主管部门负责公路、港口、码头、车站等交通建设工程及公路管养施工、物料运输等扬尘污染防治的监督管理工作。
直接负责事项
-/
def check_7915c59f7f4d_5 : Rule := ⟨.direct, "交通运输行政主管部门", "公路、港口、码头、车站等交通建设工程及公路管养施工、物料运输等扬尘污染防治的监督管理工作"⟩
theorem rule_7915c59f7f4d_5 (x : Record) :
    assess check_7915c59f7f4d_5 x = .missing ↔
      x.inScope check_7915c59f7f4d_5.office check_7915c59f7f4d_5.matter = .yes ∧
      allocation check_7915c59f7f4d_5 x = .yes ∧ x.performed check_7915c59f7f4d_5.office check_7915c59f7f4d_5.matter = .no :=
  missing_iff _ _
example : tests check_7915c59f7f4d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《肇庆市星湖风景名胜区七星岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6
原文节选
第二十六条（节选）　星湖风景名胜区管理机构负责划定七星岩景区车辆通行路线、停靠站点以及船艇行驶的水域、路线和停靠码头。
直接负责事项
-/
def check_ee056cda4e03_26 : Rule := ⟨.direct, "星湖风景名胜区管理机构", "划定七星岩景区车辆通行路线、停靠站点以及船艇行驶的水域、路线和停靠码头"⟩
theorem rule_ee056cda4e03_26 (x : Record) :
    assess check_ee056cda4e03_26 x = .missing ↔
      x.inScope check_ee056cda4e03_26.office check_ee056cda4e03_26.matter = .yes ∧
      allocation check_ee056cda4e03_26 x = .yes ∧ x.performed check_ee056cda4e03_26.office check_ee056cda4e03_26.matter = .no :=
  missing_iff _ _
example : tests check_ee056cda4e03_26 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第四条（节选）　教育、民政、财政、自然资源、生态环境、住房城乡建设、水利、文广旅体、卫生健康、气象、海事等部门在各自职责范围内做好燃气管理相关工作。
职责分工事项
-/
def check_bffdb70d1a41_4 : Rule := ⟨.allocated, "教育、民政、财政、自然资源、生态环境、住房城乡建设、水利、文广旅体、卫生健康、气象、海事等部门", "做好燃气管理相关工作"⟩
theorem rule_bffdb70d1a41_4 (x : Record) :
    assess check_bffdb70d1a41_4 x = .missing ↔
      x.inScope check_bffdb70d1a41_4.office check_bffdb70d1a41_4.matter = .yes ∧
      allocation check_bffdb70d1a41_4 x = .yes ∧ x.performed check_bffdb70d1a41_4.office check_bffdb70d1a41_4.matter = .no :=
  missing_iff _ _
example : tests check_bffdb70d1a41_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《肇庆市端砚石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067536a04928
原文节选
第五条（节选）　公安、生态环境、水利、农业农村、林业、文化和旅游、市场监督管理、应急管理等有关主管部门按照各自职责，共同做好端砚石资源保护工作。
职责分工事项
-/
def check_a743344a668c_5 : Rule := ⟨.allocated, "公安、生态环境、水利、农业农村、林业、文化和旅游、市场监督管理、应急管理等有关主管部门", "共同做好端砚石资源保护工作"⟩
theorem rule_a743344a668c_5 (x : Record) :
    assess check_a743344a668c_5 x = .missing ↔
      x.inScope check_a743344a668c_5.office check_a743344a668c_5.matter = .yes ∧
      allocation check_a743344a668c_5 x = .yes ∧ x.performed check_a743344a668c_5.office check_a743344a668c_5.matter = .no :=
  missing_iff _ _
example : tests check_a743344a668c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
