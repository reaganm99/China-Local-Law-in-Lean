import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第三十条（节选）　风景区管委会应当根据景观要求，科学管理东湖水域的动植物。
依明示要求办理
-/
def check_423e666bec29_30 : Rule := ⟨"风景区管委会", .instruction, "根据景观要求", "科学管理东湖水域的动植物"⟩
theorem rule_423e666bec29_30 (e : Evidence) :
    review check_423e666bec29_30 e = .missing ↔ gap check_423e666bec29_30 e :=
  gap_iff check_423e666bec29_30 e
example : tests check_423e666bec29_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第二十七条（节选）　主办单位负责办理工作，会同办理单位应当按照本单位职责，配合主办单位的建议办理工作。
依明示要求办理
-/
def check_17f5b6d06518_27 : Rule := ⟨"主办单位负责办理工作，会同办理单位", .instruction, "按照本单位职责", "配合主办单位的建议办理工作"⟩
theorem rule_17f5b6d06518_27 (e : Evidence) :
    review check_17f5b6d06518_27 e = .missing ↔ gap check_17f5b6d06518_27 e :=
  gap_iff check_17f5b6d06518_27 e
example : tests check_17f5b6d06518_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第四条（节选）　市、区监察机关、人民法院、人民检察院、政府有关部门和其他有关单位应当按照各自职责，做好企业和企业经营者权益保护相关工作。
依明示要求办理
-/
def check_eea03cf3f952_4 : Rule := ⟨"市、区监察机关、人民法院、人民检察院、政府有关部门和其他有关单位", .instruction, "按照各自职责", "做好企业和企业经营者权益保护相关工作"⟩
theorem rule_eea03cf3f952_4 (e : Evidence) :
    review check_eea03cf3f952_4 e = .missing ↔ gap check_eea03cf3f952_4 e :=
  gap_iff check_eea03cf3f952_4 e
example : tests check_eea03cf3f952_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第四十三条（节选）　本市供水价格应当按照补偿成本、合理盈利、节约用水、公平负担的原则，建立反映供水成本、激励提升供水质量和有利于节约用水的价格形成和调整机制。
依明示要求办理
-/
def check_91bbf04d9f30_43 : Rule := ⟨"本市供水价格", .instruction, "按照补偿成本、合理盈利、节约用水、公平负担的原则", "建立反映供水成本、激励提升供水质量和有利于节约用水的价格形成和调整机制"⟩
theorem rule_91bbf04d9f30_43 (e : Evidence) :
    review check_91bbf04d9f30_43 e = .missing ↔ gap check_91bbf04d9f30_43 e :=
  gap_iff check_91bbf04d9f30_43 e
example : tests check_91bbf04d9f30_43 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市促进革命老区发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee
原文节选
第二十三条（节选）　市人民政府、革命老区所在地的区人民政府应当根据革命老区街（乡镇）经济社会发展水平，实行分类管理，
根据实际情况办理
-/
def check_c3fad2fc045b_23 : Rule := ⟨"市人民政府、革命老区所在地的区人民政府", .circumstance, "根据革命老区街（乡镇）经济社会发展水平", "实行分类管理"⟩
theorem rule_c3fad2fc045b_23 (e : Evidence) :
    review check_c3fad2fc045b_23 e = .missing ↔ gap check_c3fad2fc045b_23 e :=
  gap_iff check_c3fad2fc045b_23 e
example : tests check_c3fad2fc045b_23 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第八条（节选）　工会、共青团、妇女联合会、残疾人联合会等社会团体应当结合自身特点，组织成员开展体育健身活动。
结合特定情况办理
-/
def check_bb68b8c52b37_8 : Rule := ⟨"工会、共青团、妇女联合会、残疾人联合会等社会团体", .consider, "结合自身特点", "组织成员开展体育健身活动"⟩
theorem rule_bb68b8c52b37_8 (e : Evidence) :
    review check_bb68b8c52b37_8 e = .missing ↔ gap check_bb68b8c52b37_8 e :=
  gap_iff check_bb68b8c52b37_8 e
