import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第二十二条（节选）　常务委员会法制工作机构应当按照常务委员会的要求，督促立法规划和年度立法计划的落实。
依明示要求办理
-/
def check_bfd4409ecff7_22 : Rule := ⟨"常务委员会法制工作机构", .instruction, "按照常务委员会的要求", "督促立法规划和年度立法计划的落实"⟩
theorem rule_bfd4409ecff7_22 (e : Evidence) :
    review check_bfd4409ecff7_22 e = .missing ↔ gap check_bfd4409ecff7_22 e :=
  gap_iff check_bfd4409ecff7_22 e
example : tests check_bfd4409ecff7_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第四十三条（节选）　历史院落应当按照保护规划的要求，保护其原有传统建筑、空间边界、空间尺度、道路和绿地等，
依明示要求办理
-/
def check_826390397154_43 : Rule := ⟨"历史院落", .instruction, "按照保护规划的要求", "保护其原有传统建筑、空间边界、空间尺度、道路和绿地等"⟩
theorem rule_826390397154_43 (e : Evidence) :
    review check_826390397154_43 e = .missing ↔ gap check_826390397154_43 e :=
  gap_iff check_826390397154_43 e
example : tests check_826390397154_43 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第六条（节选）　市、县（市）市容环卫部门应当根据城乡发展总体规划和国家卫生城标准，组织编制本级城乡容貌和环境卫生专项规划，
依明示要求办理
-/
def check_3dc8d3147aba_6 : Rule := ⟨"市、县（市）市容环卫部门", .instruction, "根据城乡发展总体规划和国家卫生城标准", "组织编制本级城乡容貌和环境卫生专项规划"⟩
theorem rule_3dc8d3147aba_6 (e : Evidence) :
    review check_3dc8d3147aba_6 e = .missing ↔ gap check_3dc8d3147aba_6 e :=
  gap_iff check_3dc8d3147aba_6 e
example : tests check_3dc8d3147aba_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第五十条（节选）　市、县（市）市容环卫部门应当根据城市总体规划和城市环境卫生专项规划，参加城市公共、民用建筑中环境卫生设施配套工程的规划审查。
依明示要求办理
-/
def check_3dc8d3147aba_50 : Rule := ⟨"市、县（市）市容环卫部门", .instruction, "根据城市总体规划和城市环境卫生专项规划", "参加城市公共、民用建筑中环境卫生设施配套工程的规划审查"⟩
theorem rule_3dc8d3147aba_50 (e : Evidence) :
    review check_3dc8d3147aba_50 e = .missing ↔ gap check_3dc8d3147aba_50 e :=
  gap_iff check_3dc8d3147aba_50 e
example : tests check_3dc8d3147aba_50 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第二十五条（节选）　铁路部门和其他有关部门应当按照规划的要求，采取有效措施，
依明示要求办理
-/
def check_bc0254bd9d34_25 : Rule := ⟨"铁路部门和其他有关部门", .instruction, "按照规划的要求", "采取有效措施"⟩
theorem rule_bc0254bd9d34_25 (e : Evidence) :
    review check_bc0254bd9d34_25 e = .missing ↔ gap check_bc0254bd9d34_25 e :=
  gap_iff check_bc0254bd9d34_25 e
example : tests check_bc0254bd9d34_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第二十六条（节选）　城市排水主管部门应当按照城市排水与污水处理规划，组织建设城市污水集中处理设施，
依明示要求办理
-/
def check_36aa82c3d685_26 : Rule := ⟨"城市排水主管部门", .instruction, "按照城市排水与污水处理规划", "组织建设城市污水集中处理设施"⟩
theorem rule_36aa82c3d685_26 (e : Evidence) :
    review check_36aa82c3d685_26 e = .missing ↔ gap check_36aa82c3d685_26 e :=
  gap_iff check_36aa82c3d685_26 e
example : tests check_36aa82c3d685_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《哈尔滨市城市环卫作业人员安全保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c98715dc5
原文节选
第二十三条（节选）　灾害性降雪发生时，公安交通管理部门应当根据清冰雪作业需要，依法采取临时限制车辆通行等措施，
根据实际情况办理
-/
def check_9f4c47e96ee3_23 : Rule := ⟨"灾害性降雪发生时，公安交通管理部门", .circumstance, "根据清冰雪作业需要", "依法采取临时限制车辆通行等措施"⟩
theorem rule_9f4c47e96ee3_23 (e : Evidence) :
    review check_9f4c47e96ee3_23 e = .missing ↔ gap check_9f4c47e96ee3_23 e :=
  gap_iff check_9f4c47e96ee3_23 e
example : tests check_9f4c47e96ee3_23 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《哈尔滨市城市道路限制交通若干规定》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f6eeae251efa
原文节选
第十二条（节选）　市公安交通管理部门应当根据限制交通需要，及时增设、调换、更新交通标志、标线、信号灯等交通设施，
根据实际情况办理
-/
def check_1f4e67c5cacd_12 : Rule := ⟨"市公安交通管理部门", .circumstance, "根据限制交通需要", "及时增设、调换、更新交通标志、标线、信号灯等交通设施"⟩
theorem rule_1f4e67c5cacd_12 (e : Evidence) :
    review check_1f4e67c5cacd_12 e = .missing ↔ gap check_1f4e67c5cacd_12 e :=
  gap_iff check_1f4e67c5cacd_12 e
