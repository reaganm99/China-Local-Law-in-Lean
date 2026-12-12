import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第十四条（节选）　市、东海县人民政府及其有关部门应当支持水晶企业开展生态保护与节能降耗，开展先进技术的研发和生态示范实验，提高生产原料利用率，促进生产废弃物的统一收集、综合利用以及安全处置。
并列四项任务
-/
def check_8bf48785989b_14 : Rule := ⟨"市、东海县人民政府及其有关部门", "支持水晶企业开展生态保护与节能降耗", "开展先进技术的研发和生态示范实验", ["提高生产原料利用率", "促进生产废弃物的统一收集、综合利用以及安全处置"]⟩
theorem rule_8bf48785989b_14 (x : Record) :
    review check_8bf48785989b_14 x = .missing ↔ gap check_8bf48785989b_14 x :=
  missing_iff check_8bf48785989b_14 x
example : tests check_8bf48785989b_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第十八条（节选）　市、东海县人民政府及其有关部门应当推动与国际化交易平台合作，建立海外营销网络，推动水晶产品进入全球市场。
并列三项任务
-/
def check_8bf48785989b_18 : Rule := ⟨"市、东海县人民政府及其有关部门", "推动与国际化交易平台合作", "建立海外营销网络", ["推动水晶产品进入全球市场"]⟩
theorem rule_8bf48785989b_18 (x : Record) :
    review check_8bf48785989b_18 x = .missing ↔ gap check_8bf48785989b_18 x :=
  missing_iff check_8bf48785989b_18 x
example : tests check_8bf48785989b_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第十九条（节选）　市、东海县人民政府应当推动水晶品牌建设，建立健全品牌运行管理机制，明确发展目标、品牌定位、品牌形象、推广策略、保障措施等，培育发展具有地域优势和特色的企业品牌、产品品牌。
并列四项任务
-/
def check_8bf48785989b_19 : Rule := ⟨"市、东海县人民政府", "推动水晶品牌建设", "建立健全品牌运行管理机制", ["明确发展目标、品牌定位、品牌形象、推广策略、保障措施等", "培育发展具有地域优势和特色的企业品牌、产品品牌"]⟩
theorem rule_8bf48785989b_19 (x : Record) :
    review check_8bf48785989b_19 x = .missing ↔ gap check_8bf48785989b_19 x :=
  missing_iff check_8bf48785989b_19 x
example : tests check_8bf48785989b_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第二十四条（节选）　市、东海县市场监督管理、工业和信息化等部门应当推动制定和完善水晶原材料、制作技艺、产品质量等相关标准，促进水晶标准体系建设。
并列两项任务
-/
def check_8bf48785989b_24 : Rule := ⟨"市、东海县市场监督管理、工业和信息化等部门", "推动制定和完善水晶原材料、制作技艺、产品质量等相关标准", "促进水晶标准体系建设", []⟩
theorem rule_8bf48785989b_24 (x : Record) :
    review check_8bf48785989b_24 x = .missing ↔ gap check_8bf48785989b_24 x :=
  missing_iff check_8bf48785989b_24 x
example : tests check_8bf48785989b_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第三十九条（节选）　市、东海县人民政府应当推动金融机构开发、创新适合水晶产业业务和资产构成特点的金融产品和服务，发展促进融资的水晶估价、动产监管、抵质押品处置的中介服务体系。
并列两项任务
-/
def check_8bf48785989b_39 : Rule := ⟨"市、东海县人民政府", "推动金融机构开发、创新适合水晶产业业务和资产构成特点的金融产品和服务", "发展促进融资的水晶估价、动产监管、抵质押品处置的中介服务体系", []⟩
theorem rule_8bf48785989b_39 (x : Record) :
    review check_8bf48785989b_39 x = .missing ↔ gap check_8bf48785989b_39 x :=
  missing_iff check_8bf48785989b_39 x
