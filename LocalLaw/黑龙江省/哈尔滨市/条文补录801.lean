import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《哈尔滨市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2c7a26c319c
原文节选
第四条（节选）　市、区县（市）教育主管部门负责对所属中小学校用地的使用进行监督和管理。
直接负责事项
-/
def check_88fd3e1c00e3_4 : Rule := ⟨.direct, "市、区县（市）教育主管部门", "对所属中小学校用地的使用进行监督和管理"⟩
theorem rule_88fd3e1c00e3_4 (x : Record) :
    assess check_88fd3e1c00e3_4 x = .missing ↔
      x.inScope check_88fd3e1c00e3_4.office check_88fd3e1c00e3_4.matter = .yes ∧
      allocation check_88fd3e1c00e3_4 x = .yes ∧ x.performed check_88fd3e1c00e3_4.office check_88fd3e1c00e3_4.matter = .no :=
  missing_iff _ _
example : tests check_88fd3e1c00e3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文节选
第五条（节选）　开展人工影响天气作业的区（以下称区）、县（市）人工影响天气主管机构负责本辖区内人工影响天气的管理。
直接负责事项
-/
def check_b2d3751c88c0_5 : Rule := ⟨.direct, "开展人工影响天气作业的区（以下称区）、县（市）人工影响天气主管机构", "本辖区内人工影响天气的管理"⟩
theorem rule_b2d3751c88c0_5 (x : Record) :
    assess check_b2d3751c88c0_5 x = .missing ↔
      x.inScope check_b2d3751c88c0_5.office check_b2d3751c88c0_5.matter = .yes ∧
      allocation check_b2d3751c88c0_5 x = .yes ∧ x.performed check_b2d3751c88c0_5.office check_b2d3751c88c0_5.matter = .no :=
  missing_iff _ _
example : tests check_b2d3751c88c0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第五十七条（节选）　常务委员会法制工作机构负责地方性法规报批和公布的具体工作。
直接负责事项
-/
def check_bfd4409ecff7_57 : Rule := ⟨.direct, "常务委员会法制工作机构", "地方性法规报批和公布的具体工作"⟩
theorem rule_bfd4409ecff7_57 (x : Record) :
    assess check_bfd4409ecff7_57 x = .missing ↔
      x.inScope check_bfd4409ecff7_57.office check_bfd4409ecff7_57.matter = .yes ∧
      allocation check_bfd4409ecff7_57 x = .yes ∧ x.performed check_bfd4409ecff7_57.office check_bfd4409ecff7_57.matter = .no :=
  missing_iff _ _
example : tests check_bfd4409ecff7_57 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市侵华日军第七三一部队旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3af83437cb
原文节选
第五条（节选）　市文物行政主管部门负责旧址保护的监督管理工作。
直接负责事项
-/
def check_5b477d01b66e_5 : Rule := ⟨.direct, "市文物行政主管部门", "旧址保护的监督管理工作"⟩
theorem rule_5b477d01b66e_5 (x : Record) :
    assess check_5b477d01b66e_5 x = .missing ↔
      x.inScope check_5b477d01b66e_5.office check_5b477d01b66e_5.matter = .yes ∧
      allocation check_5b477d01b66e_5 x = .yes ∧ x.performed check_5b477d01b66e_5.office check_5b477d01b66e_5.matter = .no :=
  missing_iff _ _
example : tests check_5b477d01b66e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市全民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597
原文节选
第三条（节选）　市、区、县（市）人民政府其他有关部门在各自的职责范围内协同做好全民体育健身工作。
职责分工事项
-/
def check_9caed8fef630_3 : Rule := ⟨.allocated, "市、区、县（市）人民政府其他有关部门", "协同做好全民体育健身工作"⟩
theorem rule_9caed8fef630_3 (x : Record) :
    assess check_9caed8fef630_3 x = .missing ↔
      x.inScope check_9caed8fef630_3.office check_9caed8fef630_3.matter = .yes ∧
      allocation check_9caed8fef630_3 x = .yes ∧ x.performed check_9caed8fef630_3.office check_9caed8fef630_3.matter = .no :=
  missing_iff _ _