example : tests check_bb68b8c52b37_8 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第十五条（节选）　自然资源主管部门应当依据地质灾害防治规划和上年度地质灾害防治情况，组织开展地质灾害隐患排查，
根据实际情况办理
-/
def check_e1a445aef35f_15 : Rule := ⟨"自然资源主管部门", .circumstance, "依据地质灾害防治规划和上年度地质灾害防治情况", "组织开展地质灾害隐患排查"⟩
theorem rule_e1a445aef35f_15 (e : Evidence) :
    review check_e1a445aef35f_15 e = .missing ↔ gap check_e1a445aef35f_15 e :=
  gap_iff check_e1a445aef35f_15 e
example : tests check_e1a445aef35f_15 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第三十条（节选）　市、区人民政府应当根据地质灾害灾情和地质灾害防治需要，统筹规划、安排灾区重建工作。
根据实际情况办理
-/
def check_e1a445aef35f_30 : Rule := ⟨"市、区人民政府", .circumstance, "根据地质灾害灾情和地质灾害防治需要", "统筹规划、安排灾区重建工作"⟩
theorem rule_e1a445aef35f_30 (e : Evidence) :
    review check_e1a445aef35f_30 e = .missing ↔ gap check_e1a445aef35f_30 e :=
  gap_iff check_e1a445aef35f_30 e
example : tests check_e1a445aef35f_30 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第二十八条（节选）　商业主管部门应当根据本市商业发展规划，指导、协调老旧街区商业设施的城市更新相关工作。
依明示要求办理
-/
def check_88e8154fb0b1_28 : Rule := ⟨"商业主管部门", .instruction, "根据本市商业发展规划", "指导、协调老旧街区商业设施的城市更新相关工作"⟩
theorem rule_88e8154fb0b1_28 (e : Evidence) :
    review check_88e8154fb0b1_28 e = .missing ↔ gap check_88e8154fb0b1_28 e :=
  gap_iff check_88e8154fb0b1_28 e
example : tests check_88e8154fb0b1_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第二十九条（节选）　经济和信息化主管部门应当根据本市工业产业发展规划，指导、协调城市更新中工业产业布局和发展工作，
依明示要求办理
-/
def check_88e8154fb0b1_29 : Rule := ⟨"经济和信息化主管部门", .instruction, "根据本市工业产业发展规划", "指导、协调城市更新中工业产业布局和发展工作"⟩
theorem rule_88e8154fb0b1_29 (e : Evidence) :
    review check_88e8154fb0b1_29 e = .missing ↔ gap check_88e8154fb0b1_29 e :=
  gap_iff check_88e8154fb0b1_29 e
example : tests check_88e8154fb0b1_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第二十六条（节选）　市城市管理执法部门应当根据养护人报送的安全检测评估结果，及时公布本市城市桥梁、隧道安全状态信息。
根据实际情况办理
-/
def check_3bfa5491c2b0_26 : Rule := ⟨"市城市管理执法部门", .circumstance, "根据养护人报送的安全检测评估结果", "及时公布本市城市桥梁、隧道安全状态信息"⟩
theorem rule_3bfa5491c2b0_26 (e : Evidence) :
    review check_3bfa5491c2b0_26 e = .missing ↔ gap check_3bfa5491c2b0_26 e :=
  gap_iff check_3bfa5491c2b0_26 e
example : tests check_3bfa5491c2b0_26 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第十五条（节选）　城市旧城改造、新区开发、新建住宅小区应当按照国家有关规定和本市国土空间规划的要求，配套建设城市道路、桥梁、公共交通场站、公共停车场、社区工作服务用房、教育、医疗卫生、交通安全、环境卫生、供水、排水、电力、照明、燃气、热力、通信、广播电视、视频监控等设施。
依明示要求办理
-/
def check_3af3303b7a9b_15 : Rule := ⟨"城市旧城改造、新区开发、新建住宅小区", .instruction, "按照国家有关规定和本市国土空间规划的要求", "配套建设城市道路、桥梁、公共交通场站、公共停车场、社区工作服务用房、教育、医疗卫生、交通安全、环境卫生、供水、排水、电力、照明、燃气、热力、通信、广播电视、视频监控等设施"⟩
theorem rule_3af3303b7a9b_15 (e : Evidence) :
    review check_3af3303b7a9b_15 e = .missing ↔ gap check_3af3303b7a9b_15 e :=
  gap_iff check_3af3303b7a9b_15 e
