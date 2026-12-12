import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《常州市三星村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
原文节选
第十九条（节选）　三星村遗址保护机构应当按照三星村遗址保护规划和遗址保护的要求，提出相应的意见。
依明示要求办理
-/
def check_2b711e4313dd_19 : Rule := ⟨"三星村遗址保护机构", .instruction, "按照三星村遗址保护规划和遗址保护的要求", "提出相应的意见"⟩
theorem rule_2b711e4313dd_19 (e : Evidence) :
    review check_2b711e4313dd_19 e = .missing ↔ gap check_2b711e4313dd_19 e :=
  gap_iff check_2b711e4313dd_19 e
example : tests check_2b711e4313dd_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《常州市三星村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
原文节选
第二十条（节选）　从事考古发掘的单位应当按照国家有关规定，推进考古发掘资料的数字化工作，
依明示要求办理
-/
def check_2b711e4313dd_20 : Rule := ⟨"从事考古发掘的单位", .instruction, "按照国家有关规定", "推进考古发掘资料的数字化工作"⟩
theorem rule_2b711e4313dd_20 (e : Evidence) :
    review check_2b711e4313dd_20 e = .missing ↔ gap check_2b711e4313dd_20 e :=
  gap_iff check_2b711e4313dd_20 e
example : tests check_2b711e4313dd_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第十一条（节选）　市、县级市（区）人民政府及其有关部门和单位应当根据儿童友好城市建设规划，编制实施方案、制定年度计划，
依明示要求办理
-/
def check_d3c245e3de8e_11 : Rule := ⟨"市、县级市（区）人民政府及其有关部门和单位", .instruction, "根据儿童友好城市建设规划", "编制实施方案、制定年度计划"⟩
theorem rule_d3c245e3de8e_11 (e : Evidence) :
    review check_d3c245e3de8e_11 e = .missing ↔ gap check_d3c245e3de8e_11 e :=
  gap_iff check_d3c245e3de8e_11 e
example : tests check_d3c245e3de8e_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第十五条（节选）　新建、改建和扩建项目，建设单位应当按照规划条件和相关标准规范，落实儿童友好空间配建标准和设计要求。
依明示要求办理
-/
def check_d3c245e3de8e_15 : Rule := ⟨"新建、改建和扩建项目，建设单位", .instruction, "按照规划条件和相关标准规范", "落实儿童友好空间配建标准和设计要求"⟩
theorem rule_d3c245e3de8e_15 (e : Evidence) :
    review check_d3c245e3de8e_15 e = .missing ↔ gap check_d3c245e3de8e_15 e :=
  gap_iff check_d3c245e3de8e_15 e
example : tests check_d3c245e3de8e_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第十三条（节选）　交通运输主管部门和公安机关交通管理部门应当根据相关规划、有关标准和规范，提出意见。
依明示要求办理
-/
def check_f610e5a9c0ba_13 : Rule := ⟨"交通运输主管部门和公安机关交通管理部门", .instruction, "根据相关规划、有关标准和规范", "提出意见"⟩
theorem rule_f610e5a9c0ba_13 (e : Evidence) :
    review check_f610e5a9c0ba_13 e = .missing ↔ gap check_f610e5a9c0ba_13 e :=
  gap_iff check_f610e5a9c0ba_13 e
example : tests check_f610e5a9c0ba_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第二十七条（节选）　历史城区、历史文化街区、历史文化名镇、历史文化名村、中国传统村落、历史地段和历史建筑所在地的辖市（区）人民政府和市人民政府指定的部门，应当按照保护规划和统一管理要求，组织实施保护工作。
依明示要求办理
-/
def check_b939f66f4944_27 : Rule := ⟨"历史城区、历史文化街区、历史文化名镇、历史文化名村、中国传统村落、历史地段和历史建筑所在地的辖市（区）人民政府和市人民政府指定的部门，", .instruction, "按照保护规划和统一管理要求", "组织实施保护工作"⟩
theorem rule_b939f66f4944_27 (e : Evidence) :
    review check_b939f66f4944_27 e = .missing ↔ gap check_b939f66f4944_27 e :=
  gap_iff check_b939f66f4944_27 e
