import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第十五条（节选）　市和区、县（市）人民政府应当按照城乡融合发展的要求，统筹推进城镇和乡村公共基础设施建设，
依明示要求办理
-/
def check_b5495c42a799_15 : Rule := ⟨"市和区、县（市）人民政府", .instruction, "按照城乡融合发展的要求", "统筹推进城镇和乡村公共基础设施建设"⟩
theorem rule_b5495c42a799_15 (e : Evidence) :
    review check_b5495c42a799_15 e = .missing ↔ gap check_b5495c42a799_15 e :=
  gap_iff check_b5495c42a799_15 e
example : tests check_b5495c42a799_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第二十三条（节选）　区、县（市）人民政府应当根据本行政区域现代特色农业发展状况，推进农产品仓储保鲜冷链物流设施建设；
根据实际情况办理
-/
def check_b5495c42a799_23 : Rule := ⟨"区、县（市）人民政府", .circumstance, "根据本行政区域现代特色农业发展状况", "推进农产品仓储保鲜冷链物流设施建设"⟩
theorem rule_b5495c42a799_23 (e : Evidence) :
    review check_b5495c42a799_23 e = .missing ↔ gap check_b5495c42a799_23 e :=
  gap_iff check_b5495c42a799_23 e
example : tests check_b5495c42a799_23 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第六条（节选）　市和区、县（市）交通运输主管部门应当依照《中华人民共和国突发事件应对法》的规定，制定台风、洪水、滑坡、泥石流、雨雪冰冻灾害等损毁公路的突发事件（以下简称公路突发事件）应急预案，
依明示要求办理
-/
def check_a731c7e7d414_6 : Rule := ⟨"市和区、县（市）交通运输主管部门", .instruction, "依照《中华人民共和国突发事件应对法》的规定", "制定台风、洪水、滑坡、泥石流、雨雪冰冻灾害等损毁公路的突发事件（以下简称公路突发事件）应急预案"⟩
theorem rule_a731c7e7d414_6 (e : Evidence) :
    review check_a731c7e7d414_6 e = .missing ↔ gap check_a731c7e7d414_6 e :=
  gap_iff check_a731c7e7d414_6 e
example : tests check_a731c7e7d414_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第十三条（节选）　区、县（市）交通运输主管部门应当按照农村公路规划和公路网建设要求，组织开展农村公路建设项目前期研究、论证和项目储备工作，
依明示要求办理
-/
def check_70255d153d62_13 : Rule := ⟨"区、县（市）交通运输主管部门", .instruction, "按照农村公路规划和公路网建设要求", "组织开展农村公路建设项目前期研究、论证和项目储备工作"⟩
theorem rule_70255d153d62_13 (e : Evidence) :
    review check_70255d153d62_13 e = .missing ↔ gap check_70255d153d62_13 e :=
  gap_iff check_70255d153d62_13 e
example : tests check_70255d153d62_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第三十六条（节选）　农村公路建设项目应当结合地域特色、乡村振兴、产业发展等需求，合理配置停车场以及集客运、物流、电商、旅游、餐饮购物、养护等功能为一体的农村公路服务场所，
结合特定情况办理
-/
def check_70255d153d62_36 : Rule := ⟨"农村公路建设项目", .consider, "结合地域特色、乡村振兴、产业发展等需求", "合理配置停车场以及集客运、物流、电商、旅游、餐饮购物、养护等功能为一体的农村公路服务场所"⟩
theorem rule_70255d153d62_36 (e : Evidence) :
    review check_70255d153d62_36 e = .missing ↔ gap check_70255d153d62_36 e :=
  gap_iff check_70255d153d62_36 e
example : tests check_70255d153d62_36 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第五条（节选）　发展和改革、建设、住房保障和房产管理、财政、市场监督管理、城市管理、公安等部门应当按照各自法定职责和本级人民政府规定的职责分工，加强协调配合，
依明示要求办理
-/
def check_054605e2efb7_5 : Rule := ⟨"发展和改革、建设、住房保障和房产管理、财政、市场监督管理、城市管理、公安等部门", .instruction, "按照各自法定职责和本级人民政府规定的职责分工", "加强协调配合"⟩
theorem rule_054605e2efb7_5 (e : Evidence) :
    review check_054605e2efb7_5 e = .missing ↔ gap check_054605e2efb7_5 e :=
  gap_iff check_054605e2efb7_5 e
