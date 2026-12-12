import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第四十条（节选）　市、县（市、区）人民政府应当根据有关规定，建立健全政府购买养老服务制度，
依明示要求办理
-/
def check_314241a8136c_40 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "根据有关规定", "建立健全政府购买养老服务制度"⟩
theorem rule_314241a8136c_40 (e : Evidence) :
    review check_314241a8136c_40 e = .missing ↔ gap check_314241a8136c_40 e :=
  gap_iff check_314241a8136c_40 e
example : tests check_314241a8136c_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文节选
第十六条（节选）　市、县（市、区）人民政府应当按照科学规划、合理布局、规范建设的原则，建立回收、分拣、集散为一体的再生资源回收体系。
依明示要求办理
-/
def check_95439ec4bd5f_16 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照科学规划、合理布局、规范建设的原则", "建立回收、分拣、集散为一体的再生资源回收体系"⟩
theorem rule_95439ec4bd5f_16 (e : Evidence) :
    review check_95439ec4bd5f_16 e = .missing ↔ gap check_95439ec4bd5f_16 e :=
  gap_iff check_95439ec4bd5f_16 e
example : tests check_95439ec4bd5f_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第十四条（节选）　市、县（市、区）人民政府应当根据地下水取水总量控制指标、地下水水位控制指标和国家相关技术标准，合理确定本行政区域内地下水取水工程布局。
依明示要求办理
-/
def check_f8648c4fb3c6_14 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "根据地下水取水总量控制指标、地下水水位控制指标和国家相关技术标准", "合理确定本行政区域内地下水取水工程布局"⟩
theorem rule_f8648c4fb3c6_14 (e : Evidence) :
    review check_f8648c4fb3c6_14 e = .missing ↔ gap check_f8648c4fb3c6_14 e :=
  gap_iff check_f8648c4fb3c6_14 e
example : tests check_f8648c4fb3c6_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第三十四条（节选）　市、县（市、区）人民政府水行政、自然资源、生态环境等主管部门应当按照省级地下水监测站网规划，建设地下水监测站网，
依明示要求办理
-/
def check_f8648c4fb3c6_34 : Rule := ⟨"市、县（市、区）人民政府水行政、自然资源、生态环境等主管部门", .instruction, "按照省级地下水监测站网规划", "建设地下水监测站网"⟩
theorem rule_f8648c4fb3c6_34 (e : Evidence) :
    review check_f8648c4fb3c6_34 e = .missing ↔ gap check_f8648c4fb3c6_34 e :=
  gap_iff check_f8648c4fb3c6_34 e
example : tests check_f8648c4fb3c6_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第二十八条（节选）　对符合城乡规划的建设项目，城乡规划主管部门应当根据城乡规划和建设项目的性质、规模，确定拟选址位置、用地面积和规划要求，
根据实际情况办理
-/
def check_56aa018d56cd_28 : Rule := ⟨"对符合城乡规划的建设项目，城乡规划主管部门", .circumstance, "根据城乡规划和建设项目的性质、规模", "确定拟选址位置、用地面积和规划要求"⟩
theorem rule_56aa018d56cd_28 (e : Evidence) :
    review check_56aa018d56cd_28 e = .missing ↔ gap check_56aa018d56cd_28 e :=
  gap_iff check_56aa018d56cd_28 e
example : tests check_56aa018d56cd_28 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第二十八条（节选）　城市道路出现损坏，危及车辆、行人通行安全时，公安交通管理部门应当根据实际情况，及时采取疏导、限行、封路、设立危险警示标识等措施。
根据实际情况办理
-/
def check_683f3652a228_28 : Rule := ⟨"城市道路出现损坏，危及车辆、行人通行安全时，公安交通管理部门", .circumstance, "根据实际情况", "及时采取疏导、限行、封路、设立危险警示标识等措施"⟩
theorem rule_683f3652a228_28 (e : Evidence) :
    review check_683f3652a228_28 e = .missing ↔ gap check_683f3652a228_28 e :=
  gap_iff check_683f3652a228_28 e