example : tests check_8bf48785989b_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0f07b62064c
原文节选
第四条（节选）　市、县（区）人民政府应当加强对乡村清洁工作的组织领导，统筹规划、因地制宜建设乡村清洁设施，鼓励社会主体参与乡村清洁设施建设与管理。
并列三项任务
-/
def check_93087593f13e_4 : Rule := ⟨"市、县（区）人民政府", "加强对乡村清洁工作的组织领导", "统筹规划、因地制宜建设乡村清洁设施", ["鼓励社会主体参与乡村清洁设施建设与管理"]⟩
theorem rule_93087593f13e_4 (x : Record) :
    review check_93087593f13e_4 x = .missing ↔ gap check_93087593f13e_4 x :=
  missing_iff check_93087593f13e_4 x
example : tests check_93087593f13e_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0f07b62064c
原文节选
第二十四条（节选）　县（区）人民政府相关主管部门、乡（镇）人民政府应当建立举报制度，公布举报电话和邮箱。
并列两项任务
-/
def check_93087593f13e_24 : Rule := ⟨"县（区）人民政府相关主管部门、乡（镇）人民政府", "建立举报制度", "公布举报电话和邮箱", []⟩
theorem rule_93087593f13e_24 (x : Record) :
    review check_93087593f13e_24 x = .missing ↔ gap check_93087593f13e_24 x :=
  missing_iff check_93087593f13e_24 x
example : tests check_93087593f13e_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第五条（节选）　市、县（区）人民政府应当加强对优化营商环境工作的组织领导，健全统筹推进机制，制定优化营商环境政策措施，协调解决优化营商环境工作中的重大问题。
并列四项任务
-/
def check_ee3cb8939a94_5 : Rule := ⟨"市、县（区）人民政府", "加强对优化营商环境工作的组织领导", "健全统筹推进机制", ["制定优化营商环境政策措施", "协调解决优化营商环境工作中的重大问题"]⟩
theorem rule_ee3cb8939a94_5 (x : Record) :
    review check_ee3cb8939a94_5 x = .missing ↔ gap check_ee3cb8939a94_5 x :=
  missing_iff check_ee3cb8939a94_5 x
example : tests check_ee3cb8939a94_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第二十八条（节选）　市、县（区）人民政府应当统筹推进养老机构建设，深化养老机构管理体制改革，支持养老机构规模化、品牌化、连锁化经营。
并列三项任务
-/
def check_fa42ff21b7f9_28 : Rule := ⟨"市、县（区）人民政府", "统筹推进养老机构建设", "深化养老机构管理体制改革", ["支持养老机构规模化、品牌化、连锁化经营"]⟩
theorem rule_fa42ff21b7f9_28 (x : Record) :
    review check_fa42ff21b7f9_28 x = .missing ↔ gap check_fa42ff21b7f9_28 x :=
  missing_iff check_fa42ff21b7f9_28 x
example : tests check_fa42ff21b7f9_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第四十条（节选）　市、县（区）人民政府应当健全农村留守老年人关爱服务体系，推动形成孝敬父母、尊重老人、互帮互助的良好社会风尚。
并列两项任务
-/
def check_fa42ff21b7f9_40 : Rule := ⟨"市、县（区）人民政府", "健全农村留守老年人关爱服务体系", "推动形成孝敬父母、尊重老人、互帮互助的良好社会风尚", []⟩
theorem rule_fa42ff21b7f9_40 (x : Record) :
    review check_fa42ff21b7f9_40 x = .missing ↔ gap check_fa42ff21b7f9_40 x :=
  missing_iff check_fa42ff21b7f9_40 x
example : tests check_fa42ff21b7f9_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第四十四条（节选）　卫生健康、人力资源和社会保障等行政主管部门应当加强对医养结合养老服务机构养老护理人员的康复护理技能培训，提高护理人员的康复技能水平。
并列两项任务
-/
def check_fa42ff21b7f9_44 : Rule := ⟨"卫生健康、人力资源和社会保障等行政主管部门", "加强对医养结合养老服务机构养老护理人员的康复护理技能培训", "提高护理人员的康复技能水平", []⟩
theorem rule_fa42ff21b7f9_44 (x : Record) :
    review check_fa42ff21b7f9_44 x = .missing ↔ gap check_fa42ff21b7f9_44 x :=
  missing_iff check_fa42ff21b7f9_44 x