example : tests check_9caed8fef630_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第五条（节选）　其他行政管理部门应当按照各自的职责，共同做好养犬管理工作。
职责分工事项
-/
def check_fe3a14d16910_5 : Rule := ⟨.allocated, "其他行政管理部门", "共同做好养犬管理工作"⟩
theorem rule_fe3a14d16910_5 (x : Record) :
    assess check_fe3a14d16910_5 x = .missing ↔
      x.inScope check_fe3a14d16910_5.office check_fe3a14d16910_5.matter = .yes ∧
      allocation check_fe3a14d16910_5 x = .yes ∧ x.performed check_fe3a14d16910_5.office check_fe3a14d16910_5.matter = .no :=
  missing_iff _ _
example : tests check_fe3a14d16910_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
原文节选
第四条（节选）　财政、税务、卫生健康、应急管理等有关行政部门应当按照各自职责，配合做好劳动保障监察工作。
职责分工事项
-/
def check_0827004afcca_4 : Rule := ⟨.allocated, "财政、税务、卫生健康、应急管理等有关行政部门", "配合做好劳动保障监察工作"⟩
theorem rule_0827004afcca_4 (x : Record) :
    assess check_0827004afcca_4 x = .missing ↔
      x.inScope check_0827004afcca_4.office check_0827004afcca_4.matter = .yes ∧
      allocation check_0827004afcca_4 x = .yes ∧ x.performed check_0827004afcca_4.office check_0827004afcca_4.matter = .no :=
  missing_iff _ _
example : tests check_0827004afcca_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第四条（节选）　区县（市）人民政府负责本辖区内历史文化名城的保护和监督管理工作。
直接负责事项
-/
def check_826390397154_4 : Rule := ⟨.direct, "区县（市）人民政府", "本辖区内历史文化名城的保护和监督管理工作"⟩
theorem rule_826390397154_4 (x : Record) :
    assess check_826390397154_4 x = .missing ↔
      x.inScope check_826390397154_4.office check_826390397154_4.matter = .yes ∧
      allocation check_826390397154_4 x = .yes ∧ x.performed check_826390397154_4.office check_826390397154_4.matter = .no :=
  missing_iff _ _
example : tests check_826390397154_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第四条（节选）　区、县（市）人民政府负责本辖区内的城乡容貌和环境卫生工作；
直接负责事项
-/
def check_3dc8d3147aba_4 : Rule := ⟨.direct, "区、县（市）人民政府", "本辖区内的城乡容貌和环境卫生工作"⟩
theorem rule_3dc8d3147aba_4 (x : Record) :
    assess check_3dc8d3147aba_4 x = .missing ↔
      x.inScope check_3dc8d3147aba_4.office check_3dc8d3147aba_4.matter = .yes ∧
      allocation check_3dc8d3147aba_4 x = .yes ∧ x.performed check_3dc8d3147aba_4.office check_3dc8d3147aba_4.matter = .no :=
  missing_iff _ _
example : tests check_3dc8d3147aba_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第三条（节选）　市城乡规划主管部门负责本市的城乡规划管理工作。
直接负责事项
-/
def check_74a9f6ad62ef_3 : Rule := ⟨.direct, "市城乡规划主管部门", "本市的城乡规划管理工作"⟩
theorem rule_74a9f6ad62ef_3 (x : Record) :
    assess check_74a9f6ad62ef_3 x = .missing ↔
      x.inScope check_74a9f6ad62ef_3.office check_74a9f6ad62ef_3.matter = .yes ∧
      allocation check_74a9f6ad62ef_3 x = .yes ∧ x.performed check_74a9f6ad62ef_3.office check_74a9f6ad62ef_3.matter = .no :=
  missing_iff _ _