example : tests check_3af3303b7a9b_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第四十二条（节选）　市城市综合管理各部门应当根据本部门管理职责和实际，明确具体管理规范和标准，
根据实际情况办理
-/
def check_3af3303b7a9b_42 : Rule := ⟨"市城市综合管理各部门", .circumstance, "根据本部门管理职责和实际", "明确具体管理规范和标准"⟩
theorem rule_3af3303b7a9b_42 (e : Evidence) :
    review check_3af3303b7a9b_42 e = .missing ↔ gap check_3af3303b7a9b_42 e :=
  gap_iff check_3af3303b7a9b_42 e
example : tests check_3af3303b7a9b_42 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第十条（节选）　市、区人民政府应当根据城市绿地系统规划，编制年度建设计划，
依明示要求办理
-/
def check_141d63126827_10 : Rule := ⟨"市、区人民政府", .instruction, "根据城市绿地系统规划", "编制年度建设计划"⟩
theorem rule_141d63126827_10 (e : Evidence) :
    review check_141d63126827_10 e = .missing ↔ gap check_141d63126827_10 e :=
  gap_iff check_141d63126827_10 e
example : tests check_141d63126827_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第四十二条（节选）　城乡规划、土地、环保、水务、城市综合管理、园林和林业等部门应当按照各自职责，加强监督检查，
依明示要求办理
-/
def check_2d0221cc7fc0_42 : Rule := ⟨"城乡规划、土地、环保、水务、城市综合管理、园林和林业等部门", .instruction, "按照各自职责", "加强监督检查"⟩
theorem rule_2d0221cc7fc0_42 (e : Evidence) :
    review check_2d0221cc7fc0_42 e = .missing ↔ gap check_2d0221cc7fc0_42 e :=
  gap_iff check_2d0221cc7fc0_42 e
example : tests check_2d0221cc7fc0_42 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第十四条（节选）　市、区人民政府应当根据资源分布、国土空间规划、环境容量、生态和经济功能区划等条件，统筹规划、建设产业园区，
根据实际情况办理
-/
def check_f13be06f7fe1_14 : Rule := ⟨"市、区人民政府", .circumstance, "根据资源分布、国土空间规划、环境容量、生态和经济功能区划等条件", "统筹规划、建设产业园区"⟩
theorem rule_f13be06f7fe1_14 (e : Evidence) :
    review check_f13be06f7fe1_14 e = .missing ↔ gap check_f13be06f7fe1_14 e :=
  gap_iff check_f13be06f7fe1_14 e
example : tests check_f13be06f7fe1_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第二条（节选）　本市行政区域内的国家机关、社会团体、企业事业单位及其他组织和公民，应当依照有关法律法规和本办法的规定，履行对残疾人保障的义务。
依明示要求办理
-/
def check_088f7da97324_2 : Rule := ⟨"本市行政区域内的国家机关、社会团体、企业事业单位及其他组织和公民，", .instruction, "依照有关法律法规和本办法的规定", "履行对残疾人保障的义务"⟩
theorem rule_088f7da97324_2 (e : Evidence) :
    review check_088f7da97324_2 e = .missing ↔ gap check_088f7da97324_2 e :=
  gap_iff check_088f7da97324_2 e
example : tests check_088f7da97324_2 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第十八条（节选）　新建、扩建、改建公用设施、公共建筑、住宅小区、城市道路时，应当根据国家技术规范和规定，进行无障碍设施设计和建设，
依明示要求办理
-/
def check_088f7da97324_18 : Rule := ⟨"新建、扩建、改建公用设施、公共建筑、住宅小区、城市道路时，", .instruction, "根据国家技术规范和规定", "进行无障碍设施设计和建设"⟩
theorem rule_088f7da97324_18 (e : Evidence) :
    review check_088f7da97324_18 e = .missing ↔ gap check_088f7da97324_18 e :=
  gap_iff check_088f7da97324_18 e