example : tests check_fa42ff21b7f9_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第五十三条（节选）　市、县（区）人民政府应当制定促进养老产业发展的扶持政策，支持社会资本依托海洋、温泉、山林等自然生态资源，建设养老服务业集聚区和养老服务特色产业基地。
并列三项任务
-/
def check_fa42ff21b7f9_53 : Rule := ⟨"市、县（区）人民政府", "制定促进养老产业发展的扶持政策", "支持社会资本依托海洋、温泉、山林等自然生态资源", ["建设养老服务业集聚区和养老服务特色产业基地"]⟩
theorem rule_fa42ff21b7f9_53 (x : Record) :
    review check_fa42ff21b7f9_53 x = .missing ↔ gap check_fa42ff21b7f9_53 x :=
  missing_iff check_fa42ff21b7f9_53 x
example : tests check_fa42ff21b7f9_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第二十九条（节选）　城市管理、住房和城乡建设、生态环境、水利、林业等部门应当及时制止城乡建设和管理中的不文明行为，依法查处破坏市容环境、损坏公共设施、毁损绿地、污染水体空气以及破坏海洋、湿地、森林等生态系统的违法行为。
并列两项任务
-/
def check_f27d0c44ca15_29 : Rule := ⟨"城市管理、住房和城乡建设、生态环境、水利、林业等部门", "及时制止城乡建设和管理中的不文明行为", "依法查处破坏市容环境、损坏公共设施、毁损绿地、污染水体空气以及破坏海洋、湿地、森林等生态系统的违法行为", []⟩
theorem rule_f27d0c44ca15_29 (x : Record) :
    review check_f27d0c44ca15_29 x = .missing ↔ gap check_f27d0c44ca15_29 x :=
  missing_iff check_f27d0c44ca15_29 x
example : tests check_f27d0c44ca15_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第三十条（节选）　市场监督管理、商务、文化广电和旅游等部门应当加强工作协调配合，及时处理投诉、举报，制止不文明经营行为，依法查处欺诈消费者等违法经营行为。
并列四项任务
-/
def check_f27d0c44ca15_30 : Rule := ⟨"市场监督管理、商务、文化广电和旅游等部门", "加强工作协调配合", "及时处理投诉、举报", ["制止不文明经营行为", "依法查处欺诈消费者等违法经营行为"]⟩
theorem rule_f27d0c44ca15_30 (x : Record) :
    review check_f27d0c44ca15_30 x = .missing ↔ gap check_f27d0c44ca15_30 x :=
  missing_iff check_f27d0c44ca15_30 x
example : tests check_f27d0c44ca15_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第四十三条（节选）　市、县（区）人民政府应当推进旅游人才队伍建设，引进和培养高层次、紧缺型旅游人才，支持高等学校、中等职业学校旅游专业建设。
并列三项任务
-/
def check_1f5b34e1be37_43 : Rule := ⟨"市、县（区）人民政府", "推进旅游人才队伍建设", "引进和培养高层次、紧缺型旅游人才", ["支持高等学校、中等职业学校旅游专业建设"]⟩
theorem rule_1f5b34e1be37_43 (x : Record) :
    review check_1f5b34e1be37_43 x = .missing ↔ gap check_1f5b34e1be37_43 x :=
  missing_iff check_1f5b34e1be37_43 x
example : tests check_1f5b34e1be37_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第四十八条（节选）　市、县（区）人民政府应当明确旅游市场监管职责分工，建立健全旅游综合协调、旅游案件联合查办、旅游投诉统一受理、执法信息共享等综合监管机制，规范旅游市场秩序。
并列三项任务
-/
def check_1f5b34e1be37_48 : Rule := ⟨"市、县（区）人民政府", "明确旅游市场监管职责分工", "建立健全旅游综合协调、旅游案件联合查办、旅游投诉统一受理、执法信息共享等综合监管机制", ["规范旅游市场秩序"]⟩
theorem rule_1f5b34e1be37_48 (x : Record) :
    review check_1f5b34e1be37_48 x = .missing ↔ gap check_1f5b34e1be37_48 x :=
  missing_iff check_1f5b34e1be37_48 x