example : tests check_74a9f6ad62ef_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第四条（节选）　其他有关部门应当按照各自职责承担城市供水用水的相关管理工作。
职责分工事项
-/
def check_5631913bfe46_4 : Rule := ⟨.allocated, "其他有关部门", "承担城市供水用水的相关管理工作"⟩
theorem rule_5631913bfe46_4 (x : Record) :
    assess check_5631913bfe46_4 x = .missing ↔
      x.inScope check_5631913bfe46_4.office check_5631913bfe46_4.matter = .yes ∧
      allocation check_5631913bfe46_4 x = .yes ∧ x.performed check_5631913bfe46_4.office check_5631913bfe46_4.matter = .no :=
  missing_iff _ _
example : tests check_5631913bfe46_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第四条（节选）　其他有关部门应当按照各自职责做好城市排水与污水处理的相关管理工作。
职责分工事项
-/
def check_36aa82c3d685_4 : Rule := ⟨.allocated, "其他有关部门", "做好城市排水与污水处理的相关管理工作"⟩
theorem rule_36aa82c3d685_4 (x : Record) :
    assess check_36aa82c3d685_4 x = .missing ↔
      x.inScope check_36aa82c3d685_4.office check_36aa82c3d685_4.matter = .yes ∧
      allocation check_36aa82c3d685_4 x = .yes ∧ x.performed check_36aa82c3d685_4.office check_36aa82c3d685_4.matter = .no :=
  missing_iff _ _
example : tests check_36aa82c3d685_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第五条（节选）　水务、林业和草原主管部门按照各自职责，做好滩涂、湿地的保护管理工作。
职责分工事项
-/
def check_89070957948b_5 : Rule := ⟨.allocated, "水务、林业和草原主管部门", "做好滩涂、湿地的保护管理工作"⟩
theorem rule_89070957948b_5 (x : Record) :
    assess check_89070957948b_5 x = .missing ↔
      x.inScope check_89070957948b_5.office check_89070957948b_5.matter = .yes ∧
      allocation check_89070957948b_5 x = .yes ∧ x.performed check_89070957948b_5.office check_89070957948b_5.matter = .no :=
  missing_iff _ _
example : tests check_89070957948b_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城市道路机动车停车泊位管理规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858515202d123b
原文节选
第三条（节选）　市公安机关交通管理部门负责道路停车泊位的施划和停车秩序管理工作。
直接负责事项
-/
def check_cad4bcf4d01a_3 : Rule := ⟨.direct, "市公安机关交通管理部门", "道路停车泊位的施划和停车秩序管理工作"⟩
theorem rule_cad4bcf4d01a_3 (x : Record) :
    assess check_cad4bcf4d01a_3 x = .missing ↔
      x.inScope check_cad4bcf4d01a_3.office check_cad4bcf4d01a_3.matter = .yes ∧
      allocation check_cad4bcf4d01a_3 x = .yes ∧ x.performed check_cad4bcf4d01a_3.office check_cad4bcf4d01a_3.matter = .no :=
  missing_iff _ _
example : tests check_cad4bcf4d01a_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城市道路限制交通若干规定》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f6eeae251efa
原文节选
第五条（节选）　市公安机关负责本规定的组织实施。
直接负责事项
-/
def check_1f4e67c5cacd_5 : Rule := ⟨.direct, "市公安机关", "本规定的组织实施"⟩
theorem rule_1f4e67c5cacd_5 (x : Record) :
    assess check_1f4e67c5cacd_5 x = .missing ↔
      x.inScope check_1f4e67c5cacd_5.office check_1f4e67c5cacd_5.matter = .yes ∧
      allocation check_1f4e67c5cacd_5 x = .yes ∧ x.performed check_1f4e67c5cacd_5.office check_1f4e67c5cacd_5.matter = .no :=
  missing_iff _ _
