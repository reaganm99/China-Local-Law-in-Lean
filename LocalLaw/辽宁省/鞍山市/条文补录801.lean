import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第十四条（节选）　常务委员会法制工作机构负责编制立法规划和年度立法计划。
直接负责事项
-/
def check_f9df89fcc933_14 : Rule := ⟨.direct, "常务委员会法制工作机构", "编制立法规划和年度立法计划"⟩
theorem rule_f9df89fcc933_14 (x : Record) :
    assess check_f9df89fcc933_14 x = .missing ↔
      x.inScope check_f9df89fcc933_14.office check_f9df89fcc933_14.matter = .yes ∧
      allocation check_f9df89fcc933_14 x = .yes ∧ x.performed check_f9df89fcc933_14.office check_f9df89fcc933_14.matter = .no :=
  missing_iff _ _
example : tests check_f9df89fcc933_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
原文节选
第五条（节选）　市、县（市）区人民政府绿化委员会负责组织协调本行政区域内古树名木的保护工作。
直接负责事项
-/
def check_9f8125b16bc6_5 : Rule := ⟨.direct, "市、县（市）区人民政府绿化委员会", "组织协调本行政区域内古树名木的保护工作"⟩
theorem rule_9f8125b16bc6_5 (x : Record) :
    assess check_9f8125b16bc6_5 x = .missing ↔
      x.inScope check_9f8125b16bc6_5.office check_9f8125b16bc6_5.matter = .yes ∧
      allocation check_9f8125b16bc6_5 x = .yes ∧ x.performed check_9f8125b16bc6_5.office check_9f8125b16bc6_5.matter = .no :=
  missing_iff _ _
example : tests check_9f8125b16bc6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鞍山市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71
原文节选
第三条（节选）　市交通运输主管部门负责本市行政区域内地方铁路监督管理工作。
直接负责事项
-/
def check_cb0a7a86f671_3 : Rule := ⟨.direct, "市交通运输主管部门", "本市行政区域内地方铁路监督管理工作"⟩
theorem rule_cb0a7a86f671_3 (x : Record) :
    assess check_cb0a7a86f671_3 x = .missing ↔
      x.inScope check_cb0a7a86f671_3.office check_cb0a7a86f671_3.matter = .yes ∧
      allocation check_cb0a7a86f671_3 x = .yes ∧ x.performed check_cb0a7a86f671_3.office check_cb0a7a86f671_3.matter = .no :=
  missing_iff _ _
example : tests check_cb0a7a86f671_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第四条（节选）　市城乡规划主管部门负责本市的城乡规划管理工作。
直接负责事项
-/
def check_57c46b0142f8_4 : Rule := ⟨.direct, "市城乡规划主管部门", "本市的城乡规划管理工作"⟩
theorem rule_57c46b0142f8_4 (x : Record) :
    assess check_57c46b0142f8_4 x = .missing ↔
      x.inScope check_57c46b0142f8_4.office check_57c46b0142f8_4.matter = .yes ∧
      allocation check_57c46b0142f8_4 x = .yes ∧ x.performed check_57c46b0142f8_4.office check_57c46b0142f8_4.matter = .no :=
  missing_iff _ _
example : tests check_57c46b0142f8_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文节选
第四条（节选）　市供热行政主管部门负责本行政区域内供热用热监督管理工作。
直接负责事项
-/
def check_320040013689_4 : Rule := ⟨.direct, "市供热行政主管部门", "本行政区域内供热用热监督管理工作"⟩
theorem rule_320040013689_4 (x : Record) :
    assess check_320040013689_4 x = .missing ↔
      x.inScope check_320040013689_4.office check_320040013689_4.matter = .yes ∧
      allocation check_320040013689_4 x = .yes ∧ x.performed check_320040013689_4.office check_320040013689_4.matter = .no :=
  missing_iff _ _