example : tests check_1f5b34e1be37_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第五条（节选）　市、县（区）人民政府应当建立和完善残疾人社会保障和服务体系，建设信息共享平台。
并列两项任务
-/
def check_7040f54ed273_5 : Rule := ⟨"市、县（区）人民政府", "建立和完善残疾人社会保障和服务体系", "建设信息共享平台", []⟩
theorem rule_7040f54ed273_5 (x : Record) :
    review check_7040f54ed273_5 x = .missing ↔ gap check_7040f54ed273_5 x :=
  missing_iff check_7040f54ed273_5 x
example : tests check_7040f54ed273_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第二十三条（节选）　各级河长制工作办公室和河长制责任单位应当完善河湖问题投诉举报机制，建立投诉和举报平台，公布投诉和举报电话。
并列三项任务
-/
def check_57a5cf561ff8_23 : Rule := ⟨"各级河长制工作办公室和河长制责任单位", "完善河湖问题投诉举报机制", "建立投诉和举报平台", ["公布投诉和举报电话"]⟩
theorem rule_57a5cf561ff8_23 (x : Record) :
    review check_57a5cf561ff8_23 x = .missing ↔ gap check_57a5cf561ff8_23 x :=
  missing_iff check_57a5cf561ff8_23 x
example : tests check_57a5cf561ff8_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第二十七条（节选）　市、县（区）人民政府应当组织河长制责任单位建立联合执法机制，推进流域执法协作和综合执法。
并列两项任务
-/
def check_57a5cf561ff8_27 : Rule := ⟨"市、县（区）人民政府", "组织河长制责任单位建立联合执法机制", "推进流域执法协作和综合执法", []⟩
theorem rule_57a5cf561ff8_27 (x : Record) :
    review check_57a5cf561ff8_27 x = .missing ↔ gap check_57a5cf561ff8_27 x :=
  missing_iff check_57a5cf561ff8_27 x
example : tests check_57a5cf561ff8_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文节选
第十三条（节选）　市、县（区）人民政府应当采取措施，保护海岛的自然资源、自然景观以及人文历史遗迹。
并列两项任务
-/
def check_6cff3ba4926c_13 : Rule := ⟨"市、县（区）人民政府", "采取措施", "保护海岛的自然资源、自然景观以及人文历史遗迹", []⟩
theorem rule_6cff3ba4926c_13 (x : Record) :
    review check_6cff3ba4926c_13 x = .missing ↔ gap check_6cff3ba4926c_13 x :=
  missing_iff check_6cff3ba4926c_13 x
example : tests check_6cff3ba4926c_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文节选
第二十六条（节选）　市、县（区）海洋行政主管部门应当加强对海岛保护与利用的监督检查工作，实施定期巡查制度。
并列两项任务
-/
def check_6cff3ba4926c_26 : Rule := ⟨"市、县（区）海洋行政主管部门", "加强对海岛保护与利用的监督检查工作", "实施定期巡查制度", []⟩
theorem rule_6cff3ba4926c_26 (x : Record) :
    review check_6cff3ba4926c_26 x = .missing ↔ gap check_6cff3ba4926c_26 x :=
  missing_iff check_6cff3ba4926c_26 x
example : tests check_6cff3ba4926c_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第十条（节选）　市、县（区）人民政府应当建立多元化投入机制，加快海洋牧场建设。
并列两项任务
-/
def check_a6b684cc7f61_10 : Rule := ⟨"市、县（区）人民政府", "建立多元化投入机制", "加快海洋牧场建设", []⟩
theorem rule_a6b684cc7f61_10 (x : Record) :
    review check_a6b684cc7f61_10 x = .missing ↔ gap check_a6b684cc7f61_10 x :=
  missing_iff check_a6b684cc7f61_10 x
example : tests check_a6b684cc7f61_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第三十二条（节选）　市、县（区）人民政府应当组织林业、海洋与渔业、水利、环境保护、国土资源、农业、旅游、公安等有关部门建立滨海湿地执法协作机制，依法查处破坏、侵占滨海湿地的违法行为。
并列两项任务
-/
def check_d34e704fd617_32 : Rule := ⟨"市、县（区）人民政府", "组织林业、海洋与渔业、水利、环境保护、国土资源、农业、旅游、公安等有关部门建立滨海湿地执法协作机制", "依法查处破坏、侵占滨海湿地的违法行为", []⟩
theorem rule_d34e704fd617_32 (x : Record) :
    review check_d34e704fd617_32 x = .missing ↔ gap check_d34e704fd617_32 x :=
  missing_iff check_d34e704fd617_32 x