example : tests check_054605e2efb7_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第九条（节选）　市和区、县（市）人民政府应当按照本行政区域国民经济和社会发展规划、国土空间总体规划，编制年度房屋征收计划。
依明示要求办理
-/
def check_054605e2efb7_9 : Rule := ⟨"市和区、县（市）人民政府", .instruction, "按照本行政区域国民经济和社会发展规划、国土空间总体规划", "编制年度房屋征收计划"⟩
theorem rule_054605e2efb7_9 (e : Evidence) :
    review check_054605e2efb7_9 e = .missing ↔ gap check_054605e2efb7_9 e :=
  gap_iff check_054605e2efb7_9 e
example : tests check_054605e2efb7_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第十八条（节选）　市、县（市）人民政府应当根据国民经济和社会发展五年计划、区域产业结构调整和城市建设规划、土地利用年度计划，制定土地储备计划和土地供应计划。
依明示要求办理
-/
def check_05bb26118c4f_18 : Rule := ⟨"市、县（市）人民政府", .instruction, "根据国民经济和社会发展五年计划、区域产业结构调整和城市建设规划、土地利用年度计划", "制定土地储备计划和土地供应计划"⟩
theorem rule_05bb26118c4f_18 (e : Evidence) :
    review check_05bb26118c4f_18 e = .missing ↔ gap check_05bb26118c4f_18 e :=
  gap_iff check_05bb26118c4f_18 e
example : tests check_05bb26118c4f_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第二十条（节选）　市、县（市）、镇人民政府应当根据近期建设规划，编制城乡建设年度计划。
依明示要求办理
-/
def check_6e1d1f706004_20 : Rule := ⟨"市、县（市）、镇人民政府", .instruction, "根据近期建设规划", "编制城乡建设年度计划"⟩
theorem rule_6e1d1f706004_20 (e : Evidence) :
    review check_6e1d1f706004_20 e = .missing ↔ gap check_6e1d1f706004_20 e :=
  gap_iff check_6e1d1f706004_20 e
example : tests check_6e1d1f706004_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第九条（节选）　市、区人民政府应当根据城市绿地系统规划，组织编制年度分期建设计划。
依明示要求办理
-/
def check_1b4dd39acc1e_9 : Rule := ⟨"市、区人民政府", .instruction, "根据城市绿地系统规划", "组织编制年度分期建设计划"⟩
theorem rule_1b4dd39acc1e_9 (e : Evidence) :
    review check_1b4dd39acc1e_9 e = .missing ↔ gap check_1b4dd39acc1e_9 e :=
  gap_iff check_1b4dd39acc1e_9 e
example : tests check_1b4dd39acc1e_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文节选
第十条（节选）　市大运河遗产保护规划应当根据世界文化遗产的保护要求，明确大运河遗产的构成、保护标准和保护重点，
依明示要求办理
-/
def check_51c721a75d5f_10 : Rule := ⟨"市大运河遗产保护规划", .instruction, "根据世界文化遗产的保护要求", "明确大运河遗产的构成、保护标准和保护重点"⟩
theorem rule_51c721a75d5f_10 (e : Evidence) :
    review check_51c721a75d5f_10 e = .missing ↔ gap check_51c721a75d5f_10 e :=
  gap_iff check_51c721a75d5f_10 e
example : tests check_51c721a75d5f_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文节选
第二十四条（节选）　城市管理、水行政、交通运输等部门应当按照规定的职责分工，组织大运河遗产河道保洁。
依明示要求办理
-/
def check_51c721a75d5f_24 : Rule := ⟨"城市管理、水行政、交通运输等部门", .instruction, "按照规定的职责分工", "组织大运河遗产河道保洁"⟩
theorem rule_51c721a75d5f_24 (e : Evidence) :
    review check_51c721a75d5f_24 e = .missing ↔ gap check_51c721a75d5f_24 e :=
  gap_iff check_51c721a75d5f_24 e