example : tests check_683f3652a228_28 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第十七条（节选）　各单位每年应当根据本单位的绿化建设和养护的要求，安排相应的绿化经费。
依明示要求办理
-/
def check_9068056a7dfd_17 : Rule := ⟨"各单位每年", .instruction, "根据本单位的绿化建设和养护的要求", "安排相应的绿化经费"⟩
theorem rule_9068056a7dfd_17 (e : Evidence) :
    review check_9068056a7dfd_17 e = .missing ↔ gap check_9068056a7dfd_17 e :=
  gap_iff check_9068056a7dfd_17 e
example : tests check_9068056a7dfd_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文节选
第五条（节选）　市、县（市、区）发展改革、工业和信息化、住房城乡建设、公安、财政、税务、自然资源规划、市场监管、城市管理、网信等部门，应当按照各自职责，做好客运出租汽车相关监督管理工作。
依明示要求办理
-/
def check_b8e5cba23f30_5 : Rule := ⟨"市、县（市、区）发展改革、工业和信息化、住房城乡建设、公安、财政、税务、自然资源规划、市场监管、城市管理、网信等部门，", .instruction, "按照各自职责", "做好客运出租汽车相关监督管理工作"⟩
theorem rule_b8e5cba23f30_5 (e : Evidence) :
    review check_b8e5cba23f30_5 e = .missing ↔ gap check_b8e5cba23f30_5 e :=
  gap_iff check_b8e5cba23f30_5 e
example : tests check_b8e5cba23f30_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《昆明市建设区域性国际中心城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec
原文节选
第二十九条（节选）　云南滇中新区管委会应当按照职责，做好区域性国际中心城市建设工作。
依明示要求办理
-/
def check_fde551179e24_29 : Rule := ⟨"云南滇中新区管委会", .instruction, "按照职责", "做好区域性国际中心城市建设工作"⟩
theorem rule_fde551179e24_29 (e : Evidence) :
    review check_fde551179e24_29 e = .missing ↔ gap check_fde551179e24_29 e :=
  gap_iff check_fde551179e24_29 e
example : tests check_fde551179e24_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第十三条（节选）　档案中介服务机构应当按照档案业务规范和技术标准，依法开展档案的整理、鉴定、评估、咨询等服务。
依明示要求办理
-/
def check_89fe06818301_13 : Rule := ⟨"档案中介服务机构", .instruction, "按照档案业务规范和技术标准", "依法开展档案的整理、鉴定、评估、咨询等服务"⟩
theorem rule_89fe06818301_13 (e : Evidence) :
    review check_89fe06818301_13 e = .missing ↔ gap check_89fe06818301_13 e :=
  gap_iff check_89fe06818301_13 e
example : tests check_89fe06818301_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第三十五条（节选）　政府专职消防队的组建应当按照国家有关消防站建设标准，落实固定用房、消防经费、车辆和器材装备。
依明示要求办理
-/
def check_30b2145e9465_35 : Rule := ⟨"政府专职消防队的组建", .instruction, "按照国家有关消防站建设标准", "落实固定用房、消防经费、车辆和器材装备"⟩
theorem rule_30b2145e9465_35 (e : Evidence) :
    review check_30b2145e9465_35 e = .missing ↔ gap check_30b2145e9465_35 e :=
  gap_iff check_30b2145e9465_35 e
example : tests check_30b2145e9465_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第二十条（节选）　市、县（市、区）人民政府应当按照城乡统筹的要求，加强环境卫生综合整治和相关基础设施建设，
依明示要求办理
-/
def check_52a38d29d67c_20 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照城乡统筹的要求", "加强环境卫生综合整治和相关基础设施建设"⟩
theorem rule_52a38d29d67c_20 (e : Evidence) :
    review check_52a38d29d67c_20 e = .missing ↔ gap check_52a38d29d67c_20 e :=
  gap_iff check_52a38d29d67c_20 e