example : tests check_b939f66f4944_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第三十二条（节选）　市、辖市（区）人民政府应当按照保护规划和相关规定的要求，优先安排并组织相关部门建设和改善历史城区、历史文化街区、历史文化名镇、历史文化名村、中国传统村落、历史地段保护范围内的道路、供水、排水、电力、环卫、消防等基础设施。
依明示要求办理
-/
def check_b939f66f4944_32 : Rule := ⟨"市、辖市（区）人民政府", .instruction, "按照保护规划和相关规定的要求", "优先安排并组织相关部门建设和改善历史城区、历史文化街区、历史文化名镇、历史文化名村、中国传统村落、历史地段保护范围内的道路、供水、排水、电力、环卫、消防等基础设施"⟩
theorem rule_b939f66f4944_32 (e : Evidence) :
    review check_b939f66f4944_32 e = .missing ↔ gap check_b939f66f4944_32 e :=
  gap_iff check_b939f66f4944_32 e
example : tests check_b939f66f4944_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第二十一条（节选）　市、县级市（区）人民政府应当根据经济社会发展水平、财政状况、养老服务需求变化等情况，制定并适时调整本地区基本养老服务清单和实施标准，
根据实际情况办理
-/
def check_6849e1409f67_21 : Rule := ⟨"市、县级市（区）人民政府", .circumstance, "根据经济社会发展水平、财政状况、养老服务需求变化等情况", "制定并适时调整本地区基本养老服务清单和实施标准"⟩
theorem rule_6849e1409f67_21 (e : Evidence) :
    review check_6849e1409f67_21 e = .missing ↔ gap check_6849e1409f67_21 e :=
  gap_iff check_6849e1409f67_21 e
example : tests check_6849e1409f67_21 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第四十条（节选）　市、县级市（区）人民政府应当按照国家和省有关规定，组织推进长期护理保险工作，
依明示要求办理
-/
def check_6849e1409f67_40 : Rule := ⟨"市、县级市（区）人民政府", .instruction, "按照国家和省有关规定", "组织推进长期护理保险工作"⟩
theorem rule_6849e1409f67_40 (e : Evidence) :
    review check_6849e1409f67_40 e = .missing ↔ gap check_6849e1409f67_40 e :=
  gap_iff check_6849e1409f67_40 e
example : tests check_6849e1409f67_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第二十条（节选）　市、县级市（区）人民政府及相关部门应当根据文明行为促进工作的需要，加强市政、交通、文体、治安、环卫、公益广告等公共设施的规划、建设和管理。
根据实际情况办理
-/
def check_7972025b1b45_20 : Rule := ⟨"市、县级市（区）人民政府及相关部门", .circumstance, "根据文明行为促进工作的需要", "加强市政、交通、文体、治安、环卫、公益广告等公共设施的规划、建设和管理"⟩
theorem rule_7972025b1b45_20 (e : Evidence) :
    review check_7972025b1b45_20 e = .missing ↔ gap check_7972025b1b45_20 e :=
  gap_iff check_7972025b1b45_20 e
example : tests check_7972025b1b45_20 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第二十四条（节选）　市、县级市（区）人民政府及交通运输等部门应当结合新能源产品特点，完善交通运输保障体系，
结合特定情况办理
-/
def check_5e1a84009411_24 : Rule := ⟨"市、县级市（区）人民政府及交通运输等部门", .consider, "结合新能源产品特点", "完善交通运输保障体系"⟩
theorem rule_5e1a84009411_24 (e : Evidence) :
    review check_5e1a84009411_24 e = .missing ↔ gap check_5e1a84009411_24 e :=
  gap_iff check_5e1a84009411_24 e
example : tests check_5e1a84009411_24 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第十九条（节选）　市、县级市（区）、镇人民政府应当按照河道管理权限，制定并组织实施河湖水系连通修复方案，
依明示要求办理
-/
def check_16696d088346_19 : Rule := ⟨"市、县级市（区）、镇人民政府", .instruction, "按照河道管理权限", "制定并组织实施河湖水系连通修复方案"⟩
theorem rule_16696d088346_19 (e : Evidence) :
    review check_16696d088346_19 e = .missing ↔ gap check_16696d088346_19 e :=
  gap_iff check_16696d088346_19 e