example : tests check_51c721a75d5f_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第八条（节选）　居住区开发建设时，应当根据规划要求，安排好学前教育建设用地，
依明示要求办理
-/
def check_6414920be96c_8 : Rule := ⟨"居住区开发建设时，", .instruction, "根据规划要求", "安排好学前教育建设用地"⟩
theorem rule_6414920be96c_8 (e : Evidence) :
    review check_6414920be96c_8 e = .missing ↔ gap check_6414920be96c_8 e :=
  gap_iff check_6414920be96c_8 e
example : tests check_6414920be96c_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第八条（节选）　市、区、县（市）人民政府应当根据城市总体规划和调整产业结构的需要，建立健全安全生产技术落后、保障程度低的企业退出机制，
根据实际情况办理
-/
def check_818fff0eb814_8 : Rule := ⟨"市、区、县（市）人民政府", .circumstance, "根据城市总体规划和调整产业结构的需要", "建立健全安全生产技术落后、保障程度低的企业退出机制"⟩
theorem rule_818fff0eb814_8 (e : Evidence) :
    review check_818fff0eb814_8 e = .missing ↔ gap check_818fff0eb814_8 e :=
  gap_iff check_818fff0eb814_8 e
example : tests check_818fff0eb814_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第三十八条（节选）　市和区、县（市）人民政府及其有关部门应当根据数字贸易发展需求，开展创业型、实用技能型等数字贸易人才培养，
根据实际情况办理
-/
def check_eb661f87f076_38 : Rule := ⟨"市和区、县（市）人民政府及其有关部门", .circumstance, "根据数字贸易发展需求", "开展创业型、实用技能型等数字贸易人才培养"⟩
theorem rule_eb661f87f076_38 (e : Evidence) :
    review check_eb661f87f076_38 e = .missing ↔ gap check_eb661f87f076_38 e :=
  gap_iff check_eb661f87f076_38 e
example : tests check_eb661f87f076_38 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第十四条（节选）　市数据主管部门应当根据国家和省有关公共数据分类分级要求，组织编制并动态调整公共数据开放目录，
依明示要求办理
-/
def check_920313a43a78_14 : Rule := ⟨"市数据主管部门", .instruction, "根据国家和省有关公共数据分类分级要求", "组织编制并动态调整公共数据开放目录"⟩
theorem rule_920313a43a78_14 (e : Evidence) :
    review check_920313a43a78_14 e = .missing ↔ gap check_920313a43a78_14 e :=
  gap_iff check_920313a43a78_14 e
example : tests check_920313a43a78_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第十一条（节选）　区、县（市）人民政府应当根据全市智慧经济发展总体规划，编制区域智慧经济发展专项规划；
依明示要求办理
-/
def check_f7d7a0ce10e0_11 : Rule := ⟨"区、县（市）人民政府", .instruction, "根据全市智慧经济发展总体规划", "编制区域智慧经济发展专项规划"⟩
theorem rule_f7d7a0ce10e0_11 (e : Evidence) :
    review check_f7d7a0ce10e0_11 e = .missing ↔ gap check_f7d7a0ce10e0_11 e :=
  gap_iff check_f7d7a0ce10e0_11 e
example : tests check_f7d7a0ce10e0_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市机关运行资产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a6f348a2e85
原文节选
第十五条（节选）　机关事务主管部门和财政部门应当按照职责分工，编制本级机关年度公务用车配备更新计划，
依明示要求办理
-/
def check_12d462e179fe_15 : Rule := ⟨"机关事务主管部门和财政部门", .instruction, "按照职责分工", "编制本级机关年度公务用车配备更新计划"⟩
theorem rule_12d462e179fe_15 (e : Evidence) :
    review check_12d462e179fe_15 e = .missing ↔ gap check_12d462e179fe_15 e :=
  gap_iff check_12d462e179fe_15 e