example : tests check_1f4e67c5cacd_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第五条（节选）　卫生健康、体育、文化广电和旅游、财政、公安、市场监督管理、人力资源和社会保障、民政等部门按照各自职责，做好学生身心健康促进工作。
职责分工事项
-/
def check_a8eb9c3d8121_5 : Rule := ⟨.allocated, "卫生健康、体育、文化广电和旅游、财政、公安、市场监督管理、人力资源和社会保障、民政等部门", "做好学生身心健康促进工作"⟩
theorem rule_a8eb9c3d8121_5 (x : Record) :
    assess check_a8eb9c3d8121_5 x = .missing ↔
      x.inScope check_a8eb9c3d8121_5.office check_a8eb9c3d8121_5.matter = .yes ∧
      allocation check_a8eb9c3d8121_5 x = .yes ∧ x.performed check_a8eb9c3d8121_5.office check_a8eb9c3d8121_5.matter = .no :=
  missing_iff _ _
example : tests check_a8eb9c3d8121_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文节选
第五条（节选）　其他有关部门应当按照各自职责，配合交通运输部门做好客运出租汽车管理的相关工作。
职责分工事项
-/
def check_cde91cab2cd8_5 : Rule := ⟨.allocated, "其他有关部门", "配合交通运输部门做好客运出租汽车管理的相关工作"⟩
theorem rule_cde91cab2cd8_5 (x : Record) :
    assess check_cde91cab2cd8_5 x = .missing ↔
      x.inScope check_cde91cab2cd8_5.office check_cde91cab2cd8_5.matter = .yes ∧
      allocation check_cde91cab2cd8_5 x = .yes ∧ x.performed check_cde91cab2cd8_5.office check_cde91cab2cd8_5.matter = .no :=
  missing_iff _ _
example : tests check_cde91cab2cd8_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市寒冷季节室外劳动保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017c210072971559
原文节选
第三条（节选）　人力资源和社会保障、卫生健康、应急管理等有关部门根据各自职责，对寒冷季节室外劳动保护工作进行监督、指导和检查。
职责分工事项
-/
def check_9922a33d71d1_3 : Rule := ⟨.allocated, "人力资源和社会保障、卫生健康、应急管理等有关部门", "对寒冷季节室外劳动保护工作进行监督、指导和检查"⟩
theorem rule_9922a33d71d1_3 (x : Record) :
    assess check_9922a33d71d1_3 x = .missing ↔
      x.inScope check_9922a33d71d1_3.office check_9922a33d71d1_3.matter = .yes ∧
      allocation check_9922a33d71d1_3 x = .yes ∧ x.performed check_9922a33d71d1_3.office check_9922a33d71d1_3.matter = .no :=
  missing_iff _ _
example : tests check_9922a33d71d1_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市应用散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176266df2bc54a1
原文节选
第四条（节选）　市建设主管部门负责本市行政区域内应用散装水泥、预拌混凝土的管理工作。
直接负责事项
-/
def check_09fb2516b39b_4 : Rule := ⟨.direct, "市建设主管部门", "本市行政区域内应用散装水泥、预拌混凝土的管理工作"⟩
theorem rule_09fb2516b39b_4 (x : Record) :
    assess check_09fb2516b39b_4 x = .missing ↔
      x.inScope check_09fb2516b39b_4.office check_09fb2516b39b_4.matter = .yes ∧
      allocation check_09fb2516b39b_4 x = .yes ∧ x.performed check_09fb2516b39b_4.office check_09fb2516b39b_4.matter = .no :=
  missing_iff _ _
example : tests check_09fb2516b39b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文节选
第五条（节选）　县（市）建设行政主管部门负责本行政区域内的建筑市场监督管理。
直接负责事项
-/
def check_8b7cb6ae18ec_5 : Rule := ⟨.direct, "县（市）建设行政主管部门", "本行政区域内的建筑市场监督管理"⟩
theorem rule_8b7cb6ae18ec_5 (x : Record) :
    assess check_8b7cb6ae18ec_5 x = .missing ↔
      x.inScope check_8b7cb6ae18ec_5.office check_8b7cb6ae18ec_5.matter = .yes ∧
      allocation check_8b7cb6ae18ec_5 x = .yes ∧ x.performed check_8b7cb6ae18ec_5.office check_8b7cb6ae18ec_5.matter = .no :=
  missing_iff _ _