example : tests check_52a38d29d67c_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第三十条（节选）　市、县（市、区）人民政府应当按照国家卫生城市（县城）标准，加强卫生基础设施建设，
依明示要求办理
-/
def check_52a38d29d67c_30 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照国家卫生城市（县城）标准", "加强卫生基础设施建设"⟩
theorem rule_52a38d29d67c_30 (e : Evidence) :
    review check_52a38d29d67c_30 e = .missing ↔ gap check_52a38d29d67c_30 e :=
  gap_iff check_52a38d29d67c_30 e
example : tests check_52a38d29d67c_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第十三条（节选）　县（市、区）人民政府、开发（度假）区管委会应当按照生活垃圾处理相关专项规划，制定生活垃圾处理设施建设计划并组织实施。
依明示要求办理
-/
def check_8e05d4791ce3_13 : Rule := ⟨"县（市、区）人民政府、开发（度假）区管委会", .instruction, "按照生活垃圾处理相关专项规划", "制定生活垃圾处理设施建设计划并组织实施"⟩
theorem rule_8e05d4791ce3_13 (e : Evidence) :
    review check_8e05d4791ce3_13 e = .missing ↔ gap check_8e05d4791ce3_13 e :=
  gap_iff check_8e05d4791ce3_13 e
example : tests check_8e05d4791ce3_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第十一条（节选）　市、县（市、区）节能行政主管部门应当依据节能专项规划，制定年度节能计划，
依明示要求办理
-/
def check_961704906fb9_11 : Rule := ⟨"市、县（市、区）节能行政主管部门", .instruction, "依据节能专项规划", "制定年度节能计划"⟩
theorem rule_961704906fb9_11 (e : Evidence) :
    review check_961704906fb9_11 e = .missing ↔ gap check_961704906fb9_11 e :=
  gap_iff check_961704906fb9_11 e
example : tests check_961704906fb9_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第十二条（节选）　市人民政府应当根据全市年度节能计划，考核县（市、区）人民政府、市级有关部门、重点用能单位节能目标责任的落实情况，
依明示要求办理
-/
def check_961704906fb9_12 : Rule := ⟨"市人民政府", .instruction, "根据全市年度节能计划", "考核县（市、区）人民政府、市级有关部门、重点用能单位节能目标责任的落实情况"⟩
theorem rule_961704906fb9_12 (e : Evidence) :
    review check_961704906fb9_12 e = .missing ↔ gap check_961704906fb9_12 e :=
  gap_iff check_961704906fb9_12 e
example : tests check_961704906fb9_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第二十条（节选）　公安机关交通管理、城管综合执法、交通运输、住房城乡建设等部门应当依据职责分工，加强对道路交通设施的维护和管理，
依明示要求办理
-/
def check_fbea430a187b_20 : Rule := ⟨"公安机关交通管理、城管综合执法、交通运输、住房城乡建设等部门", .instruction, "依据职责分工", "加强对道路交通设施的维护和管理"⟩
theorem rule_fbea430a187b_20 (e : Evidence) :
    review check_fbea430a187b_20 e = .missing ↔ gap check_fbea430a187b_20 e :=
  gap_iff check_fbea430a187b_20 e
example : tests check_fbea430a187b_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第四十九条（节选）　市、县（市、区）人民政府应当根据道路通行情况，定期研究道路交通安全和道路交通秩序状况，
根据实际情况办理
-/
def check_fbea430a187b_49 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据道路通行情况", "定期研究道路交通安全和道路交通秩序状况"⟩
theorem rule_fbea430a187b_49 (e : Evidence) :
    review check_fbea430a187b_49 e = .missing ↔ gap check_fbea430a187b_49 e :=
  gap_iff check_fbea430a187b_49 e
example : tests check_fbea430a187b_49 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