example : tests check_088f7da97324_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第二十一条（节选）　财政、卫生健康等有关主管部门和残疾人联合会应当根据国家残疾人康复计划，优先开展残疾儿童抢救性治疗和康复，
依明示要求办理
-/
def check_088f7da97324_21 : Rule := ⟨"财政、卫生健康等有关主管部门和残疾人联合会", .instruction, "根据国家残疾人康复计划", "优先开展残疾儿童抢救性治疗和康复"⟩
theorem rule_088f7da97324_21 (e : Evidence) :
    review check_088f7da97324_21 e = .missing ↔ gap check_088f7da97324_21 e :=
  gap_iff check_088f7da97324_21 e
example : tests check_088f7da97324_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第二十一条（节选）　新建、改建、扩建城市道路和有条件的城市道路，应当根据公交发展规划，设置公交专用车道、港湾式停靠站台和出租汽车临时停靠站点。
依明示要求办理
-/
def check_d0d85bf6baa2_21 : Rule := ⟨"新建、改建、扩建城市道路和有条件的城市道路，", .instruction, "根据公交发展规划", "设置公交专用车道、港湾式停靠站台和出租汽车临时停靠站点"⟩
theorem rule_d0d85bf6baa2_21 (e : Evidence) :
    review check_d0d85bf6baa2_21 e = .missing ↔ gap check_d0d85bf6baa2_21 e :=
  gap_iff check_d0d85bf6baa2_21 e
example : tests check_d0d85bf6baa2_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第十七条（节选）　市、区人民政府应当按照国家有关规定在府澴河流域组织实施水资源刚性约束制度，加强流域水资源统一调度管理，
依明示要求办理
-/
def check_adeab8e113c9_17 : Rule := ⟨"市、区人民政府", .instruction, "按照国家有关规定在府澴河流域组织实施水资源刚性约束制度", "加强流域水资源统一调度管理"⟩
theorem rule_adeab8e113c9_17 (e : Evidence) :
    review check_adeab8e113c9_17 e = .missing ↔ gap check_adeab8e113c9_17 e :=
  gap_iff check_adeab8e113c9_17 e
example : tests check_adeab8e113c9_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第二十五条（节选）　市、区人民政府应当根据污水收集与处理专项规划，统筹安排府澴河流域污水集中处理设施、配套管网以及污泥处置设施的建设和改造，
依明示要求办理
-/
def check_adeab8e113c9_25 : Rule := ⟨"市、区人民政府", .instruction, "根据污水收集与处理专项规划", "统筹安排府澴河流域污水集中处理设施、配套管网以及污泥处置设施的建设和改造"⟩
theorem rule_adeab8e113c9_25 (e : Evidence) :
    review check_adeab8e113c9_25 e = .missing ↔ gap check_adeab8e113c9_25 e :=
  gap_iff check_adeab8e113c9_25 e
example : tests check_adeab8e113c9_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第四十九条（节选）　街道办事处、乡（镇）人民政府应当根据日常监督管理情况，建立村民自建房屋信息系统，
根据实际情况办理
-/
def check_de65460be91e_49 : Rule := ⟨"街道办事处、乡（镇）人民政府", .circumstance, "根据日常监督管理情况", "建立村民自建房屋信息系统"⟩
theorem rule_de65460be91e_49 (e : Evidence) :
    review check_de65460be91e_49 e = .missing ↔ gap check_de65460be91e_49 e :=
  gap_iff check_de65460be91e_49 e
example : tests check_de65460be91e_49 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文节选
第二十一条（节选）　工会、共青团、妇联、科协等团体应当结合各自工作对象的特点，组织开展控制吸烟宣传教育活动。
结合特定情况办理
-/
def check_a55396d5dbd2_21 : Rule := ⟨"工会、共青团、妇联、科协等团体", .consider, "结合各自工作对象的特点", "组织开展控制吸烟宣传教育活动"⟩
theorem rule_a55396d5dbd2_21 (e : Evidence) :
    review check_a55396d5dbd2_21 e = .missing ↔ gap check_a55396d5dbd2_21 e :=
  gap_iff check_a55396d5dbd2_21 e