example : tests check_8b7cb6ae18ec_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第五条（节选）　区县（市）住房和城乡建设主管部门负责本辖区内房地产经纪管理工作。
直接负责事项
-/
def check_149080b38a14_5 : Rule := ⟨.direct, "区县（市）住房和城乡建设主管部门", "本辖区内房地产经纪管理工作"⟩
theorem rule_149080b38a14_5 (x : Record) :
    assess check_149080b38a14_5 x = .missing ↔
      x.inScope check_149080b38a14_5.office check_149080b38a14_5.matter = .yes ∧
      allocation check_149080b38a14_5 x = .yes ∧ x.performed check_149080b38a14_5.office check_149080b38a14_5.matter = .no :=
  missing_iff _ _
example : tests check_149080b38a14_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第五条（节选）　区县（市）住房和城乡建设主管部门负责本辖区内房屋使用安全的管理工作。
直接负责事项
-/
def check_5c720787244a_5 : Rule := ⟨.direct, "区县（市）住房和城乡建设主管部门", "本辖区内房屋使用安全的管理工作"⟩
theorem rule_5c720787244a_5 (x : Record) :
    assess check_5c720787244a_5 x = .missing ↔
      x.inScope check_5c720787244a_5.office check_5c720787244a_5.matter = .yes ∧
      allocation check_5c720787244a_5 x = .yes ∧ x.performed check_5c720787244a_5.office check_5c720787244a_5.matter = .no :=
  missing_iff _ _
example : tests check_5c720787244a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1
原文节选
第六条（节选）　市技术市场管理机构负责技术市场的日常管理工作。
直接负责事项
-/
def check_4bb0702fabce_6 : Rule := ⟨.direct, "市技术市场管理机构", "技术市场的日常管理工作"⟩
theorem rule_4bb0702fabce_6 (x : Record) :
    assess check_4bb0702fabce_6 x = .missing ↔
      x.inScope check_4bb0702fabce_6.office check_4bb0702fabce_6.matter = .yes ∧
      allocation check_4bb0702fabce_6 x = .yes ∧ x.performed check_4bb0702fabce_6.office check_4bb0702fabce_6.matter = .no :=
  missing_iff _ _
example : tests check_4bb0702fabce_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市改造后老旧住宅小区物业管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a66b7115619
原文节选
第四条（节选）　其他有关行政主管部门按照各自职责，做好改造后老旧住宅小区物业管理相关工作。
职责分工事项
-/
def check_335e4d9a679b_4 : Rule := ⟨.allocated, "其他有关行政主管部门", "做好改造后老旧住宅小区物业管理相关工作"⟩
theorem rule_335e4d9a679b_4 (x : Record) :
    assess check_335e4d9a679b_4 x = .missing ↔
      x.inScope check_335e4d9a679b_4.office check_335e4d9a679b_4.matter = .yes ∧
      allocation check_335e4d9a679b_4 x = .yes ∧ x.performed check_335e4d9a679b_4.office check_335e4d9a679b_4.matter = .no :=
  missing_iff _ _
example : tests check_335e4d9a679b_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第五条（节选）　市公安机关交通管理部门负责停车场的日常监督管理工作。
直接负责事项
-/
def check_5bb1250bb6e6_5 : Rule := ⟨.direct, "市公安机关交通管理部门", "停车场的日常监督管理工作"⟩
theorem rule_5bb1250bb6e6_5 (x : Record) :
    assess check_5bb1250bb6e6_5 x = .missing ↔
      x.inScope check_5bb1250bb6e6_5.office check_5bb1250bb6e6_5.matter = .yes ∧
      allocation check_5bb1250bb6e6_5 x = .yes ∧ x.performed check_5bb1250bb6e6_5.office check_5bb1250bb6e6_5.matter = .no :=
  missing_iff _ _