example : tests check_d34e704fd617_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
原文节选
第六条（节选）　工会、共青团、妇联等人民团体应当支持献血工作，引导有关群体自愿参加献血。
并列两项任务
-/
def check_2a7c3c549887_6 : Rule := ⟨"工会、共青团、妇联等人民团体", "支持献血工作", "引导有关群体自愿参加献血", []⟩
theorem rule_2a7c3c549887_6 (x : Record) :
    review check_2a7c3c549887_6 x = .missing ↔ gap check_2a7c3c549887_6 x :=
  missing_iff check_2a7c3c549887_6 x
example : tests check_2a7c3c549887_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第十条（节选）　市、县（区）人民政府应当制定优惠政策，鼓励社会资本进入生活垃圾清扫、收集、运输、处理等领域。
并列两项任务
-/
def check_27144837d422_10 : Rule := ⟨"市、县（区）人民政府", "制定优惠政策", "鼓励社会资本进入生活垃圾清扫、收集、运输、处理等领域", []⟩
theorem rule_27144837d422_10 (x : Record) :
    review check_27144837d422_10 x = .missing ↔ gap check_27144837d422_10 x :=
  missing_iff check_27144837d422_10 x
example : tests check_27144837d422_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第二十三条（节选）　环境卫生主管部门应当加强对生活垃圾分类宣传员、指导员、督导员的培训，提高生活垃圾分类宣传员、指导员、督导员的业务能力。
并列两项任务
-/
def check_27144837d422_23 : Rule := ⟨"环境卫生主管部门", "加强对生活垃圾分类宣传员、指导员、督导员的培训", "提高生活垃圾分类宣传员、指导员、督导员的业务能力", []⟩
theorem rule_27144837d422_23 (x : Record) :
    review check_27144837d422_23 x = .missing ↔ gap check_27144837d422_23 x :=
  missing_iff check_27144837d422_23 x
example : tests check_27144837d422_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第三十一条（节选）　市、县（区）人民政府应当建立生活垃圾源头减量工作机制，制定生活垃圾焚烧、填埋处置总量控制计划，落实生活垃圾源头减量和资源化利用措施。
并列三项任务
-/
def check_27144837d422_31 : Rule := ⟨"市、县（区）人民政府", "建立生活垃圾源头减量工作机制", "制定生活垃圾焚烧、填埋处置总量控制计划", ["落实生活垃圾源头减量和资源化利用措施"]⟩
theorem rule_27144837d422_31 (x : Record) :
    review check_27144837d422_31 x = .missing ↔ gap check_27144837d422_31 x :=
  missing_iff check_27144837d422_31 x
example : tests check_27144837d422_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文节选
第七条（节选）　电梯行业协会应当加强行业自律，推进诚信体系建设；
并列两项任务
-/
def check_27f5de6fba15_7 : Rule := ⟨"电梯行业协会", "加强行业自律", "推进诚信体系建设", []⟩
theorem rule_27f5de6fba15_7 (x : Record) :
    review check_27f5de6fba15_7 x = .missing ↔ gap check_27f5de6fba15_7 x :=
  missing_iff check_27f5de6fba15_7 x
example : tests check_27f5de6fba15_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第九条（节选）　市、县（区）人民政府及其有关部门应当加强知识产权执法队伍建设，提升执法专业化、规范化水平。
并列两项任务
-/
def check_6a915530506b_9 : Rule := ⟨"市、县（区）人民政府及其有关部门", "加强知识产权执法队伍建设", "提升执法专业化、规范化水平", []⟩
theorem rule_6a915530506b_9 (x : Record) :
    review check_6a915530506b_9 x = .missing ↔ gap check_6a915530506b_9 x :=
  missing_iff check_6a915530506b_9 x