example : tests check_a55396d5dbd2_21 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市文物保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867ce302685
原文节选
第五条（节选）　市、区人民政府应当根据文物保护事业发展的需要，加强文物保护队伍建设，
根据实际情况办理
-/
def check_11341d9b6433_5 : Rule := ⟨"市、区人民政府", .circumstance, "根据文物保护事业发展的需要", "加强文物保护队伍建设"⟩
theorem rule_11341d9b6433_5 (e : Evidence) :
    review check_11341d9b6433_5 e = .missing ↔ gap check_11341d9b6433_5 e :=
  gap_iff check_11341d9b6433_5 e
example : tests check_11341d9b6433_5 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第十八条（节选）　市、区人民政府有关部门应当按照建设规划，开展智能化路侧基础设施建设，
依明示要求办理
-/
def check_b436d893e56e_18 : Rule := ⟨"市、区人民政府有关部门", .instruction, "按照建设规划", "开展智能化路侧基础设施建设"⟩
theorem rule_b436d893e56e_18 (e : Evidence) :
    review check_b436d893e56e_18 e = .missing ↔ gap check_b436d893e56e_18 e :=
  gap_iff check_b436d893e56e_18 e
example : tests check_b436d893e56e_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第二十一条（节选）　智能网联汽车基础设施产权所有人、管理人应当按照有关技术规范和标准，及时开展维护保养和升级改造，
依明示要求办理
-/
def check_b436d893e56e_21 : Rule := ⟨"智能网联汽车基础设施产权所有人、管理人", .instruction, "按照有关技术规范和标准", "及时开展维护保养和升级改造"⟩
theorem rule_b436d893e56e_21 (e : Evidence) :
    review check_b436d893e56e_21 e = .missing ↔ gap check_b436d893e56e_21 e :=
  gap_iff check_b436d893e56e_21 e
example : tests check_b436d893e56e_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第四十一条（节选）　市、区人民政府及其有关部门应当按照鼓励创新发展、确保质量安全的原则，建立智能网联汽车领域创新创业容错机制，
依明示要求办理
-/
def check_b436d893e56e_41 : Rule := ⟨"市、区人民政府及其有关部门", .instruction, "按照鼓励创新发展、确保质量安全的原则", "建立智能网联汽车领域创新创业容错机制"⟩
theorem rule_b436d893e56e_41 (e : Evidence) :
    review check_b436d893e56e_41 e = .missing ↔ gap check_b436d893e56e_41 e :=
  gap_iff check_b436d893e56e_41 e
example : tests check_b436d893e56e_41 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第三十三条（节选）　食品药品监督、工商等部门应当按照各自职责，加强对学校、幼儿园周边食品、餐饮经营者的日常监管，
依明示要求办理
-/
def check_486b456528a5_33 : Rule := ⟨"食品药品监督、工商等部门", .instruction, "按照各自职责", "加强对学校、幼儿园周边食品、餐饮经营者的日常监管"⟩
theorem rule_486b456528a5_33 (e : Evidence) :
    review check_486b456528a5_33 e = .missing ↔ gap check_486b456528a5_33 e :=
  gap_iff check_486b456528a5_33 e
example : tests check_486b456528a5_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第二十三条（节选）　对不宜耕种的陡坡地，当地人民政府应当根据实际情况，鼓励集体经济组织和农民种植林木。
根据实际情况办理
-/
def check_5119c85ef7da_23 : Rule := ⟨"对不宜耕种的陡坡地，当地人民政府", .circumstance, "根据实际情况", "鼓励集体经济组织和农民种植林木"⟩
theorem rule_5119c85ef7da_23 (e : Evidence) :
    review check_5119c85ef7da_23 e = .missing ↔ gap check_5119c85ef7da_23 e :=
  gap_iff check_5119c85ef7da_23 e
example : tests check_5119c85ef7da_23 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第三十一条（节选）　市林业主管部门应当根据低于本市年森林采伐限额的要求和国家规定的项目和程序，编制全市年森林总采伐量计划，
依明示要求办理
-/
def check_5119c85ef7da_31 : Rule := ⟨"市林业主管部门", .instruction, "根据低于本市年森林采伐限额的要求和国家规定的项目和程序", "编制全市年森林总采伐量计划"⟩
theorem rule_5119c85ef7da_31 (e : Evidence) :
    review check_5119c85ef7da_31 e = .missing ↔ gap check_5119c85ef7da_31 e :=
  gap_iff check_5119c85ef7da_31 e