example : tests check_5bb1250bb6e6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文节选
第四条（节选）　市生态环境主管部门负责松花江新发饮用水水源保护的统一监督管理。
直接负责事项
-/
def check_56d712278cb2_4 : Rule := ⟨.direct, "市生态环境主管部门", "松花江新发饮用水水源保护的统一监督管理"⟩
theorem rule_56d712278cb2_4 (x : Record) :
    assess check_56d712278cb2_4 x = .missing ↔
      x.inScope check_56d712278cb2_4.office check_56d712278cb2_4.matter = .yes ∧
      allocation check_56d712278cb2_4 x = .yes ∧ x.performed check_56d712278cb2_4.office check_56d712278cb2_4.matter = .no :=
  missing_iff _ _
example : tests check_56d712278cb2_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文节选
第六条（节选）　有关管理部门应当按照各自职责,协同民政部门做好殡葬管理工作。
职责分工事项
-/
def check_1b7ca53c8619_6 : Rule := ⟨.allocated, "有关管理部门", ",协同民政部门做好殡葬管理工作"⟩
theorem rule_1b7ca53c8619_6 (x : Record) :
    assess check_1b7ca53c8619_6 x = .missing ↔
      x.inScope check_1b7ca53c8619_6.office check_1b7ca53c8619_6.matter = .yes ∧
      allocation check_1b7ca53c8619_6 x = .yes ∧ x.performed check_1b7ca53c8619_6.office check_1b7ca53c8619_6.matter = .no :=
  missing_iff _ _
example : tests check_1b7ca53c8619_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文节选
第五条（节选）　市和区县（市）工业和信息化主管部门负责民营企业促进的协调、指导和服务工作。
直接负责事项
-/
def check_afde33c0db01_5 : Rule := ⟨.direct, "市和区县（市）工业和信息化主管部门", "民营企业促进的协调、指导和服务工作"⟩
theorem rule_afde33c0db01_5 (x : Record) :
    assess check_afde33c0db01_5 x = .missing ↔
      x.inScope check_afde33c0db01_5.office check_afde33c0db01_5.matter = .yes ∧
      allocation check_afde33c0db01_5 x = .yes ∧ x.performed check_afde33c0db01_5.office check_afde33c0db01_5.matter = .no :=
  missing_iff _ _
example : tests check_afde33c0db01_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市水生态监测条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b49bbb158d3
原文节选
第四条（节选）　其他有关部门按照各自职责，负责水生态监测的相关工作。
职责分工事项
-/
def check_06f057ae29d9_4 : Rule := ⟨.allocated, "其他有关部门", "负责水生态监测的相关工作"⟩
theorem rule_06f057ae29d9_4 (x : Record) :
    assess check_06f057ae29d9_4 x = .missing ↔
      x.inScope check_06f057ae29d9_4.office check_06f057ae29d9_4.matter = .yes ∧
      allocation check_06f057ae29d9_4 x = .yes ∧ x.performed check_06f057ae29d9_4.office check_06f057ae29d9_4.matter = .no :=
  missing_iff _ _
example : tests check_06f057ae29d9_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第四条（节选）　其他有关部门应当按照各自职责做好电梯安全管理相关工作。
职责分工事项
-/
def check_7772e4cc1411_4 : Rule := ⟨.allocated, "其他有关部门", "做好电梯安全管理相关工作"⟩
theorem rule_7772e4cc1411_4 (x : Record) :
    assess check_7772e4cc1411_4 x = .missing ↔
      x.inScope check_7772e4cc1411_4.office check_7772e4cc1411_4.matter = .yes ∧
      allocation check_7772e4cc1411_4 x = .yes ∧ x.performed check_7772e4cc1411_4.office check_7772e4cc1411_4.matter = .no :=
  missing_iff _ _