example : tests check_12d462e179fe_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第十三条（节选）　市和区、县（市）人民政府在各类园区建设中，应当按照节约能源、保护环境和可持续发展的要求，进行绿色园区的规划、设计、建设和运行。
依明示要求办理
-/
def check_847d4b1e5572_13 : Rule := ⟨"市和区、县（市）人民政府在各类园区建设中，", .instruction, "按照节约能源、保护环境和可持续发展的要求", "进行绿色园区的规划、设计、建设和运行"⟩
theorem rule_847d4b1e5572_13 (e : Evidence) :
    review check_847d4b1e5572_13 e = .missing ↔ gap check_847d4b1e5572_13 e :=
  gap_iff check_847d4b1e5572_13 e
example : tests check_847d4b1e5572_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第二十条（节选）　施工单位在民用建筑和城市基础设施施工时，应当按照建筑工程绿色施工规范要求，采取节能降耗措施，
依明示要求办理
-/
def check_847d4b1e5572_20 : Rule := ⟨"施工单位在民用建筑和城市基础设施施工时，", .instruction, "按照建筑工程绿色施工规范要求", "采取节能降耗措施"⟩
theorem rule_847d4b1e5572_20 (e : Evidence) :
    review check_847d4b1e5572_20 e = .missing ↔ gap check_847d4b1e5572_20 e :=
  gap_iff check_847d4b1e5572_20 e
example : tests check_847d4b1e5572_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第十二条（节选）　市和区、县（市）人民政府及其有关部门应当根据旅游发展需要和相关规划，组织建设、完善旅游码头、停靠点等配套设施，
依明示要求办理
-/
def check_c5fc6d525c75_12 : Rule := ⟨"市和区、县（市）人民政府及其有关部门", .instruction, "根据旅游发展需要和相关规划", "组织建设、完善旅游码头、停靠点等配套设施"⟩
theorem rule_c5fc6d525c75_12 (e : Evidence) :
    review check_c5fc6d525c75_12 e = .missing ↔ gap check_c5fc6d525c75_12 e :=
  gap_iff check_c5fc6d525c75_12 e
example : tests check_c5fc6d525c75_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第十五条（节选）　停靠点的运维单位（以下简称运维单位）应当按照规定建立健全停靠点管理制度，明确管理人员，
依明示要求办理
-/
def check_c5fc6d525c75_15 : Rule := ⟨"停靠点的运维单位（以下简称运维单位）", .instruction, "按照规定建立健全停靠点管理制度", "明确管理人员"⟩
theorem rule_c5fc6d525c75_15 (e : Evidence) :
    review check_c5fc6d525c75_15 e = .missing ↔ gap check_c5fc6d525c75_15 e :=
  gap_iff check_c5fc6d525c75_15 e
example : tests check_c5fc6d525c75_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
原文节选
第二十条（节选）　市和区、县（市）人民政府应当根据湿地实际情况，采取必要的保护措施，
根据实际情况办理
-/
def check_c2bb5514f5c1_20 : Rule := ⟨"市和区、县（市）人民政府", .circumstance, "根据湿地实际情况", "采取必要的保护措施"⟩
theorem rule_c2bb5514f5c1_20 (e : Evidence) :
    review check_c2bb5514f5c1_20 e = .missing ↔ gap check_c2bb5514f5c1_20 e :=
  gap_iff check_c2bb5514f5c1_20 e
example : tests check_c2bb5514f5c1_20 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf
原文节选
第十一条（节选）　各成员单位应当根据爱国卫生工作发展的要求及各自职责，共同做好爱国卫生工作。
依明示要求办理
-/
def check_e7f66d2f8b24_11 : Rule := ⟨"各成员单位", .instruction, "根据爱国卫生工作发展的要求及各自职责", "共同做好爱国卫生工作"⟩
theorem rule_e7f66d2f8b24_11 (e : Evidence) :
    review check_e7f66d2f8b24_11 e = .missing ↔ gap check_e7f66d2f8b24_11 e :=
  gap_iff check_e7f66d2f8b24_11 e