example : tests check_6a915530506b_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第十七条（节选）　市、县（区）人民政府及其有关部门应当加强知识产权维权援助体系建设，鼓励市场主体设立知识产权保护维权互助机制。
并列两项任务
-/
def check_6a915530506b_17 : Rule := ⟨"市、县（区）人民政府及其有关部门", "加强知识产权维权援助体系建设", "鼓励市场主体设立知识产权保护维权互助机制", []⟩
theorem rule_6a915530506b_17 (x : Record) :
    review check_6a915530506b_17 x = .missing ↔ gap check_6a915530506b_17 x :=
  missing_iff check_6a915530506b_17 x
example : tests check_6a915530506b_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第十八条（节选）　市、县（区）人民政府及其有关部门应当加强对版权侵权违法行为的监管，制定适应网络环境和数字经济发展的版权保护机制。
并列两项任务
-/
def check_6a915530506b_18 : Rule := ⟨"市、县（区）人民政府及其有关部门", "加强对版权侵权违法行为的监管", "制定适应网络环境和数字经济发展的版权保护机制", []⟩
theorem rule_6a915530506b_18 (x : Record) :
    review check_6a915530506b_18 x = .missing ↔ gap check_6a915530506b_18 x :=
  missing_iff check_6a915530506b_18 x
example : tests check_6a915530506b_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第二十八条（节选）　市、县（区）人民政府应当推动建立市场主导、政府引导、社会参与、产学研用服相结合的创新机制，提升知识产权高质量创造能力，促进知识产权高效运用。
并列三项任务
-/
def check_6a915530506b_28 : Rule := ⟨"市、县（区）人民政府", "推动建立市场主导、政府引导、社会参与、产学研用服相结合的创新机制", "提升知识产权高质量创造能力", ["促进知识产权高效运用"]⟩
theorem rule_6a915530506b_28 (x : Record) :
    review check_6a915530506b_28 x = .missing ↔ gap check_6a915530506b_28 x :=
  missing_iff check_6a915530506b_28 x
example : tests check_6a915530506b_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第三十条（节选）　市、县（区）人民政府以及版权主管部门应当采取激励措施，鼓励和支持优秀作品创作、传播和交易，推进网络视听、数字出版等新兴领域的版权运用。
并列三项任务
-/
def check_6a915530506b_30 : Rule := ⟨"市、县（区）人民政府以及版权主管部门", "采取激励措施", "鼓励和支持优秀作品创作、传播和交易", ["推进网络视听、数字出版等新兴领域的版权运用"]⟩
theorem rule_6a915530506b_30 (x : Record) :
    review check_6a915530506b_30 x = .missing ↔ gap check_6a915530506b_30 x :=
  missing_iff check_6a915530506b_30 x
example : tests check_6a915530506b_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第三十三条（节选）　市、县（区）人民政府及其有关部门应当鼓励和支持植物新品种选育、种质资源保育和育种材料创制，支持育成品种、自育亲本、实质性派生品种和具有特异性状的育种材料等申请植物新品种权，促进植物新品种转化与推广。
并列三项任务
-/
def check_6a915530506b_33 : Rule := ⟨"市、县（区）人民政府及其有关部门", "鼓励和支持植物新品种选育、种质资源保育和育种材料创制", "支持育成品种、自育亲本、实质性派生品种和具有特异性状的育种材料等申请植物新品种权", ["促进植物新品种转化与推广"]⟩
theorem rule_6a915530506b_33 (x : Record) :
    review check_6a915530506b_33 x = .missing ↔ gap check_6a915530506b_33 x :=
  missing_iff check_6a915530506b_33 x
example : tests check_6a915530506b_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第三十五条（节选）　市、县（区）人民政府及其有关部门应当支持高等学校、科研院所建立专业化知识产权转移转化机构，健全专利筛选评价、供需对接、推广应用及跟踪服务机制，鼓励开展专利开放许可。
并列三项任务
-/
def check_6a915530506b_35 : Rule := ⟨"市、县（区）人民政府及其有关部门", "支持高等学校、科研院所建立专业化知识产权转移转化机构", "健全专利筛选评价、供需对接、推广应用及跟踪服务机制", ["鼓励开展专利开放许可"]⟩
theorem rule_6a915530506b_35 (x : Record) :
    review check_6a915530506b_35 x = .missing ↔ gap check_6a915530506b_35 x :=
  missing_iff check_6a915530506b_35 x