example : tests check_7772e4cc1411_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第六条（节选）　其他有关部门应当按照各自职责做好社会信用体系建设工作。
职责分工事项
-/
def check_94544702489d_6 : Rule := ⟨.allocated, "其他有关部门", "做好社会信用体系建设工作"⟩
theorem rule_94544702489d_6 (x : Record) :
    assess check_94544702489d_6 x = .missing ↔
      x.inScope check_94544702489d_6.office check_94544702489d_6.matter = .yes ∧
      allocation check_94544702489d_6 x = .yes ∧ x.performed check_94544702489d_6.office check_94544702489d_6.matter = .no :=
  missing_iff _ _
example : tests check_94544702489d_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文节选
第五条（节选）　其他有关部门按照各自职责，做好违法建设防控和查处的相关工作。
职责分工事项
-/
def check_348b32b5451e_5 : Rule := ⟨.allocated, "其他有关部门", "做好违法建设防控和查处的相关工作"⟩
theorem rule_348b32b5451e_5 (x : Record) :
    assess check_348b32b5451e_5 x = .missing ↔
      x.inScope check_348b32b5451e_5.office check_348b32b5451e_5.matter = .yes ∧
      allocation check_348b32b5451e_5 x = .yes ∧ x.performed check_348b32b5451e_5.office check_348b32b5451e_5.matter = .no :=
  missing_iff _ _
example : tests check_348b32b5451e_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市金上京遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977fe569f3531
原文节选
第四条（节选）　市文物行政部门负责遗址保护工作的监督和指导。
直接负责事项
-/
def check_0413cc6581f6_4 : Rule := ⟨.direct, "市文物行政部门", "遗址保护工作的监督和指导"⟩
theorem rule_0413cc6581f6_4 (x : Record) :
    assess check_0413cc6581f6_4 x = .missing ↔
      x.inScope check_0413cc6581f6_4.office check_0413cc6581f6_4.matter = .yes ∧
      allocation check_0413cc6581f6_4 x = .yes ∧ x.performed check_0413cc6581f6_4.office check_0413cc6581f6_4.matter = .no :=
  missing_iff _ _
example : tests check_0413cc6581f6_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a32afc6824fb
原文节选
第七条（节选）　自然资源和规划、人力资源和社会保障、财政、公安、民政、医疗保障等部门应当按照各自职责，做好院前医疗急救相关工作。
职责分工事项
-/
def check_f83d7fcb1036_7 : Rule := ⟨.allocated, "自然资源和规划、人力资源和社会保障、财政、公安、民政、医疗保障等部门", "做好院前医疗急救相关工作"⟩
theorem rule_f83d7fcb1036_7 (x : Record) :
    assess check_f83d7fcb1036_7 x = .missing ↔
      x.inScope check_f83d7fcb1036_7.office check_f83d7fcb1036_7.matter = .yes ∧
      allocation check_f83d7fcb1036_7 x = .yes ∧ x.performed check_f83d7fcb1036_7.office check_f83d7fcb1036_7.matter = .no :=
  missing_iff _ _
example : tests check_f83d7fcb1036_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467b121a06a2c
原文节选
第五条（节选）　市、区县（市）气象主管机构负责本辖区雷电天气的监测、预报、预警以及雷电灾害防御的指导工作。
直接负责事项
-/
def check_3f0691cf53a6_5 : Rule := ⟨.direct, "市、区县（市）气象主管机构", "本辖区雷电天气的监测、预报、预警以及雷电灾害防御的指导工作"⟩
theorem rule_3f0691cf53a6_5 (x : Record) :
    assess check_3f0691cf53a6_5 x = .missing ↔
      x.inScope check_3f0691cf53a6_5.office check_3f0691cf53a6_5.matter = .yes ∧
      allocation check_3f0691cf53a6_5 x = .yes ∧ x.performed check_3f0691cf53a6_5.office check_3f0691cf53a6_5.matter = .no :=
  missing_iff _ _
example : tests check_3f0691cf53a6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