example : tests check_320040013689_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第四条（节选）　县、区城建管理部门负责本辖区的市容和环境卫生管理。
直接负责事项
-/
def check_04c0d6be4552_4 : Rule := ⟨.direct, "县、区城建管理部门", "本辖区的市容和环境卫生管理"⟩
theorem rule_04c0d6be4552_4 (x : Record) :
    assess check_04c0d6be4552_4 x = .missing ↔
      x.inScope check_04c0d6be4552_4.office check_04c0d6be4552_4.matter = .yes ∧
      allocation check_04c0d6be4552_4 x = .yes ∧ x.performed check_04c0d6be4552_4.office check_04c0d6be4552_4.matter = .no :=
  missing_iff _ _
example : tests check_04c0d6be4552_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第四条（节选）　建设、规划、房地产开发、土地、工商、物价、技术监督等管理部门应当按照各自职责共同做好房产管理工作。
职责分工事项
-/
def check_0b7d940cc60a_4 : Rule := ⟨.allocated, "建设、规划、房地产开发、土地、工商、物价、技术监督等管理部门", "共同做好房产管理工作"⟩
theorem rule_0b7d940cc60a_4 (x : Record) :
    assess check_0b7d940cc60a_4 x = .missing ↔
      x.inScope check_0b7d940cc60a_4.office check_0b7d940cc60a_4.matter = .yes ∧
      allocation check_0b7d940cc60a_4 x = .yes ∧ x.performed check_0b7d940cc60a_4.office check_0b7d940cc60a_4.matter = .no :=
  missing_iff _ _
example : tests check_0b7d940cc60a_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文节选
第四条（节选）　发展改革、工信、住房城乡建设、自然资源、公安交通管理、财政、交通运输、生态环境等部门按照各自职责，做好城市道路挖掘的相关管理工作。
职责分工事项
-/
def check_b94fc1686d07_4 : Rule := ⟨.allocated, "发展改革、工信、住房城乡建设、自然资源、公安交通管理、财政、交通运输、生态环境等部门", "做好城市道路挖掘的相关管理工作"⟩
theorem rule_b94fc1686d07_4 (x : Record) :
    assess check_b94fc1686d07_4 x = .missing ↔
      x.inScope check_b94fc1686d07_4.office check_b94fc1686d07_4.matter = .yes ∧
      allocation check_b94fc1686d07_4 x = .yes ∧ x.performed check_b94fc1686d07_4.office check_b94fc1686d07_4.matter = .no :=
  missing_iff _ _
example : tests check_b94fc1686d07_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第四条（节选）　市城镇绿化行政主管部门负责全市城镇规划区内的绿化工作。
直接负责事项
-/
def check_b6151985deb4_4 : Rule := ⟨.direct, "市城镇绿化行政主管部门", "全市城镇规划区内的绿化工作"⟩
theorem rule_b6151985deb4_4 (x : Record) :
    assess check_b6151985deb4_4 x = .missing ↔
      x.inScope check_b6151985deb4_4.office check_b6151985deb4_4.matter = .yes ∧
      allocation check_b6151985deb4_4 x = .yes ∧ x.performed check_b6151985deb4_4.office check_b6151985deb4_4.matter = .no :=
  missing_iff _ _
example : tests check_b6151985deb4_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第五条（节选）　市、县（市）区人民政府其他有关部门在各自职责范围内对大气污染防治实施监督管理。
职责分工事项
-/
def check_61235a447140_5 : Rule := ⟨.allocated, "市、县（市）区人民政府其他有关部门", "对大气污染防治实施监督管理"⟩
theorem rule_61235a447140_5 (x : Record) :
    assess check_61235a447140_5 x = .missing ↔
      x.inScope check_61235a447140_5.office check_61235a447140_5.matter = .yes ∧
      allocation check_61235a447140_5 x = .yes ∧ x.performed check_61235a447140_5.office check_61235a447140_5.matter = .no :=
  missing_iff _ _