example : tests check_e7f66d2f8b24_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第二十五条（节选）　市发展和改革、财政、经济和信息化、市场监督管理、商务、文化旅游、农业农村、机关事务管理等部门，应当根据各自职责，制定有利于生活垃圾减量的政策和措施。
依明示要求办理
-/
def check_29d522835563_25 : Rule := ⟨"市发展和改革、财政、经济和信息化、市场监督管理、商务、文化旅游、农业农村、机关事务管理等部门，", .instruction, "根据各自职责", "制定有利于生活垃圾减量的政策和措施"⟩
theorem rule_29d522835563_25 (e : Evidence) :
    review check_29d522835563_25 e = .missing ↔ gap check_29d522835563_25 e :=
  gap_iff check_29d522835563_25 e
example : tests check_29d522835563_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第十二条（节选）　本市各级人民政府及其部门应当按照规定实施行政合法性审查工作制度，确定必要的法治审查工作人员，
依明示要求办理
-/
def check_903ecd00d8eb_12 : Rule := ⟨"本市各级人民政府及其部门", .instruction, "按照规定实施行政合法性审查工作制度", "确定必要的法治审查工作人员"⟩
theorem rule_903ecd00d8eb_12 (e : Evidence) :
    review check_903ecd00d8eb_12 e = .missing ↔ gap check_903ecd00d8eb_12 e :=
  gap_iff check_903ecd00d8eb_12 e
example : tests check_903ecd00d8eb_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第十八条（节选）　民政、人力资源和社会保障、教育、退役军人事务等部门，工会、共产主义青年团、妇女联合会、残疾人联合会等人民团体应当结合行业特点和特定群体需求，加强对社会特定群体的关爱、帮扶、服务和联合救助，
结合特定情况办理
-/
def check_903ecd00d8eb_18 : Rule := ⟨"民政、人力资源和社会保障、教育、退役军人事务等部门，工会、共产主义青年团、妇女联合会、残疾人联合会等人民团体", .consider, "结合行业特点和特定群体需求", "加强对社会特定群体的关爱、帮扶、服务和联合救助"⟩
theorem rule_903ecd00d8eb_18 (e : Evidence) :
    review check_903ecd00d8eb_18 e = .missing ↔ gap check_903ecd00d8eb_18 e :=
  gap_iff check_903ecd00d8eb_18 e
example : tests check_903ecd00d8eb_18 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文节选
第二十六条（节选）　动物园、植物园、自然保护区等场所应当结合各自特点，开展有关生态和生物多样性保护等方面的科普活动。
结合特定情况办理
-/
def check_beb278225c00_26 : Rule := ⟨"动物园、植物园、自然保护区等场所", .consider, "结合各自特点", "开展有关生态和生物多样性保护等方面的科普活动"⟩
theorem rule_beb278225c00_26 (e : Evidence) :
    review check_beb278225c00_26 e = .missing ↔ gap check_beb278225c00_26 e :=
  gap_iff check_beb278225c00_26 e
example : tests check_beb278225c00_26 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市西湖龙井茶基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128530fd512b3
原文节选
第三条（节选）　市农业、国土资源、规划、林业、市容环卫等行政主管部门应当按照职责分工，配合杭州西湖风景名胜区管理委员会、西湖区人民政府做好西湖龙井茶基地的保护和管理工作。
依明示要求办理
-/
def check_175d35d3724c_3 : Rule := ⟨"市农业、国土资源、规划、林业、市容环卫等行政主管部门", .instruction, "按照职责分工", "配合杭州西湖风景名胜区管理委员会、西湖区人民政府做好西湖龙井茶基地的保护和管理工作"⟩
theorem rule_175d35d3724c_3 (e : Evidence) :
    review check_175d35d3724c_3 e = .missing ↔ gap check_175d35d3724c_3 e :=
  gap_iff check_175d35d3724c_3 e