example : tests check_6a915530506b_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第三十八条（节选）　市、县（区）人民政府应当健全覆盖知识产权保护、创造、运用、管理和服务全链条的公共服务体系，优化公共服务网点布局，推进公共服务资源统筹配置和精准供给。
并列三项任务
-/
def check_6a915530506b_38 : Rule := ⟨"市、县（区）人民政府", "健全覆盖知识产权保护、创造、运用、管理和服务全链条的公共服务体系", "优化公共服务网点布局", ["推进公共服务资源统筹配置和精准供给"]⟩
theorem rule_6a915530506b_38 (x : Record) :
    review check_6a915530506b_38 x = .missing ↔ gap check_6a915530506b_38 x :=
  missing_iff check_6a915530506b_38 x
example : tests check_6a915530506b_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第四十一条（节选）　市、县（区）人民政府及其有关部门应当建立健全知识产权人才培养、引进和评价激励机制，健全人才引进相关奖励和便利政策，推动知识产权人才与本市重点产业、创新主体精准对接。
并列三项任务
-/
def check_6a915530506b_41 : Rule := ⟨"市、县（区）人民政府及其有关部门", "建立健全知识产权人才培养、引进和评价激励机制", "健全人才引进相关奖励和便利政策", ["推动知识产权人才与本市重点产业、创新主体精准对接"]⟩
theorem rule_6a915530506b_41 (x : Record) :
    review check_6a915530506b_41 x = .missing ↔ gap check_6a915530506b_41 x :=
  missing_iff check_6a915530506b_41 x
example : tests check_6a915530506b_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第四十二条（节选）　市、县（区）人民政府及其有关部门应当指导企业将核心技术成果通过专利布局与标准制定协同推进，支持知识产权权利人将具有自主知识产权的创新成果转化为标准。
并列两项任务
-/
def check_6a915530506b_42 : Rule := ⟨"市、县（区）人民政府及其有关部门", "指导企业将核心技术成果通过专利布局与标准制定协同推进", "支持知识产权权利人将具有自主知识产权的创新成果转化为标准", []⟩
theorem rule_6a915530506b_42 (x : Record) :
    review check_6a915530506b_42 x = .missing ↔ gap check_6a915530506b_42 x :=
  missing_iff check_6a915530506b_42 x
example : tests check_6a915530506b_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a9d47c527cd
原文节选
第八条（节选）　市、县（区）人民政府应当加强石刻传统工艺、技艺的保护、传承和发展，加快石刻保护管理紧缺人才以及领军人才的培养和引进，制定优惠政策鼓励优秀专业人才从事石刻保护工作。
并列三项任务
-/
def check_8d82ef973d90_8 : Rule := ⟨"市、县（区）人民政府", "加强石刻传统工艺、技艺的保护、传承和发展", "加快石刻保护管理紧缺人才以及领军人才的培养和引进", ["制定优惠政策鼓励优秀专业人才从事石刻保护工作"]⟩
theorem rule_8d82ef973d90_8 (x : Record) :
    review check_8d82ef973d90_8 x = .missing ↔ gap check_8d82ef973d90_8 x :=
  missing_iff check_8d82ef973d90_8 x
example : tests check_8d82ef973d90_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a9d47c527cd
原文节选
第十条（节选）　市、县（区）人民政府应当建立健全石刻保护志愿者制度，培训指导志愿者参与石刻保护工作，发挥石刻保护志愿者在石刻安全巡查、保护、宣传、讲解等活动中的作用。
并列三项任务
-/
def check_8d82ef973d90_10 : Rule := ⟨"市、县（区）人民政府", "建立健全石刻保护志愿者制度", "培训指导志愿者参与石刻保护工作", ["发挥石刻保护志愿者在石刻安全巡查、保护、宣传、讲解等活动中的作用"]⟩
theorem rule_8d82ef973d90_10 (x : Record) :
    review check_8d82ef973d90_10 x = .missing ↔ gap check_8d82ef973d90_10 x :=
  missing_iff check_8d82ef973d90_10 x