example : tests check_61235a447140_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第五条（节选）　市、县（市）区人民政府负责本行政区域内的工业遗产保护工作。
直接负责事项
-/
def check_217b2e9e0490_5 : Rule := ⟨.direct, "市、县（市）区人民政府", "本行政区域内的工业遗产保护工作"⟩
theorem rule_217b2e9e0490_5 (x : Record) :
    assess check_217b2e9e0490_5 x = .missing ↔
      x.inScope check_217b2e9e0490_5.office check_217b2e9e0490_5.matter = .yes ∧
      allocation check_217b2e9e0490_5 x = .yes ∧ x.performed check_217b2e9e0490_5.office check_217b2e9e0490_5.matter = .no :=
  missing_iff _ _
example : tests check_217b2e9e0490_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文节选
第三条（节选）　市场监管、财政、税务、公安等有关部门按照各自职责，共同做好技术市场的管理和服务工作。
职责分工事项
-/
def check_2b88db53c693_3 : Rule := ⟨.allocated, "市场监管、财政、税务、公安等有关部门", "共同做好技术市场的管理和服务工作"⟩
theorem rule_2b88db53c693_3 (x : Record) :
    assess check_2b88db53c693_3 x = .missing ↔
      x.inScope check_2b88db53c693_3.office check_2b88db53c693_3.matter = .yes ∧
      allocation check_2b88db53c693_3 x = .yes ∧ x.performed check_2b88db53c693_3.office check_2b88db53c693_3.matter = .no :=
  missing_iff _ _
example : tests check_2b88db53c693_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文节选
第八条（节选）　市科学技术管理部门负责技术合同认定登记工作。
直接负责事项
-/
def check_2b88db53c693_8 : Rule := ⟨.direct, "市科学技术管理部门", "技术合同认定登记工作"⟩
theorem rule_2b88db53c693_8 (x : Record) :
    assess check_2b88db53c693_8 x = .missing ↔
      x.inScope check_2b88db53c693_8.office check_2b88db53c693_8.matter = .yes ∧
      allocation check_2b88db53c693_8 x = .yes ∧ x.performed check_2b88db53c693_8.office check_2b88db53c693_8.matter = .no :=
  missing_iff _ _
example : tests check_2b88db53c693_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鞍山市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8
原文节选
第五条（节选）　市热线主管部门负责协调指导、督查督办、监督评价本行政区域内热线的管理和诉求办理工作。
直接负责事项
-/
def check_91d11344c4e4_5 : Rule := ⟨.direct, "市热线主管部门", "协调指导、督查督办、监督评价本行政区域内热线的管理和诉求办理工作"⟩
theorem rule_91d11344c4e4_5 (x : Record) :
    assess check_91d11344c4e4_5 x = .missing ↔
      x.inScope check_91d11344c4e4_5.office check_91d11344c4e4_5.matter = .yes ∧
      allocation check_91d11344c4e4_5 x = .yes ∧ x.performed check_91d11344c4e4_5.office check_91d11344c4e4_5.matter = .no :=
  missing_iff _ _
example : tests check_91d11344c4e4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文节选
第五条（节选）　市、县（市）气象主管机构负责本行政区域内气象灾害的监测、预报、预警、评估和气候可行性论证、人工影响天气等气象灾害防御的管理、服务及监督工作。
直接负责事项
-/
def check_7edc535ebdf6_5 : Rule := ⟨.direct, "市、县（市）气象主管机构", "本行政区域内气象灾害的监测、预报、预警、评估和气候可行性论证、人工影响天气等气象灾害防御的管理、服务及监督工作"⟩
theorem rule_7edc535ebdf6_5 (x : Record) :
    assess check_7edc535ebdf6_5 x = .missing ↔
      x.inScope check_7edc535ebdf6_5.office check_7edc535ebdf6_5.matter = .yes ∧
      allocation check_7edc535ebdf6_5 x = .yes ∧ x.performed check_7edc535ebdf6_5.office check_7edc535ebdf6_5.matter = .no :=
  missing_iff _ _