example : tests check_175d35d3724c_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第十三条（节选）　市人民政府有关部门应当根据全市跨境电子商务发展规划，编制本部门、本领域的跨境电子商务发展专项规划。
依明示要求办理
-/
def check_1397956036ca_13 : Rule := ⟨"市人民政府有关部门", .instruction, "根据全市跨境电子商务发展规划", "编制本部门、本领域的跨境电子商务发展专项规划"⟩
theorem rule_1397956036ca_13 (e : Evidence) :
    review check_1397956036ca_13 e = .missing ↔ gap check_1397956036ca_13 e :=
  gap_iff check_1397956036ca_13 e
example : tests check_1397956036ca_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第二十三条（节选）　杭州跨境电商综试区应当按照严密监管与高效运作相统一的要求，落实海关监管方案，
依明示要求办理
-/
def check_1397956036ca_23 : Rule := ⟨"杭州跨境电商综试区", .instruction, "按照严密监管与高效运作相统一的要求", "落实海关监管方案"⟩
theorem rule_1397956036ca_23 (e : Evidence) :
    review check_1397956036ca_23 e = .missing ↔ gap check_1397956036ca_23 e :=
  gap_iff check_1397956036ca_23 e
example : tests check_1397956036ca_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市钱塘江综合保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce4854b709e3
原文节选
第九条（节选）　编制钱塘江及两岸区域国土空间专项规划、详细规划应当依据国务院批准的本市国土空间总体规划，坚持生态优先、绿色发展，
依明示要求办理
-/
def check_151e28daca59_9 : Rule := ⟨"编制钱塘江及两岸区域国土空间专项规划、详细规划", .instruction, "依据国务院批准的本市国土空间总体规划", "坚持生态优先、绿色发展"⟩
theorem rule_151e28daca59_9 (e : Evidence) :
    review check_151e28daca59_9 e = .missing ↔ gap check_151e28daca59_9 e :=
  gap_iff check_151e28daca59_9 e
example : tests check_151e28daca59_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州市钱塘江综合保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce4854b709e3
原文节选
第十五条（节选）　区、县（市）人民政府应当按照规划，组织开展钱塘江及两岸区域生态廊道建设、钱塘江干流和主要支流（主要集水区）防洪排涝设施建设，
依明示要求办理
-/
def check_151e28daca59_15 : Rule := ⟨"区、县（市）人民政府", .instruction, "按照规划", "组织开展钱塘江及两岸区域生态廊道建设、钱塘江干流和主要支流（主要集水区）防洪排涝设施建设"⟩
theorem rule_151e28daca59_15 (e : Evidence) :
    review check_151e28daca59_15 e = .missing ↔ gap check_151e28daca59_15 e :=
  gap_iff check_151e28daca59_15 e
example : tests check_151e28daca59_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州西湖文化景观保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a01e3703
原文节选
第九条（节选）　《杭州西湖文化景观保护管理规划》应当根据世界文化遗产的保护要求，分别划定景观整体和重点保护要素的保护区划，
依明示要求办理
-/
def check_e0a9b96423fb_9 : Rule := ⟨"《杭州西湖文化景观保护管理规划》", .instruction, "根据世界文化遗产的保护要求", "分别划定景观整体和重点保护要素的保护区划"⟩
theorem rule_e0a9b96423fb_9 (e : Evidence) :
    review check_e0a9b96423fb_9 e = .missing ↔ gap check_e0a9b96423fb_9 e :=
  gap_iff check_e0a9b96423fb_9 e
example : tests check_e0a9b96423fb_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第十六条（节选）　涉及国家重要湿地、省级重要湿地的，还应当依照法律、行政法规和省的地方性法规的规定，征求有关部门意见。
依明示要求办理
-/
def check_4a4ad3f009f2_16 : Rule := ⟨"涉及国家重要湿地、省级重要湿地的，还", .instruction, "依照法律、行政法规和省的地方性法规的规定", "征求有关部门意见"⟩
theorem rule_4a4ad3f009f2_16 (e : Evidence) :
    review check_4a4ad3f009f2_16 e = .missing ↔ gap check_4a4ad3f009f2_16 e :=
  gap_iff check_4a4ad3f009f2_16 e
example : tests check_4a4ad3f009f2_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