example : tests check_16696d088346_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第二十一条（节选）　市、县级市（区）人民政府应当按照河湖岸线保护规划、修复规范和指标要求，制定并组织实施河湖岸线保护与修复计划，
依明示要求办理
-/
def check_16696d088346_21 : Rule := ⟨"市、县级市（区）人民政府", .instruction, "按照河湖岸线保护规划、修复规范和指标要求", "制定并组织实施河湖岸线保护与修复计划"⟩
theorem rule_16696d088346_21 (e : Evidence) :
    review check_16696d088346_21 e = .missing ↔ gap check_16696d088346_21 e :=
  gap_iff check_16696d088346_21 e
example : tests check_16696d088346_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第三十九条（节选）　经营者应当按照相关技术规范，配建相应的污水预处理设施，
依明示要求办理
-/
def check_16696d088346_39 : Rule := ⟨"经营者", .instruction, "按照相关技术规范", "配建相应的污水预处理设施"⟩
theorem rule_16696d088346_39 (e : Evidence) :
    review check_16696d088346_39 e = .missing ↔ gap check_16696d088346_39 e :=
  gap_iff check_16696d088346_39 e
example : tests check_16696d088346_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第二十二条（节选）　市、县级市（区）人民政府应当按照长江流域河湖岸线保护规划、修复规范和指标要求，制定并组织实施河湖岸线保护与修复计划，
依明示要求办理
-/
def check_9009cfd5370c_22 : Rule := ⟨"市、县级市（区）人民政府", .instruction, "按照长江流域河湖岸线保护规划、修复规范和指标要求", "制定并组织实施河湖岸线保护与修复计划"⟩
theorem rule_9009cfd5370c_22 (e : Evidence) :
    review check_9009cfd5370c_22 e = .missing ↔ gap check_9009cfd5370c_22 e :=
  gap_iff check_9009cfd5370c_22 e
example : tests check_9009cfd5370c_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第三十九条（节选）　河长制成员单位应当按照谁主管谁监管、谁审批谁监管的原则，加强日常监管巡查，
依明示要求办理
-/
def check_9009cfd5370c_39 : Rule := ⟨"河长制成员单位", .instruction, "按照谁主管谁监管、谁审批谁监管的原则", "加强日常监管巡查"⟩
theorem rule_9009cfd5370c_39 (e : Evidence) :
    review check_9009cfd5370c_39 e = .missing ↔ gap check_9009cfd5370c_39 e :=
  gap_iff check_9009cfd5370c_39 e
example : tests check_9009cfd5370c_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第十一条（节选）　市、县级市（区）人民政府应当按照生活垃圾治理规划和环境卫生专项规划，统筹组织建设生活垃圾收集站、转运站、处理设施等，
依明示要求办理
-/
def check_677d81819e91_11 : Rule := ⟨"市、县级市（区）人民政府", .instruction, "按照生活垃圾治理规划和环境卫生专项规划", "统筹组织建设生活垃圾收集站、转运站、处理设施等"⟩
theorem rule_677d81819e91_11 (e : Evidence) :
    review check_677d81819e91_11 e = .missing ↔ gap check_677d81819e91_11 e :=
  gap_iff check_677d81819e91_11 e
example : tests check_677d81819e91_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第十四条（节选）　新建、改建、扩建建设项目，建设单位应当按照生活垃圾分类收集设施设备配置规范，确定固定的垃圾收集点，
依明示要求办理
-/
def check_677d81819e91_14 : Rule := ⟨"新建、改建、扩建建设项目，建设单位", .instruction, "按照生活垃圾分类收集设施设备配置规范", "确定固定的垃圾收集点"⟩
theorem rule_677d81819e91_14 (e : Evidence) :
    review check_677d81819e91_14 e = .missing ↔ gap check_677d81819e91_14 e :=
  gap_iff check_677d81819e91_14 e
example : tests check_677d81819e91_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文节选
第二十二条（节选）　公众聚集场所电梯的使用单位和维护保养单位，应当根据电梯运行的实际状况，协商增加维护保养频次和维护保养项目。
根据实际情况办理
-/
def check_31a59af7b458_22 : Rule := ⟨"公众聚集场所电梯的使用单位和维护保养单位，", .circumstance, "根据电梯运行的实际状况", "协商增加维护保养频次和维护保养项目"⟩
theorem rule_31a59af7b458_22 (e : Evidence) :
    review check_31a59af7b458_22 e = .missing ↔ gap check_31a59af7b458_22 e :=
  gap_iff check_31a59af7b458_22 e
example : tests check_31a59af7b458_22 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