example : tests check_5119c85ef7da_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第四条（节选）　发展改革、生态环境、经济与信息化、规划、自然资源、建设、城市管理、农业农村、林业、卫生等有关部门，应当按照各自职责，做好水资源保护的有关工作。
依明示要求办理
-/
def check_41e768e84e07_4 : Rule := ⟨"发展改革、生态环境、经济与信息化、规划、自然资源、建设、城市管理、农业农村、林业、卫生等有关部门，", .instruction, "按照各自职责", "做好水资源保护的有关工作"⟩
theorem rule_41e768e84e07_4 (e : Evidence) :
    review check_41e768e84e07_4 e = .missing ↔ gap check_41e768e84e07_4 e :=
  gap_iff check_41e768e84e07_4 e
example : tests check_41e768e84e07_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第七条（节选）　各成员单位应当按照各自职责分工，做好爱国卫生工作。
依明示要求办理
-/
def check_bdb807bda002_7 : Rule := ⟨"各成员单位", .instruction, "按照各自职责分工", "做好爱国卫生工作"⟩
theorem rule_bdb807bda002_7 (e : Evidence) :
    review check_bdb807bda002_7 e = .missing ↔ gap check_bdb807bda002_7 e :=
  gap_iff check_bdb807bda002_7 e
example : tests check_bdb807bda002_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第二十九条（节选）　工会、共青团、妇联应当结合自身工作特点，组织职工、青少年、妇女参与爱国卫生活动。
结合特定情况办理
-/
def check_bdb807bda002_29 : Rule := ⟨"工会、共青团、妇联", .consider, "结合自身工作特点", "组织职工、青少年、妇女参与爱国卫生活动"⟩
theorem rule_bdb807bda002_29 (e : Evidence) :
    review check_bdb807bda002_29 e = .missing ↔ gap check_bdb807bda002_29 e :=
  gap_iff check_bdb807bda002_29 e
example : tests check_bdb807bda002_29 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第十二条（节选）　市、区人民政府应当按照国家有关规定，采取具体措施，
依明示要求办理
-/
def check_61745e5b11f8_12 : Rule := ⟨"市、区人民政府", .instruction, "按照国家有关规定", "采取具体措施"⟩
theorem rule_61745e5b11f8_12 (e : Evidence) :
    review check_61745e5b11f8_12 e = .missing ↔ gap check_61745e5b11f8_12 e :=
  gap_iff check_61745e5b11f8_12 e
example : tests check_61745e5b11f8_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市街道办事处条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016402f578e57272
原文节选
第三条（节选）　街道办事处的设立、变更和撤销，应当根据城乡规划、地域条件和居民分布状况，遵循规模适度、方便群众、有效服务和系统治理的原则，
根据实际情况办理
-/
def check_c6903295ebfb_3 : Rule := ⟨"街道办事处的设立、变更和撤销，", .circumstance, "根据城乡规划、地域条件和居民分布状况", "遵循规模适度、方便群众、有效服务和系统治理的原则"⟩
theorem rule_c6903295ebfb_3 (e : Evidence) :
    review check_c6903295ebfb_3 e = .missing ↔ gap check_c6903295ebfb_3 e :=
  gap_iff check_c6903295ebfb_3 e
example : tests check_c6903295ebfb_3 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《武汉市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128057bb8471f
原文节选
第八条（节选）　国家机关、国有企业事业单位、人民团体应当根据实际，建立国家工作人员任前公示和收入申报等制度，
根据实际情况办理
-/
def check_2017ff9a155f_8 : Rule := ⟨"国家机关、国有企业事业单位、人民团体", .circumstance, "根据实际", "建立国家工作人员任前公示和收入申报等制度"⟩
theorem rule_2017ff9a155f_8 (e : Evidence) :
    review check_2017ff9a155f_8 e = .missing ↔ gap check_2017ff9a155f_8 e :=
  gap_iff check_2017ff9a155f_8 e
example : tests check_2017ff9a155f_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