example : tests check_7edc535ebdf6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鞍山市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8d1762012fd
原文节选
第七条（节选）　发展改革、财政、自然资源、生态环境、农业农村、住房和城乡建设、交通运输等有关部门应当按照各自职责，共同做好水土保持相关工作。
职责分工事项
-/
def check_bb56fd22be1f_7 : Rule := ⟨.allocated, "发展改革、财政、自然资源、生态环境、农业农村、住房和城乡建设、交通运输等有关部门", "共同做好水土保持相关工作"⟩
theorem rule_bb56fd22be1f_7 (x : Record) :
    assess check_bb56fd22be1f_7 x = .missing ↔
      x.inScope check_bb56fd22be1f_7.office check_bb56fd22be1f_7.matter = .yes ∧
      allocation check_bb56fd22be1f_7 x = .yes ∧ x.performed check_bb56fd22be1f_7.office check_bb56fd22be1f_7.matter = .no :=
  missing_iff _ _
example : tests check_bb56fd22be1f_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第七条（节选）　县（市）区环境卫生主管部门负责本行政区域内生活垃圾分类投放、收集、运输、处理的协调管理、监督检查等工作。
直接负责事项
-/
def check_6b4fdfd03549_7 : Rule := ⟨.direct, "县（市）区环境卫生主管部门", "本行政区域内生活垃圾分类投放、收集、运输、处理的协调管理、监督检查等工作"⟩
theorem rule_6b4fdfd03549_7 (x : Record) :
    assess check_6b4fdfd03549_7 x = .missing ↔
      x.inScope check_6b4fdfd03549_7.office check_6b4fdfd03549_7.matter = .yes ∧
      allocation check_6b4fdfd03549_7 x = .yes ∧ x.performed check_6b4fdfd03549_7.office check_6b4fdfd03549_7.matter = .no :=
  missing_iff _ _
example : tests check_6b4fdfd03549_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鞍山市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62
原文节选
第五条（节选）　市、县（市）区人民政府矿产资源行政主管部门负责本行政区域内矿产资源规划、勘查、开采和矿山地质环境保护与土地复垦的监督管理工作。
直接负责事项
-/
def check_4e0bb8463de4_5 : Rule := ⟨.direct, "市、县（市）区人民政府矿产资源行政主管部门", "本行政区域内矿产资源规划、勘查、开采和矿山地质环境保护与土地复垦的监督管理工作"⟩
theorem rule_4e0bb8463de4_5 (x : Record) :
    assess check_4e0bb8463de4_5 x = .missing ↔
      x.inScope check_4e0bb8463de4_5.office check_4e0bb8463de4_5.matter = .yes ∧
      allocation check_4e0bb8463de4_5 x = .yes ∧ x.performed check_4e0bb8463de4_5.office check_4e0bb8463de4_5.matter = .no :=
  missing_iff _ _
example : tests check_4e0bb8463de4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鞍山市矿山扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a765ff230c45
原文节选
第三条（节选）　市、县（市）区人民政府负责本辖区的矿山扬尘污染防治工作。
直接负责事项
-/
def check_4ef32c379922_3 : Rule := ⟨.direct, "市、县（市）区人民政府", "本辖区的矿山扬尘污染防治工作"⟩
theorem rule_4ef32c379922_3 (x : Record) :
    assess check_4ef32c379922_3 x = .missing ↔
      x.inScope check_4ef32c379922_3.office check_4ef32c379922_3.matter = .yes ∧
      allocation check_4ef32c379922_3 x = .yes ∧ x.performed check_4ef32c379922_3.office check_4ef32c379922_3.matter = .no :=
  missing_iff _ _