example : tests check_1f4e67c5cacd_12 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第二十四条（节选）　市教育行政部门应当根据学生心理健康发展需要，组织开发心理健康教学指导材料，
根据实际情况办理
-/
def check_a8eb9c3d8121_24 : Rule := ⟨"市教育行政部门", .circumstance, "根据学生心理健康发展需要", "组织开发心理健康教学指导材料"⟩
theorem rule_a8eb9c3d8121_24 (e : Evidence) :
    review check_a8eb9c3d8121_24 e = .missing ↔ gap check_a8eb9c3d8121_24 e :=
  gap_iff check_a8eb9c3d8121_24 e
example : tests check_a8eb9c3d8121_24 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第十五条（节选）　新建、改建、扩建公共建筑、商业街区、居住区、大中型建筑等建设项目，应当按照停车场配建标准，配建、增建停车场。
依明示要求办理
-/
def check_5bb1250bb6e6_15 : Rule := ⟨"新建、改建、扩建公共建筑、商业街区、居住区、大中型建筑等建设项目，", .instruction, "按照停车场配建标准", "配建、增建停车场"⟩
theorem rule_5bb1250bb6e6_15 (e : Evidence) :
    review check_5bb1250bb6e6_15 e = .missing ↔ gap check_5bb1250bb6e6_15 e :=
  gap_iff check_5bb1250bb6e6_15 e
example : tests check_5bb1250bb6e6_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第二十九条（节选）　市人民政府和沿江区、县人民政府应当按照松花江沿江旅游发展专项规划，加强码头管理，
依明示要求办理
-/
def check_f97717d27600_29 : Rule := ⟨"市人民政府和沿江区、县人民政府", .instruction, "按照松花江沿江旅游发展专项规划", "加强码头管理"⟩
theorem rule_f97717d27600_29 (e : Evidence) :
    review check_f97717d27600_29 e = .missing ↔ gap check_f97717d27600_29 e :=
  gap_iff check_f97717d27600_29 e
example : tests check_f97717d27600_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《哈尔滨市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
原文节选
第四条（节选）　计划、财政、人事等有关行政管理部门应当依据各自的职责，配合做好档案的管理工作。
依明示要求办理
-/
def check_0dff670eab84_4 : Rule := ⟨"计划、财政、人事等有关行政管理部门", .instruction, "依据各自的职责", "配合做好档案的管理工作"⟩
theorem rule_0dff670eab84_4 (e : Evidence) :
    review check_0dff670eab84_4 e = .missing ↔ gap check_0dff670eab84_4 e :=
  gap_iff check_0dff670eab84_4 e
example : tests check_0dff670eab84_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第七条（节选）　市、区县（市）人民政府应当按照国家有关标准，制定和实施卫生创建规划和计划，
依明示要求办理
-/
def check_1f3345a79058_7 : Rule := ⟨"市、区县（市）人民政府", .instruction, "按照国家有关标准", "制定和实施卫生创建规划和计划"⟩
theorem rule_1f3345a79058_7 (e : Evidence) :
    review check_1f3345a79058_7 e = .missing ↔ gap check_1f3345a79058_7 e :=
  gap_iff check_1f3345a79058_7 e
example : tests check_1f3345a79058_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第十六条（节选）　市、区县（市）人民政府应当按照国家有关技术规范标准，编制城市公共厕所建设规划和年度建设改造计划，
依明示要求办理
-/
def check_1f3345a79058_16 : Rule := ⟨"市、区县（市）人民政府", .instruction, "按照国家有关技术规范标准", "编制城市公共厕所建设规划和年度建设改造计划"⟩
theorem rule_1f3345a79058_16 (e : Evidence) :
    review check_1f3345a79058_16 e = .missing ↔ gap check_1f3345a79058_16 e :=
  gap_iff check_1f3345a79058_16 e
example : tests check_1f3345a79058_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文节选
第四条（节选）　市水务、环境保护以及城乡规划、城乡建设、国土资源、林业、农业、公安等有关行政主管部门和所在地人民政府，应当按照各自职责，负责水源保护的相关工作。
依明示要求办理
-/
def check_11efe21df3fe_4 : Rule := ⟨"市水务、环境保护以及城乡规划、城乡建设、国土资源、林业、农业、公安等有关行政主管部门和所在地人民政府，", .instruction, "按照各自职责", "负责水源保护的相关工作"⟩
theorem rule_11efe21df3fe_4 (e : Evidence) :
    review check_11efe21df3fe_4 e = .missing ↔ gap check_11efe21df3fe_4 e :=
  gap_iff check_11efe21df3fe_4 e
example : tests check_11efe21df3fe_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《哈尔滨市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467b121a06a2c
原文节选
第二十条（节选）　市、区县（市）气象主管机构应当按照职责分工，及时组织开展雷电灾害调查、鉴定，
依明示要求办理
-/
def check_3f0691cf53a6_20 : Rule := ⟨"市、区县（市）气象主管机构", .instruction, "按照职责分工", "及时组织开展雷电灾害调查、鉴定"⟩
theorem rule_3f0691cf53a6_20 (e : Evidence) :
    review check_3f0691cf53a6_20 e = .missing ↔ gap check_3f0691cf53a6_20 e :=
  gap_iff check_3f0691cf53a6_20 e
example : tests check_3f0691cf53a6_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