example : tests check_8d82ef973d90_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第七条（节选）　市、县（区）人民政府应当建立健全饮用水水源保护生态补偿机制，促进饮用水水源地和其他地区的协调发展。
并列两项任务
-/
def check_52b7c05a78a8_7 : Rule := ⟨"市、县（区）人民政府", "建立健全饮用水水源保护生态补偿机制", "促进饮用水水源地和其他地区的协调发展", []⟩
theorem rule_52b7c05a78a8_7 (x : Record) :
    review check_52b7c05a78a8_7 x = .missing ↔ gap check_52b7c05a78a8_7 x :=
  missing_iff check_52b7c05a78a8_7 x
example : tests check_52b7c05a78a8_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第八条（节选）　市、县（区）人民政府以及有关部门应当组织开展集中式饮用水水源保护宣传教育，引导公众积极参与保护工作。
并列两项任务
-/
def check_52b7c05a78a8_8 : Rule := ⟨"市、县（区）人民政府以及有关部门", "组织开展集中式饮用水水源保护宣传教育", "引导公众积极参与保护工作", []⟩
theorem rule_52b7c05a78a8_8 (x : Record) :
    review check_52b7c05a78a8_8 x = .missing ↔ gap check_52b7c05a78a8_8 x :=
  missing_iff check_52b7c05a78a8_8 x
example : tests check_52b7c05a78a8_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第二十五条（节选）　市、县（区）人民政府应当采取必要措施维护集中式饮用水水源的合理水位，改善饮用水水源水质，建立水质限期达标考核制度。
并列三项任务
-/
def check_52b7c05a78a8_25 : Rule := ⟨"市、县（区）人民政府", "采取必要措施维护集中式饮用水水源的合理水位", "改善饮用水水源水质", ["建立水质限期达标考核制度"]⟩
theorem rule_52b7c05a78a8_25 (x : Record) :
    review check_52b7c05a78a8_25 x = .missing ↔ gap check_52b7c05a78a8_25 x :=
  missing_iff check_52b7c05a78a8_25 x
example : tests check_52b7c05a78a8_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第二十七条（节选）　水行政、城乡建设等主管部门应当推进城乡供水一体化，提高集中式饮用水供应覆盖范围，建设主要饮用水水源联通工程，开展多水源联合调度，提高水体交换能力和水网自净能力。
并列五项任务
-/
def check_52b7c05a78a8_27 : Rule := ⟨"水行政、城乡建设等主管部门", "推进城乡供水一体化", "提高集中式饮用水供应覆盖范围", ["建设主要饮用水水源联通工程", "开展多水源联合调度", "提高水体交换能力和水网自净能力"]⟩
theorem rule_52b7c05a78a8_27 (x : Record) :
    review check_52b7c05a78a8_27 x = .missing ↔ gap check_52b7c05a78a8_27 x :=
  missing_iff check_52b7c05a78a8_27 x
example : tests check_52b7c05a78a8_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第三十九条（节选）　市、县（区）人民政府应当组织编制集中式饮用水水源安全保障规划，建立健全饮用水水源保护部门联动、重大事项会商机制。
并列两项任务
-/
def check_52b7c05a78a8_39 : Rule := ⟨"市、县（区）人民政府", "组织编制集中式饮用水水源安全保障规划", "建立健全饮用水水源保护部门联动、重大事项会商机制", []⟩
theorem rule_52b7c05a78a8_39 (x : Record) :
    review check_52b7c05a78a8_39 x = .missing ↔ gap check_52b7c05a78a8_39 x :=
  missing_iff check_52b7c05a78a8_39 x
example : tests check_52b7c05a78a8_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第四十条（节选）　市、县（区）人民政府应当制定集中式饮用水水源保护目标和年度计划，落实集中式饮用水水源保护目标责任制和考核评价制度。
并列两项任务
-/
def check_52b7c05a78a8_40 : Rule := ⟨"市、县（区）人民政府", "制定集中式饮用水水源保护目标和年度计划", "落实集中式饮用水水源保护目标责任制和考核评价制度", []⟩
theorem rule_52b7c05a78a8_40 (x : Record) :
    review check_52b7c05a78a8_40 x = .missing ↔ gap check_52b7c05a78a8_40 x :=
  missing_iff check_52b7c05a78a8_40 x
example : tests check_52b7c05a78a8_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