example : tests check_4ef32c379922_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第四条（节选）　市科学技术行政部门负责全市科学技术进步工作的综合管理和统筹协调。
直接负责事项
-/
def check_fa3276c16b72_4 : Rule := ⟨.direct, "市科学技术行政部门", "全市科学技术进步工作的综合管理和统筹协调"⟩
theorem rule_fa3276c16b72_4 (x : Record) :
    assess check_fa3276c16b72_4 x = .missing ↔
      x.inScope check_fa3276c16b72_4.office check_fa3276c16b72_4.matter = .yes ∧
      allocation check_fa3276c16b72_4 x = .yes ∧ x.performed check_fa3276c16b72_4.office check_fa3276c16b72_4.matter = .no :=
  missing_iff _ _
example : tests check_fa3276c16b72_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文节选
第五条（节选）　千山区水行政主管部门负责本行政区域内直接取用地表水、地下水的节约用水监督管理工作。
直接负责事项
-/
def check_28f13bc2917b_5 : Rule := ⟨.direct, "千山区水行政主管部门", "本行政区域内直接取用地表水、地下水的节约用水监督管理工作"⟩
theorem rule_28f13bc2917b_5 (x : Record) :
    assess check_28f13bc2917b_5 x = .missing ↔
      x.inScope check_28f13bc2917b_5.office check_28f13bc2917b_5.matter = .yes ∧
      allocation check_28f13bc2917b_5 x = .yes ∧ x.performed check_28f13bc2917b_5.office check_28f13bc2917b_5.matter = .no :=
  missing_iff _ _
example : tests check_28f13bc2917b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鞍山市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de
原文节选
第四条（节选）　县（市）人民政府节能主管部门负责本辖区内节能监督管理工作。
直接负责事项
-/
def check_8849bf7d82dd_4 : Rule := ⟨.direct, "县（市）人民政府节能主管部门", "本辖区内节能监督管理工作"⟩
theorem rule_8849bf7d82dd_4 (x : Record) :
    assess check_8849bf7d82dd_4 x = .missing ↔
      x.inScope check_8849bf7d82dd_4.office check_8849bf7d82dd_4.matter = .yes ∧
      allocation check_8849bf7d82dd_4 x = .yes ∧ x.performed check_8849bf7d82dd_4.office check_8849bf7d82dd_4.matter = .no :=
  missing_iff _ _
example : tests check_8849bf7d82dd_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鞍山市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de
原文节选
第五条（节选）　市其他有关部门根据各自职责，协同做好节能工作。
职责分工事项
-/
def check_8849bf7d82dd_5 : Rule := ⟨.allocated, "市其他有关部门", "协同做好节能工作"⟩
theorem rule_8849bf7d82dd_5 (x : Record) :
    assess check_8849bf7d82dd_5 x = .missing ↔
      x.inScope check_8849bf7d82dd_5.office check_8849bf7d82dd_5.matter = .yes ∧
      allocation check_8849bf7d82dd_5 x = .yes ∧ x.performed check_8849bf7d82dd_5.office check_8849bf7d82dd_5.matter = .no :=
  missing_iff _ _
example : tests check_8849bf7d82dd_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《鞍山市预防和制止家庭暴力办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280965474b47
原文节选
第二条（节选）　县级以上人民政府妇女儿童工作委员会负责组织、协调、督促有关部门和单位开展预防和制止家庭暴力工作。
直接负责事项
-/
def check_0fa431ffb03e_2 : Rule := ⟨.direct, "县级以上人民政府妇女儿童工作委员会", "组织、协调、督促有关部门和单位开展预防和制止家庭暴力工作"⟩
theorem rule_0fa431ffb03e_2 (x : Record) :
    assess check_0fa431ffb03e_2 x = .missing ↔
      x.inScope check_0fa431ffb03e_2.office check_0fa431ffb03e_2.matter = .yes ∧
      allocation check_0fa431ffb03e_2 x = .yes ∧ x.performed check_0fa431ffb03e_2.office check_0fa431ffb03e_2.matter = .no :=
  missing_iff _ _
example : tests check_0fa431ffb03e_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
