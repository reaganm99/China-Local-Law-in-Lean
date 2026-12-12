import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第三十八条（节选）　市、区县（自治县）人民政府应当支持开发区管理机构和企业加大基础和应用研究投入，构建专业化的科技成果转移转化平台，加强关键共性技术、前沿引领技术、现代工程技术、颠覆性技术联合攻关和产业化应用，推动技术创新、标准化、知识产权和产业化深度融合。
并列四项任务
-/
def check_319d75fe0530_38 : Rule := ⟨"市、区县（自治县）人民政府", "支持开发区管理机构和企业加大基础和应用研究投入", "构建专业化的科技成果转移转化平台", ["加强关键共性技术、前沿引领技术、现代工程技术、颠覆性技术联合攻关和产业化应用", "推动技术创新、标准化、知识产权和产业化深度融合"]⟩
theorem rule_319d75fe0530_38 (x : Record) :
    review check_319d75fe0530_38 x = .missing ↔ gap check_319d75fe0530_38 x :=
  missing_iff check_319d75fe0530_38 x
example : tests check_319d75fe0530_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第三十九条（节选）　市、区县（自治县）人民政府以及开发区管理机构应当建立畅通有效的政企沟通机制，完善招商项目跟踪服务机制，加强招商引资协议履约监管、动态评估，保障招商项目落地。
并列四项任务
-/
def check_319d75fe0530_39 : Rule := ⟨"市、区县（自治县）人民政府以及开发区管理机构", "建立畅通有效的政企沟通机制", "完善招商项目跟踪服务机制", ["加强招商引资协议履约监管、动态评估", "保障招商项目落地"]⟩
theorem rule_319d75fe0530_39 (x : Record) :
    review check_319d75fe0530_39 x = .missing ↔ gap check_319d75fe0530_39 x :=
  missing_iff check_319d75fe0530_39 x
example : tests check_319d75fe0530_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第四十四条（节选）　市、区县（自治县）人民政府以及开发区管理机构应当推动开发区管理和服务数字化、智能化、便利化，优化开发区政务服务流程，完善数字政务平台和管理机制，提高办事效率和服务水平。
并列四项任务
-/
def check_319d75fe0530_44 : Rule := ⟨"市、区县（自治县）人民政府以及开发区管理机构", "推动开发区管理和服务数字化、智能化、便利化", "优化开发区政务服务流程", ["完善数字政务平台和管理机制", "提高办事效率和服务水平"]⟩
theorem rule_319d75fe0530_44 (x : Record) :
    review check_319d75fe0530_44 x = .missing ↔ gap check_319d75fe0530_44 x :=
  missing_iff check_319d75fe0530_44 x
example : tests check_319d75fe0530_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第四十五条（节选）　市、区县（自治县）人民政府应当完善开发区要素保障机制，加大开发区内企业用地、用电、用水、用气、物流、劳动力、资本、技术、数据等要素的保障力度。
并列两项任务
-/
def check_319d75fe0530_45 : Rule := ⟨"市、区县（自治县）人民政府", "完善开发区要素保障机制", "加大开发区内企业用地、用电、用水、用气、物流、劳动力、资本、技术、数据等要素的保障力度", []⟩
theorem rule_319d75fe0530_45 (x : Record) :
    review check_319d75fe0530_45 x = .missing ↔ gap check_319d75fe0530_45 x :=
  missing_iff check_319d75fe0530_45 x
example : tests check_319d75fe0530_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第四十七条（节选）　市、区县（自治县）人民政府以及开发区管理机构应当创新人才培养引进模式，健全人才政策和服务保障体系，建立一站式人才服务平台，构建与开发区高质量发展相适应的专业化人才队伍体系。
并列四项任务
-/
def check_319d75fe0530_47 : Rule := ⟨"市、区县（自治县）人民政府以及开发区管理机构", "创新人才培养引进模式", "健全人才政策和服务保障体系", ["建立一站式人才服务平台", "构建与开发区高质量发展相适应的专业化人才队伍体系"]⟩
theorem rule_319d75fe0530_47 (x : Record) :
    review check_319d75fe0530_47 x = .missing ↔ gap check_319d75fe0530_47 x :=
  missing_iff check_319d75fe0530_47 x
example : tests check_319d75fe0530_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第四十九条（节选）　市、区县（自治县）人民政府以及开发区管理机构应当建立完善知识产权创造、运用、保护、管理等全链式服务体系，依法保护自然人、法人和非法人组织的知识产权。
并列两项任务
-/
def check_319d75fe0530_49 : Rule := ⟨"市、区县（自治县）人民政府以及开发区管理机构", "建立完善知识产权创造、运用、保护、管理等全链式服务体系", "依法保护自然人、法人和非法人组织的知识产权", []⟩
theorem rule_319d75fe0530_49 (x : Record) :
    review check_319d75fe0530_49 x = .missing ↔ gap check_319d75fe0530_49 x :=
  missing_iff check_319d75fe0530_49 x
example : tests check_319d75fe0530_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第三十二条（节选）　市发展改革部门应当建立评标专家选拔、聘任、培训、评价、考核、退出等制度，加强对综合评标专家库和评标专家的管理。
并列两项任务
-/
def check_52e643524797_32 : Rule := ⟨"市发展改革部门", "建立评标专家选拔、聘任、培训、评价、考核、退出等制度", "加强对综合评标专家库和评标专家的管理", []⟩
theorem rule_52e643524797_32 (x : Record) :
    review check_52e643524797_32 x = .missing ↔ gap check_52e643524797_32 x :=
  missing_iff check_52e643524797_32 x
example : tests check_52e643524797_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第七十一条（节选）　市、区县（自治县）人民政府应当推动招标投标全流程数字化监管，建立开放协同的监管网络，运用非现场、物联感知等方式，强化对投标文件内容相似度异常、投标保证金资金流向异常、合同履约滞后等信息监测预警。
并列四项任务
-/
def check_52e643524797_71 : Rule := ⟨"市、区县（自治县）人民政府", "推动招标投标全流程数字化监管", "建立开放协同的监管网络", ["运用非现场、物联感知等方式", "强化对投标文件内容相似度异常、投标保证金资金流向异常、合同履约滞后等信息监测预警"]⟩
theorem rule_52e643524797_71 (x : Record) :
    review check_52e643524797_71 x = .missing ↔ gap check_52e643524797_71 x :=
  missing_iff check_52e643524797_71 x
example : tests check_52e643524797_71 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff47068af51fc
原文节选
第十二条（节选）　市、区县（自治县）人民政府及其有关部门应当构建以创新价值、产业贡献、市场实效为导向的科研评价体系，支持高等学校、科研机构按照有关规定扩大经费使用、内设机构设置、绩效考核、薪酬分配、职称评定、人员聘用、科技成果转化与收益分配等方面的自主权。
并列两项任务
-/
def check_502b691b0830_12 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门", "构建以创新价值、产业贡献、市场实效为导向的科研评价体系", "支持高等学校、科研机构按照有关规定扩大经费使用、内设机构设置、绩效考核、薪酬分配、职称评定、人员聘用、科技成果转化与收益分配等方面的自主权", []⟩
theorem rule_502b691b0830_12 (x : Record) :
    review check_502b691b0830_12 x = .missing ↔ gap check_502b691b0830_12 x :=
  missing_iff check_502b691b0830_12 x
example : tests check_502b691b0830_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff47068af51fc
原文节选
第十七条（节选）　市、区县（自治县）人民政府及其有关部门应当完善科技人才引进政策，加强战略科技人才、科技领军人才、青年科技人才、拔尖创新人才、重点领域急需紧缺人才和高水平科技创新团队引进，支持取得永久居留资格的外籍科学家在渝申报承担国家科技计划项目、担任新型研发机构法定代表人。
并列三项任务
-/
def check_502b691b0830_17 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门", "完善科技人才引进政策", "加强战略科技人才、科技领军人才、青年科技人才、拔尖创新人才、重点领域急需紧缺人才和高水平科技创新团队引进", ["支持取得永久居留资格的外籍科学家在渝申报承担国家科技计划项目、担任新型研发机构法定代表人"]⟩
theorem rule_502b691b0830_17 (x : Record) :
    review check_502b691b0830_17 x = .missing ↔ gap check_502b691b0830_17 x :=
  missing_iff check_502b691b0830_17 x
example : tests check_502b691b0830_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff47068af51fc
原文节选
第二十一条（节选）　市、区县（自治县）人民政府及其有关部门应当完善知识产权综合管理机制，引导各类创新主体加强科技成果知识产权确权、保护、管理和运营；
并列两项任务
-/
def check_502b691b0830_21 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门", "完善知识产权综合管理机制", "引导各类创新主体加强科技成果知识产权确权、保护、管理和运营", []⟩
theorem rule_502b691b0830_21 (x : Record) :
    review check_502b691b0830_21 x = .missing ↔ gap check_502b691b0830_21 x :=
  missing_iff check_502b691b0830_21 x
example : tests check_502b691b0830_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff47068af51fc
原文节选
第二十二条（节选）　市、区县（自治县）人民政府应当建立健全科技安全风险监测预警工作机制，加强科技安全治理，强化产业链、供应链、关键技术、关键信息基础设施的安全保障；
并列三项任务
-/
def check_502b691b0830_22 : Rule := ⟨"市、区县（自治县）人民政府", "建立健全科技安全风险监测预警工作机制", "加强科技安全治理", ["强化产业链、供应链、关键技术、关键信息基础设施的安全保障"]⟩
theorem rule_502b691b0830_22 (x : Record) :
    review check_502b691b0830_22 x = .missing ↔ gap check_502b691b0830_22 x :=
  missing_iff check_502b691b0830_22 x
example : tests check_502b691b0830_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第十条（节选）　市、区县（自治县）人民政府应当加快完善信息网络基础设施，支持新一代移动通信网络和高速固定宽带网络部署，推进空天信息基础设施建设，优化城乡信息网络基础设施布局。
并列四项任务
-/
def check_99ba332f51f2_10 : Rule := ⟨"市、区县（自治县）人民政府", "加快完善信息网络基础设施", "支持新一代移动通信网络和高速固定宽带网络部署", ["推进空天信息基础设施建设", "优化城乡信息网络基础设施布局"]⟩
theorem rule_99ba332f51f2_10 (x : Record) :
    review check_99ba332f51f2_10 x = .missing ↔ gap check_99ba332f51f2_10 x :=
  missing_iff check_99ba332f51f2_10 x
example : tests check_99ba332f51f2_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第十二条（节选）　发展改革、经济信息、大数据发展、网信等部门应当推进人工智能、区块链、量子计算等新技术基础设施建设，支持建设底层技术平台、算法及模型平台、开源社区等共性平台，建立健全新技术能力支撑体系。
并列三项任务
-/
def check_99ba332f51f2_12 : Rule := ⟨"发展改革、经济信息、大数据发展、网信等部门", "推进人工智能、区块链、量子计算等新技术基础设施建设", "支持建设底层技术平台、算法及模型平台、开源社区等共性平台", ["建立健全新技术能力支撑体系"]⟩
theorem rule_99ba332f51f2_12 (x : Record) :
    review check_99ba332f51f2_12 x = .missing ↔ gap check_99ba332f51f2_12 x :=
  missing_iff check_99ba332f51f2_12 x
example : tests check_99ba332f51f2_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第十三条（节选）　市、区县（自治县）人民政府及有关部门应当支持物联网、车联网、工业互联网等融合基础设施建设，推动交通、能源、市政、水利、住房城乡建设、文化旅游、生态环保、应急管理等领域的传统基础设施数字化、智能化升级改造。
并列两项任务
-/
def check_99ba332f51f2_13 : Rule := ⟨"市、区县（自治县）人民政府及有关部门", "支持物联网、车联网、工业互联网等融合基础设施建设", "推动交通、能源、市政、水利、住房城乡建设、文化旅游、生态环保、应急管理等领域的传统基础设施数字化、智能化升级改造", []⟩
theorem rule_99ba332f51f2_13 (x : Record) :
    review check_99ba332f51f2_13 x = .missing ↔ gap check_99ba332f51f2_13 x :=
  missing_iff check_99ba332f51f2_13 x
example : tests check_99ba332f51f2_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第十六条（节选）　市、区县（自治县）人民政府及有关部门应当推动人工智能跨领域、跨行业技术协同创新，加强人工智能数据资源库、模型库、算法库和开放平台建设，构建人工智能应用场景，促进新一代智能终端和智能体加快推广，培育人工智能软件开发、人工智能设备制造、人工智能系统服务以及智能芯片、智能算力、具身智能等产业。
并列五项任务
-/
def check_99ba332f51f2_16 : Rule := ⟨"市、区县（自治县）人民政府及有关部门", "推动人工智能跨领域、跨行业技术协同创新", "加强人工智能数据资源库、模型库、算法库和开放平台建设", ["构建人工智能应用场景", "促进新一代智能终端和智能体加快推广", "培育人工智能软件开发、人工智能设备制造、人工智能系统服务以及智能芯片、智能算力、具身智能等产业"]⟩
theorem rule_99ba332f51f2_16 (x : Record) :
    review check_99ba332f51f2_16 x = .missing ↔ gap check_99ba332f51f2_16 x :=
  missing_iff check_99ba332f51f2_16 x
example : tests check_99ba332f51f2_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第二十一条（节选）　市、区县（自治县）人民政府及有关部门应当引导和支持数字经济领域的领军企业、高新技术企业、科技型中小企业以及专精特新中小企业发展，培育数字经济创新型企业。
并列两项任务
-/
def check_99ba332f51f2_21 : Rule := ⟨"市、区县（自治县）人民政府及有关部门", "引导和支持数字经济领域的领军企业、高新技术企业、科技型中小企业以及专精特新中小企业发展", "培育数字经济创新型企业", []⟩
theorem rule_99ba332f51f2_21 (x : Record) :
    review check_99ba332f51f2_21 x = .missing ↔ gap check_99ba332f51f2_21 x :=
  missing_iff check_99ba332f51f2_21 x
example : tests check_99ba332f51f2_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第二十六条（节选）　发展改革、经济信息、能源等部门应当推动智慧能源发展，支持运用数字技术促进电力生产、油气开发等领域的清洁低碳转型，加强新型电力系统建设，促进能源消费节能提效，培育数字能源新业态新模式。
并列五项任务
-/
def check_99ba332f51f2_26 : Rule := ⟨"发展改革、经济信息、能源等部门", "推动智慧能源发展", "支持运用数字技术促进电力生产、油气开发等领域的清洁低碳转型", ["加强新型电力系统建设", "促进能源消费节能提效", "培育数字能源新业态新模式"]⟩
theorem rule_99ba332f51f2_26 (x : Record) :
    review check_99ba332f51f2_26 x = .missing ↔ gap check_99ba332f51f2_26 x :=
  missing_iff check_99ba332f51f2_26 x
example : tests check_99ba332f51f2_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第二十八条（节选）　交通运输、口岸物流等部门应当推动智慧物流发展，加快智慧公路、智慧港口、智慧物流枢纽、智慧物流园区等新型设施建设，推广应用无人车、无人机等装备和仓配运智能一体化、数字孪生等技术。
并列三项任务
-/
def check_99ba332f51f2_28 : Rule := ⟨"交通运输、口岸物流等部门", "推动智慧物流发展", "加快智慧公路、智慧港口、智慧物流枢纽、智慧物流园区等新型设施建设", ["推广应用无人车、无人机等装备和仓配运智能一体化、数字孪生等技术"]⟩
theorem rule_99ba332f51f2_28 (x : Record) :
    review check_99ba332f51f2_28 x = .missing ↔ gap check_99ba332f51f2_28 x :=
  missing_iff check_99ba332f51f2_28 x
example : tests check_99ba332f51f2_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第四十条（节选）　市、区县（自治县）人民政府及有关部门应当统筹发展和安全，优化营商环境，加强土地、能源、资金、人才等方面支持和保障，完善政府监管、平台自治、行业自律、公众参与的多元共治体系，促进数字经济健康有序发展。
并列五项任务
-/
def check_99ba332f51f2_40 : Rule := ⟨"市、区县（自治县）人民政府及有关部门", "统筹发展和安全", "优化营商环境", ["加强土地、能源、资金、人才等方面支持和保障", "完善政府监管、平台自治、行业自律、公众参与的多元共治体系", "促进数字经济健康有序发展"]⟩
theorem rule_99ba332f51f2_40 (x : Record) :
    review check_99ba332f51f2_40 x = .missing ↔ gap check_99ba332f51f2_40 x :=
  missing_iff check_99ba332f51f2_40 x
example : tests check_99ba332f51f2_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第四十二条（节选）　市、区县（自治县）人民政府及有关部门应当统筹运用各类资金、基金，支持数字基础设施建设、数字经济关键核心技术攻关、重大创新平台和公共技术平台建设、产业载体建设、应用示范和产业化发展等。
并列两项任务
-/
def check_99ba332f51f2_42 : Rule := ⟨"市、区县（自治县）人民政府及有关部门", "统筹运用各类资金、基金", "支持数字基础设施建设、数字经济关键核心技术攻关、重大创新平台和公共技术平台建设、产业载体建设、应用示范和产业化发展等", []⟩
theorem rule_99ba332f51f2_42 (x : Record) :
    review check_99ba332f51f2_42 x = .missing ↔ gap check_99ba332f51f2_42 x :=
  missing_iff check_99ba332f51f2_42 x
example : tests check_99ba332f51f2_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第四十七条（节选）　市、区县（自治县）人民政府及有关部门应当运用数字技术构建新型监管机制，推动跨领域、跨区域、跨层级协同监管，加强市场准入、公平竞争、网络安全等方面监管信息归集共享和有效利用。
并列三项任务
-/
def check_99ba332f51f2_47 : Rule := ⟨"市、区县（自治县）人民政府及有关部门", "运用数字技术构建新型监管机制", "推动跨领域、跨区域、跨层级协同监管", ["加强市场准入、公平竞争、网络安全等方面监管信息归集共享和有效利用"]⟩
theorem rule_99ba332f51f2_47 (x : Record) :
    review check_99ba332f51f2_47 x = .missing ↔ gap check_99ba332f51f2_47 x :=
  missing_iff check_99ba332f51f2_47 x
example : tests check_99ba332f51f2_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第三十七条（节选）　行业主管部门应当制定本行业、本领域数据安全应急预案，定期开展应急演练。
并列两项任务
-/
def check_6bd4072b5580_37 : Rule := ⟨"行业主管部门", "制定本行业、本领域数据安全应急预案", "定期开展应急演练", []⟩
theorem rule_6bd4072b5580_37 (x : Record) :
    review check_6bd4072b5580_37 x = .missing ↔ gap check_6bd4072b5580_37 x :=
  missing_iff check_6bd4072b5580_37 x
example : tests check_6bd4072b5580_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第四十四条（节选）　发展改革部门应当加强和规范社会信用信息管理，推动社会信用体系建设。
并列两项任务
-/
def check_5d1e7e210deb_44 : Rule := ⟨"发展改革部门", "加强和规范社会信用信息管理", "推动社会信用体系建设", []⟩
theorem rule_5d1e7e210deb_44 (x : Record) :
    review check_5d1e7e210deb_44 x = .missing ↔ gap check_5d1e7e210deb_44 x :=
  missing_iff check_5d1e7e210deb_44 x
example : tests check_5d1e7e210deb_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第四十五条（节选）　卫生健康主管部门应当开展爱国卫生运动，完善公共卫生设施，普及健康知识；
并列三项任务
-/
def check_5d1e7e210deb_45 : Rule := ⟨"卫生健康主管部门", "开展爱国卫生运动", "完善公共卫生设施", ["普及健康知识"]⟩
theorem rule_5d1e7e210deb_45 (x : Record) :
    review check_5d1e7e210deb_45 x = .missing ↔ gap check_5d1e7e210deb_45 x :=
  missing_iff check_5d1e7e210deb_45 x
example : tests check_5d1e7e210deb_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第四十六条（节选）　科学技术主管部门、科学技术协会等单位应当组织开展全民科学素质提升活动，普及科学知识，引导公众崇尚科学文明、反对愚昧迷信。
并列三项任务
-/
def check_5d1e7e210deb_46 : Rule := ⟨"科学技术主管部门、科学技术协会等单位", "组织开展全民科学素质提升活动", "普及科学知识", ["引导公众崇尚科学文明、反对愚昧迷信"]⟩
theorem rule_5d1e7e210deb_46 (x : Record) :
    review check_5d1e7e210deb_46 x = .missing ↔ gap check_5d1e7e210deb_46 x :=
  missing_iff check_5d1e7e210deb_46 x
example : tests check_5d1e7e210deb_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第四十七条（节选）　文化主管部门应当加强公共图书馆、学校图书馆、社区图书室、农村书屋等全民阅读设施建设，组织开展全民阅读活动，促进提升文明素养。
并列三项任务
-/
def check_5d1e7e210deb_47 : Rule := ⟨"文化主管部门", "加强公共图书馆、学校图书馆、社区图书室、农村书屋等全民阅读设施建设", "组织开展全民阅读活动", ["促进提升文明素养"]⟩
theorem rule_5d1e7e210deb_47 (x : Record) :
    review check_5d1e7e210deb_47 x = .missing ↔ gap check_5d1e7e210deb_47 x :=
  missing_iff check_5d1e7e210deb_47 x
example : tests check_5d1e7e210deb_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第五十一条（节选）　市、区县（自治县）精神文明建设委员会办事机构应当设立公开监督电话，接受公众的监督。
并列两项任务
-/
def check_5d1e7e210deb_51 : Rule := ⟨"市、区县（自治县）精神文明建设委员会办事机构", "设立公开监督电话", "接受公众的监督", []⟩
theorem rule_5d1e7e210deb_51 (x : Record) :
    review check_5d1e7e210deb_51 x = .missing ↔ gap check_5d1e7e210deb_51 x :=
  missing_iff check_5d1e7e210deb_51 x
example : tests check_5d1e7e210deb_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第十条（节选）　市、区县（自治县）人民政府应当引导金融机构创新发展符合旅游业特点的信贷产品和模式，加大旅游业信贷支持力度。
并列两项任务
-/
def check_f9de6045d20c_10 : Rule := ⟨"市、区县（自治县）人民政府", "引导金融机构创新发展符合旅游业特点的信贷产品和模式", "加大旅游业信贷支持力度", []⟩
theorem rule_f9de6045d20c_10 (x : Record) :
    review check_f9de6045d20c_10 x = .missing ↔ gap check_f9de6045d20c_10 x :=
  missing_iff check_f9de6045d20c_10 x
example : tests check_f9de6045d20c_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第十四条（节选）　旅游主管部门和有关部门应当加强对旅游经营者和从业人员职业素养培训，组织开展旅游服务规范、标准、技能的培训，提高旅游服务质量。
并列三项任务
-/
def check_f9de6045d20c_14 : Rule := ⟨"旅游主管部门和有关部门", "加强对旅游经营者和从业人员职业素养培训", "组织开展旅游服务规范、标准、技能的培训", ["提高旅游服务质量"]⟩
theorem rule_f9de6045d20c_14 (x : Record) :
    review check_f9de6045d20c_14 x = .missing ↔ gap check_f9de6045d20c_14 x :=
  missing_iff check_f9de6045d20c_14 x
example : tests check_f9de6045d20c_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第十条（节选）　市、区县（自治县）人民政府应当建立健全智能网联汽车市场主体培育体系，完善相关政策支持，引导资本、技术、人才等要素集聚，推动整车、零部件等产业链相关企业融通发展，构建开放协同、健康有序的产业发展生态。
并列五项任务
-/
def check_9b47cd5a9146_10 : Rule := ⟨"市、区县（自治县）人民政府", "建立健全智能网联汽车市场主体培育体系", "完善相关政策支持", ["引导资本、技术、人才等要素集聚", "推动整车、零部件等产业链相关企业融通发展", "构建开放协同、健康有序的产业发展生态"]⟩
theorem rule_9b47cd5a9146_10 (x : Record) :
    review check_9b47cd5a9146_10 x = .missing ↔ gap check_9b47cd5a9146_10 x :=
  missing_iff check_9b47cd5a9146_10 x
example : tests check_9b47cd5a9146_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第十二条（节选）　市、区县（自治县）人民政府应当支持智能网联汽车封闭测试场、检验检测平台建设，提升智能网联汽车整车及关键零部件、车规级芯片等测试评价与检测认证能力，完善智能网联汽车测试评价体系。
并列三项任务
-/
def check_9b47cd5a9146_12 : Rule := ⟨"市、区县（自治县）人民政府", "支持智能网联汽车封闭测试场、检验检测平台建设", "提升智能网联汽车整车及关键零部件、车规级芯片等测试评价与检测认证能力", ["完善智能网联汽车测试评价体系"]⟩
theorem rule_9b47cd5a9146_12 (x : Record) :
    review check_9b47cd5a9146_12 x = .missing ↔ gap check_9b47cd5a9146_12 x :=
  missing_iff check_9b47cd5a9146_12 x
example : tests check_9b47cd5a9146_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第四十三条（节选）　市、区县（自治县）人民政府应当加强智能网联汽车领域知识产权保护，支持企业开展品牌建设、知识产权快速维权等活动，建立健全企业知识产权侵权风险防范机制。
并列三项任务
-/
def check_9b47cd5a9146_43 : Rule := ⟨"市、区县（自治县）人民政府", "加强智能网联汽车领域知识产权保护", "支持企业开展品牌建设、知识产权快速维权等活动", ["建立健全企业知识产权侵权风险防范机制"]⟩
theorem rule_9b47cd5a9146_43 (x : Record) :
    review check_9b47cd5a9146_43 x = .missing ↔ gap check_9b47cd5a9146_43 x :=
  missing_iff check_9b47cd5a9146_43 x
example : tests check_9b47cd5a9146_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第七条（节选）　市、区县（自治县）城乡规划主管部门、城乡建设主管部门应当制定村镇规划、建设和管理的技术标准和规范，提供技术指导和服务。
并列两项任务
-/
def check_1130839cb8ba_7 : Rule := ⟨"市、区县（自治县）城乡规划主管部门、城乡建设主管部门", "制定村镇规划、建设和管理的技术标准和规范", "提供技术指导和服务", []⟩
theorem rule_1130839cb8ba_7 (x : Record) :
    review check_1130839cb8ba_7 x = .missing ↔ gap check_1130839cb8ba_7 x :=
  missing_iff check_1130839cb8ba_7 x
example : tests check_1130839cb8ba_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第三十二条（节选）　区县（自治县）人民政府应当加强资金监管，保障资金使用效果。
并列两项任务
-/
def check_1130839cb8ba_32 : Rule := ⟨"区县（自治县）人民政府", "加强资金监管", "保障资金使用效果", []⟩
theorem rule_1130839cb8ba_32 (x : Record) :
    review check_1130839cb8ba_32 x = .missing ↔ gap check_1130839cb8ba_32 x :=
  missing_iff check_1130839cb8ba_32 x
example : tests check_1130839cb8ba_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第二十七条（节选）　市、区县（自治县）人民政府应当支持开展国家级、市级标准化试点示范工作，促进标准实施，推动全社会运用标准化方式组织生产、经营、管理和服务。
并列三项任务
-/
def check_3439c55e06f6_27 : Rule := ⟨"市、区县（自治县）人民政府", "支持开展国家级、市级标准化试点示范工作", "促进标准实施", ["推动全社会运用标准化方式组织生产、经营、管理和服务"]⟩
theorem rule_3439c55e06f6_27 (x : Record) :
    review check_3439c55e06f6_27 x = .missing ↔ gap check_3439c55e06f6_27 x :=
  missing_iff check_3439c55e06f6_27 x
example : tests check_3439c55e06f6_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第三十六条（节选）　市、区县（自治县）人民政府应当加强对标准化服务业的培育，引导企业、社会团体、教育机构、科研机构、个人等参与标准化服务，推进标准化服务业与相关产业融合发展。
并列三项任务
-/
def check_3439c55e06f6_36 : Rule := ⟨"市、区县（自治县）人民政府", "加强对标准化服务业的培育", "引导企业、社会团体、教育机构、科研机构、个人等参与标准化服务", ["推进标准化服务业与相关产业融合发展"]⟩
theorem rule_3439c55e06f6_36 (x : Record) :
    review check_3439c55e06f6_36 x = .missing ↔ gap check_3439c55e06f6_36 x :=
  missing_iff check_3439c55e06f6_36 x
example : tests check_3439c55e06f6_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第十四条（节选）　机关、团体、企业事业单位和其他组织应当做好档案保管工作，制定档案安全应急预案，提高档案安全应急处置能力；
并列三项任务
-/
def check_c2fc4ef72123_14 : Rule := ⟨"机关、团体、企业事业单位和其他组织", "做好档案保管工作", "制定档案安全应急预案", ["提高档案安全应急处置能力"]⟩
theorem rule_c2fc4ef72123_14 (x : Record) :
    review check_c2fc4ef72123_14 x = .missing ↔ gap check_c2fc4ef72123_14 x :=
  missing_iff check_c2fc4ef72123_14 x
example : tests check_c2fc4ef72123_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第二十八条（节选）　档案主管部门应当加强统筹协调，强化红色档案保护和开发利用，发挥红色档案在传承红色基因、赓续红色血脉中的重要作用。
并列三项任务
-/
def check_c2fc4ef72123_28 : Rule := ⟨"档案主管部门", "加强统筹协调", "强化红色档案保护和开发利用", ["发挥红色档案在传承红色基因、赓续红色血脉中的重要作用"]⟩
theorem rule_c2fc4ef72123_28 (x : Record) :
    review check_c2fc4ef72123_28 x = .missing ↔ gap check_c2fc4ef72123_28 x :=
  missing_iff check_c2fc4ef72123_28 x
example : tests check_c2fc4ef72123_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第三十九条（节选）　市档案主管部门应当加强统筹协调，推动全市档案数字资源归集汇总。
并列两项任务
-/
def check_c2fc4ef72123_39 : Rule := ⟨"市档案主管部门", "加强统筹协调", "推动全市档案数字资源归集汇总", []⟩
theorem rule_c2fc4ef72123_39 (x : Record) :
    review check_c2fc4ef72123_39 x = .missing ↔ gap check_c2fc4ef72123_39 x :=
  missing_iff check_c2fc4ef72123_39 x
example : tests check_c2fc4ef72123_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第四十条（节选）　市档案主管部门应当推动建立全市档案数字资源共享利用平台，促进档案数字资源跨区域、跨层级、跨部门共享利用。
并列两项任务
-/
def check_c2fc4ef72123_40 : Rule := ⟨"市档案主管部门", "推动建立全市档案数字资源共享利用平台", "促进档案数字资源跨区域、跨层级、跨部门共享利用", []⟩
theorem rule_c2fc4ef72123_40 (x : Record) :
    review check_c2fc4ef72123_40 x = .missing ↔ gap check_c2fc4ef72123_40 x :=
  missing_iff check_c2fc4ef72123_40 x
example : tests check_c2fc4ef72123_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第二十九条（节选）　文化广播、体育主管部门和残疾人组织应当组织和扶持残疾人开展群众性文化、体育活动，组织残疾人文艺演出和残疾人体育运动会。
并列两项任务
-/
def check_f2bf49c1e2d0_29 : Rule := ⟨"文化广播、体育主管部门和残疾人组织", "组织和扶持残疾人开展群众性文化、体育活动", "组织残疾人文艺演出和残疾人体育运动会", []⟩
theorem rule_f2bf49c1e2d0_29 (x : Record) :
    review check_f2bf49c1e2d0_29 x = .missing ↔ gap check_f2bf49c1e2d0_29 x :=
  missing_iff check_f2bf49c1e2d0_29 x
example : tests check_f2bf49c1e2d0_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第四十七条（节选）　市、区县（自治县）人民政府应当加强对规划、用地、资金、科技、人才以及配套基础设施的保障，协调民用航空管理部门及有关单位，促进本行政区域内民用机场建设、运营和航空产业发展。
并列三项任务
-/
def check_aeaff8dfa986_47 : Rule := ⟨"市、区县（自治县）人民政府", "加强对规划、用地、资金、科技、人才以及配套基础设施的保障", "协调民用航空管理部门及有关单位", ["促进本行政区域内民用机场建设、运营和航空产业发展"]⟩
theorem rule_aeaff8dfa986_47 (x : Record) :
    review check_aeaff8dfa986_47 x = .missing ↔ gap check_aeaff8dfa986_47 x :=
  missing_iff check_aeaff8dfa986_47 x
example : tests check_aeaff8dfa986_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第二十二条（节选）　市、区县（自治县）人民政府应当推动构建完善民营经济组织融资风险的市场化分担机制，支持政府性融资担保机构合理厘定担保费率，优化代偿流程，提高业务办理效率。
并列四项任务
-/
def check_b9136bcbbbc2_22 : Rule := ⟨"市、区县（自治县）人民政府", "推动构建完善民营经济组织融资风险的市场化分担机制", "支持政府性融资担保机构合理厘定担保费率", ["优化代偿流程", "提高业务办理效率"]⟩
theorem rule_b9136bcbbbc2_22 (x : Record) :
    review check_b9136bcbbbc2_22 x = .missing ↔ gap check_b9136bcbbbc2_22 x :=
  missing_iff check_b9136bcbbbc2_22 x
example : tests check_b9136bcbbbc2_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第三十三条（节选）　市、区县（自治县）人民政府及其有关部门应当建立完善数字化转型与智能化升级服务体系，促进民营经济组织数智化转型。
并列两项任务
-/
def check_b9136bcbbbc2_33 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门", "建立完善数字化转型与智能化升级服务体系", "促进民营经济组织数智化转型", []⟩
theorem rule_b9136bcbbbc2_33 (x : Record) :
    review check_b9136bcbbbc2_33 x = .missing ↔ gap check_b9136bcbbbc2_33 x :=
  missing_iff check_b9136bcbbbc2_33 x
example : tests check_b9136bcbbbc2_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第三十六条（节选）　市、区县（自治县）人民政府及其有关部门应当引导民营经济组织向专业化、精细化、特色化、创新型发展，培育专注于细分市场、聚焦主业、创新能力强、成长性好的民营经济组织。
并列两项任务
-/
def check_b9136bcbbbc2_36 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门", "引导民营经济组织向专业化、精细化、特色化、创新型发展", "培育专注于细分市场、聚焦主业、创新能力强、成长性好的民营经济组织", []⟩
theorem rule_b9136bcbbbc2_36 (x : Record) :
    review check_b9136bcbbbc2_36 x = .missing ↔ gap check_b9136bcbbbc2_36 x :=
  missing_iff check_b9136bcbbbc2_36 x
example : tests check_b9136bcbbbc2_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第四十八条（节选）　商务、发展改革、司法行政、地方金融、口岸物流等部门应当加强对民营经济组织在境外投资、开拓国际市场等方面的指导，完善涉外法律、金融、物流等海外综合服务体系，维护民营经济组织及其经营者海外合法权益。
并列三项任务
-/
def check_b9136bcbbbc2_48 : Rule := ⟨"商务、发展改革、司法行政、地方金融、口岸物流等部门", "加强对民营经济组织在境外投资、开拓国际市场等方面的指导", "完善涉外法律、金融、物流等海外综合服务体系", ["维护民营经济组织及其经营者海外合法权益"]⟩
theorem rule_b9136bcbbbc2_48 (x : Record) :
    review check_b9136bcbbbc2_48 x = .missing ↔ gap check_b9136bcbbbc2_48 x :=
  missing_iff check_b9136bcbbbc2_48 x
example : tests check_b9136bcbbbc2_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb76ff3b109a
原文节选
第十条（节选）　各级气象主管部门应当推广先进的气象科学技术，提高气象预报和灾害性天气警报的准确率。
并列两项任务
-/
def check_bedca01ab4e9_10 : Rule := ⟨"各级气象主管部门", "推广先进的气象科学技术", "提高气象预报和灾害性天气警报的准确率", []⟩
theorem rule_bedca01ab4e9_10 (x : Record) :
    review check_bedca01ab4e9_10 x = .missing ↔ gap check_bedca01ab4e9_10 x :=
  missing_iff check_bedca01ab4e9_10 x
example : tests check_bedca01ab4e9_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第十六条（节选）　市、区县（自治县）人民政府应当加强水上搜救体系建设，建立健全水上搜救联席会议制度，统筹协调本地水上搜救能力建设、水上突发事件应对等工作，研究解决水上搜救重大问题。
并列四项任务
-/
def check_52985f94780a_16 : Rule := ⟨"市、区县（自治县）人民政府", "加强水上搜救体系建设", "建立健全水上搜救联席会议制度", ["统筹协调本地水上搜救能力建设、水上突发事件应对等工作", "研究解决水上搜救重大问题"]⟩
theorem rule_52985f94780a_16 (x : Record) :
    review check_52985f94780a_16 x = .missing ↔ gap check_52985f94780a_16 x :=
  missing_iff check_52985f94780a_16 x
example : tests check_52985f94780a_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第十八条（节选）　市、区县（自治县）人民政府应当组织水行政主管部门、水文机构及有关部门建立洪水预警预报系统，提高洪水预警预报能力。
并列两项任务
-/
def check_0a720ed8e961_18 : Rule := ⟨"市、区县（自治县）人民政府", "组织水行政主管部门、水文机构及有关部门建立洪水预警预报系统", "提高洪水预警预报能力", []⟩
theorem rule_0a720ed8e961_18 (x : Record) :
    review check_0a720ed8e961_18 x = .missing ↔ gap check_0a720ed8e961_18 x :=
  missing_iff check_0a720ed8e961_18 x
example : tests check_0a720ed8e961_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第七条（节选）　市、区县（自治县）人民政府应当建立健全水环境生态保护补偿机制，推进实施水生态环境损害赔偿制度。
并列两项任务
-/
def check_a2ce1adef102_7 : Rule := ⟨"市、区县（自治县）人民政府", "建立健全水环境生态保护补偿机制", "推进实施水生态环境损害赔偿制度", []⟩
theorem rule_a2ce1adef102_7 (x : Record) :
    review check_a2ce1adef102_7 x = .missing ↔ gap check_a2ce1adef102_7 x :=
  missing_iff check_a2ce1adef102_7 x
example : tests check_a2ce1adef102_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第二十四条（节选）　市、区县（自治县）人民政府应当建立水生态环境风险防范体系，制定突发生态环境事件应急预案。
并列两项任务
-/
def check_a2ce1adef102_24 : Rule := ⟨"市、区县（自治县）人民政府", "建立水生态环境风险防范体系", "制定突发生态环境事件应急预案", []⟩
theorem rule_a2ce1adef102_24 (x : Record) :
    review check_a2ce1adef102_24 x = .missing ↔ gap check_a2ce1adef102_24 x :=
  missing_iff check_a2ce1adef102_24 x
example : tests check_a2ce1adef102_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第三十四条（节选）　市、区县（自治县）人民政府应当制定并实施海绵城市规划，加强对初期雨水的排放调控和污染防治。
并列两项任务
-/
def check_a2ce1adef102_34 : Rule := ⟨"市、区县（自治县）人民政府", "制定并实施海绵城市规划", "加强对初期雨水的排放调控和污染防治", []⟩
theorem rule_a2ce1adef102_34 (x : Record) :
    review check_a2ce1adef102_34 x = .missing ↔ gap check_a2ce1adef102_34 x :=
  missing_iff check_a2ce1adef102_34 x
example : tests check_a2ce1adef102_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第四十一条（节选）　水行政、农业农村等有关部门应当指导农业生产者控制、减少农业用水总量，推广农业节水技术，实行源头减量。
并列三项任务
-/
def check_a2ce1adef102_41 : Rule := ⟨"水行政、农业农村等有关部门", "指导农业生产者控制、减少农业用水总量", "推广农业节水技术", ["实行源头减量"]⟩
theorem rule_a2ce1adef102_41 (x : Record) :
    review check_a2ce1adef102_41 x = .missing ↔ gap check_a2ce1adef102_41 x :=
  missing_iff check_a2ce1adef102_41 x
example : tests check_a2ce1adef102_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第十二条（节选）　市、区县（自治县）人民政府应当加强饮用水水源地、重要生态保护区、水源涵养区、江河源头区的保护，开展污染治理，推进生态脆弱河流和地区水生态修复工程建设，建立生态修复维护管理长效机制。
并列四项任务
-/
def check_53a67d8c3adb_12 : Rule := ⟨"市、区县（自治县）人民政府", "加强饮用水水源地、重要生态保护区、水源涵养区、江河源头区的保护", "开展污染治理", ["推进生态脆弱河流和地区水生态修复工程建设", "建立生态修复维护管理长效机制"]⟩
theorem rule_53a67d8c3adb_12 (x : Record) :
    review check_53a67d8c3adb_12 x = .missing ↔ gap check_53a67d8c3adb_12 x :=
  missing_iff check_53a67d8c3adb_12 x
example : tests check_53a67d8c3adb_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第十九条（节选）　市、区县（自治县）人民政府应当建立饮用水水源地安全评估制度，开展饮用水水源地安全保障建设，加强饮用水水源应急管理，制定饮用水水源地突发事件应急预案，建立备用饮用水水源。
并列五项任务
-/
def check_53a67d8c3adb_19 : Rule := ⟨"市、区县（自治县）人民政府", "建立饮用水水源地安全评估制度", "开展饮用水水源地安全保障建设", ["加强饮用水水源应急管理", "制定饮用水水源地突发事件应急预案", "建立备用饮用水水源"]⟩
theorem rule_53a67d8c3adb_19 (x : Record) :
    review check_53a67d8c3adb_19 x = .missing ↔ gap check_53a67d8c3adb_19 x :=
  missing_iff check_53a67d8c3adb_19 x
example : tests check_53a67d8c3adb_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第三十五条（节选）　各级人民政府及水行政主管部门和有关部门应当推广节水型生活器具、设备的应用，支持节水技术的开发；
并列两项任务
-/
def check_53a67d8c3adb_35 : Rule := ⟨"各级人民政府及水行政主管部门和有关部门", "推广节水型生活器具、设备的应用", "支持节水技术的开发", []⟩
theorem rule_53a67d8c3adb_35 (x : Record) :
    review check_53a67d8c3adb_35 x = .missing ↔ gap check_53a67d8c3adb_35 x :=
  missing_iff check_53a67d8c3adb_35 x
example : tests check_53a67d8c3adb_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文节选
第十二条（节选）　市、区县（自治县）人民政府应当建立健全水路运输安全管理责任制度和应急救助体系，完善水路运输安全公共设施，制定水上搜救应急预案，定期组织应急演练。
并列四项任务
-/
def check_fe14586dbbc0_12 : Rule := ⟨"市、区县（自治县）人民政府", "建立健全水路运输安全管理责任制度和应急救助体系", "完善水路运输安全公共设施", ["制定水上搜救应急预案", "定期组织应急演练"]⟩
theorem rule_fe14586dbbc0_12 (x : Record) :
    review check_fe14586dbbc0_12 x = .missing ↔ gap check_fe14586dbbc0_12 x :=
  missing_iff check_fe14586dbbc0_12 x
example : tests check_fe14586dbbc0_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第七条（节选）　市、区县（自治县）水行政主管部门应当组织开展河道保护、治理、利用的调查和评价，建立河道登记制度和管理信息系统，公布河道名录，完善河道规划相关的基础信息。
并列四项任务
-/
def check_d67616795869_7 : Rule := ⟨"市、区县（自治县）水行政主管部门", "组织开展河道保护、治理、利用的调查和评价", "建立河道登记制度和管理信息系统", ["公布河道名录", "完善河道规划相关的基础信息"]⟩
theorem rule_d67616795869_7 (x : Record) :
    review check_d67616795869_7 x = .missing ↔ gap check_d67616795869_7 x :=
  missing_iff check_d67616795869_7 x
example : tests check_d67616795869_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文节选
第二十九条（节选）　市、区县（自治县）河长制责任单位应当建立健全联动协作、联合执法机制，落实河流管理保护执法监管责任主体，加大执法监管力度。
并列三项任务
-/
def check_f39c581669da_29 : Rule := ⟨"市、区县（自治县）河长制责任单位", "建立健全联动协作、联合执法机制", "落实河流管理保护执法监管责任主体", ["加大执法监管力度"]⟩
theorem rule_f39c581669da_29 (x : Record) :
    review check_f39c581669da_29 x = .missing ↔ gap check_f39c581669da_29 x :=
  missing_iff check_f39c581669da_29 x
example : tests check_f39c581669da_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第十条（节选）　区县（自治县）规划自然资源主管部门应当采取有效措施加强测绘地理信息基础设施的保护，并建立保护档案，实行定期巡查和维护。
并列三项任务
-/
def check_df27ece25c7e_10 : Rule := ⟨"区县（自治县）规划自然资源主管部门", "采取有效措施加强测绘地理信息基础设施的保护", "并建立保护档案", ["实行定期巡查和维护"]⟩
theorem rule_df27ece25c7e_10 (x : Record) :
    review check_df27ece25c7e_10 x = .missing ↔ gap check_df27ece25c7e_10 x :=
  missing_iff check_df27ece25c7e_10 x
example : tests check_df27ece25c7e_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文节选
第八条（节选）　市、区县（自治县）交通主管部门应当引导港口经营者按照港口规划优化港口结构，提高港口岸线利用率，促进港口集约化发展。
并列三项任务
-/
def check_cc0e1a55e400_8 : Rule := ⟨"市、区县（自治县）交通主管部门", "引导港口经营者按照港口规划优化港口结构", "提高港口岸线利用率", ["促进港口集约化发展"]⟩
theorem rule_cc0e1a55e400_8 (x : Record) :
    review check_cc0e1a55e400_8 x = .missing ↔ gap check_cc0e1a55e400_8 x :=
  missing_iff check_cc0e1a55e400_8 x
example : tests check_cc0e1a55e400_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第四十四条（节选）　市、区县（自治县）人民政府应当建立既有建筑增设电梯的规划、建设和安全管理的协调机制，统筹相关管理工作。
并列两项任务
-/
def check_27101f8a98b3_44 : Rule := ⟨"市、区县（自治县）人民政府", "建立既有建筑增设电梯的规划、建设和安全管理的协调机制", "统筹相关管理工作", []⟩
theorem rule_27101f8a98b3_44 (x : Record) :
    review check_27101f8a98b3_44 x = .missing ↔ gap check_27101f8a98b3_44 x :=
  missing_iff check_27101f8a98b3_44 x
example : tests check_27101f8a98b3_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文节选
第九条（节选）　市、区县（自治县）卫生计生行政部门应当采取措施广泛宣传献血的意义，普及献血的科学知识，开展预防和控制经血液途径传播疾病的教育，制定献血工作年度宣传计划，指导协调有关单位和部门开展献血宣传。
并列五项任务
-/
def check_fb96d22bf72a_9 : Rule := ⟨"市、区县（自治县）卫生计生行政部门", "采取措施广泛宣传献血的意义", "普及献血的科学知识", ["开展预防和控制经血液途径传播疾病的教育", "制定献血工作年度宣传计划", "指导协调有关单位和部门开展献血宣传"]⟩
theorem rule_fb96d22bf72a_9 (x : Record) :
    review check_fb96d22bf72a_9 x = .missing ↔ gap check_fb96d22bf72a_9 x :=
  missing_iff check_fb96d22bf72a_9 x
example : tests check_fb96d22bf72a_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文节选
第十五条（节选）　市、区县（自治县）人民政府应当建立临床用血应急保障机制，制定临床用血应急预案。
并列两项任务
-/
def check_fb96d22bf72a_15 : Rule := ⟨"市、区县（自治县）人民政府", "建立临床用血应急保障机制", "制定临床用血应急预案", []⟩
theorem rule_fb96d22bf72a_15 (x : Record) :
    review check_fb96d22bf72a_15 x = .missing ↔ gap check_fb96d22bf72a_15 x :=
  missing_iff check_fb96d22bf72a_15 x
example : tests check_fb96d22bf72a_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文节选
第三十条（节选）　市、区县（自治县）卫生计生行政部门应当建立对血站、医疗机构的定期培训和考核制度，加强对献血法律法规、标准、技术规范贯彻执行情况的监督检查，维护献血者、用血者及其他当事人的合法权益。
并列三项任务
-/
def check_fb96d22bf72a_30 : Rule := ⟨"市、区县（自治县）卫生计生行政部门", "建立对血站、医疗机构的定期培训和考核制度", "加强对献血法律法规、标准、技术规范贯彻执行情况的监督检查", ["维护献血者、用血者及其他当事人的合法权益"]⟩
theorem rule_fb96d22bf72a_30 (x : Record) :
    review check_fb96d22bf72a_30 x = .missing ↔ gap check_fb96d22bf72a_30 x :=
  missing_iff check_fb96d22bf72a_30 x
example : tests check_fb96d22bf72a_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第六条（节选）　市、区县（自治县）人民政府应当建立生态环境保护问责制度和生态环境损害责任终身追究制度，实施自然资源资产管理和生态环境保护责任审计。
并列两项任务
-/
def check_35b3ceb95a12_6 : Rule := ⟨"市、区县（自治县）人民政府", "建立生态环境保护问责制度和生态环境损害责任终身追究制度", "实施自然资源资产管理和生态环境保护责任审计", []⟩
theorem rule_35b3ceb95a12_6 (x : Record) :
    review check_35b3ceb95a12_6 x = .missing ↔ gap check_35b3ceb95a12_6 x :=
  missing_iff check_35b3ceb95a12_6 x
example : tests check_35b3ceb95a12_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第七条（节选）　市、区县（自治县）人民政府应当采取措施鼓励推行清洁生产和发展循环经济，加强生态环境保护科学技术研究和国际交流合作。
并列两项任务
-/
def check_35b3ceb95a12_7 : Rule := ⟨"市、区县（自治县）人民政府", "采取措施鼓励推行清洁生产和发展循环经济", "加强生态环境保护科学技术研究和国际交流合作", []⟩
theorem rule_35b3ceb95a12_7 (x : Record) :
    review check_35b3ceb95a12_7 x = .missing ↔ gap check_35b3ceb95a12_7 x :=
  missing_iff check_35b3ceb95a12_7 x
example : tests check_35b3ceb95a12_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第三十二条（节选）　市、区县（自治县）人民政府应当建立生态环境监测预警体系和生态环境执法监督体系，加强监测预警和生态环境执法监管。
并列两项任务
-/
def check_35b3ceb95a12_32 : Rule := ⟨"市、区县（自治县）人民政府", "建立生态环境监测预警体系和生态环境执法监督体系", "加强监测预警和生态环境执法监管", []⟩
theorem rule_35b3ceb95a12_32 (x : Record) :
    review check_35b3ceb95a12_32 x = .missing ↔ gap check_35b3ceb95a12_32 x :=
  missing_iff check_35b3ceb95a12_32 x
example : tests check_35b3ceb95a12_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第八十条（节选）　市、区县（自治县）人民政府应当鼓励发展生态农业，推广应用太阳能、风能、沼气等清洁能源。
并列两项任务
-/
def check_35b3ceb95a12_80 : Rule := ⟨"市、区县（自治县）人民政府", "鼓励发展生态农业", "推广应用太阳能、风能、沼气等清洁能源", []⟩
theorem rule_35b3ceb95a12_80 (x : Record) :
    review check_35b3ceb95a12_80 x = .missing ↔ gap check_35b3ceb95a12_80 x :=
  missing_iff check_35b3ceb95a12_80 x
example : tests check_35b3ceb95a12_80 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市生态文明宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b
原文节选
第十四条（节选）　市、区县（自治县）人民政府应当采取措施，鼓励和支持生态文明题材的文学、影视、戏剧、美术、音乐、动漫等作品的创作、转化、运用和数字化推广，推动生态文明宣传。
并列三项任务
-/
def check_37dd5b3ab33a_14 : Rule := ⟨"市、区县（自治县）人民政府", "采取措施", "鼓励和支持生态文明题材的文学、影视、戏剧、美术、音乐、动漫等作品的创作、转化、运用和数字化推广", ["推动生态文明宣传"]⟩
theorem rule_37dd5b3ab33a_14 (x : Record) :
    review check_37dd5b3ab33a_14 x = .missing ↔ gap check_37dd5b3ab33a_14 x :=
  missing_iff check_37dd5b3ab33a_14 x
example : tests check_37dd5b3ab33a_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市生态文明宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b
原文节选
第二十四条（节选）　行业协会、学会、商会等社会组织应当发挥行业自律作用，组织、指导、支持会员单位开展生态文明教育，协助有关部门开展相关行业、领域生态文明教育工作。
并列三项任务
-/
def check_37dd5b3ab33a_24 : Rule := ⟨"行业协会、学会、商会等社会组织", "发挥行业自律作用", "组织、指导、支持会员单位开展生态文明教育", ["协助有关部门开展相关行业、领域生态文明教育工作"]⟩
theorem rule_37dd5b3ab33a_24 (x : Record) :
    review check_37dd5b3ab33a_24 x = .missing ↔ gap check_37dd5b3ab33a_24 x :=
  missing_iff check_37dd5b3ab33a_24 x
example : tests check_37dd5b3ab33a_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第九条（节选）　国家机关、社会团体、企业事业单位、基层群众性自治组织应当加强生活垃圾减量化、资源化、无害化的宣传教育，普及生活垃圾分类知识，倡导绿色低碳的生活方式。
并列三项任务
-/
def check_087a2ec4ec71_9 : Rule := ⟨"国家机关、社会团体、企业事业单位、基层群众性自治组织", "加强生活垃圾减量化、资源化、无害化的宣传教育", "普及生活垃圾分类知识", ["倡导绿色低碳的生活方式"]⟩
theorem rule_087a2ec4ec71_9 (x : Record) :
    review check_087a2ec4ec71_9 x = .missing ↔ gap check_087a2ec4ec71_9 x :=
  missing_iff check_087a2ec4ec71_9 x
example : tests check_087a2ec4ec71_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第二十条（节选）　电子商务经营者应当提供多种规格的封装袋、可循环使用包装袋等绿色包装选项，运用计价优惠等机制，引导消费者使用环保包装。
并列三项任务
-/
def check_087a2ec4ec71_20 : Rule := ⟨"电子商务经营者", "提供多种规格的封装袋、可循环使用包装袋等绿色包装选项", "运用计价优惠等机制", ["引导消费者使用环保包装"]⟩
theorem rule_087a2ec4ec71_20 (x : Record) :
    review check_087a2ec4ec71_20 x = .missing ↔ gap check_087a2ec4ec71_20 x :=
  missing_iff check_087a2ec4ec71_20 x
example : tests check_087a2ec4ec71_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第四十六条（节选）　市、区县（自治县）人民政府相关部门应当鼓励在公共绿地、公益林的土壤改良中优先使用厨余垃圾资源化利用产品，支持厨余垃圾资源化利用产品在农业生产领域的推广应用。
并列两项任务
-/
def check_087a2ec4ec71_46 : Rule := ⟨"市、区县（自治县）人民政府相关部门", "鼓励在公共绿地、公益林的土壤改良中优先使用厨余垃圾资源化利用产品", "支持厨余垃圾资源化利用产品在农业生产领域的推广应用", []⟩
theorem rule_087a2ec4ec71_46 (x : Record) :
    review check_087a2ec4ec71_46 x = .missing ↔ gap check_087a2ec4ec71_46 x :=
  missing_iff check_087a2ec4ec71_46 x
example : tests check_087a2ec4ec71_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第四十七条（节选）　城市管理主管部门应当加强对餐厨垃圾收集、运输、处理的全过程监管，促进餐厨垃圾资源化利用。
并列两项任务
-/
def check_087a2ec4ec71_47 : Rule := ⟨"城市管理主管部门", "加强对餐厨垃圾收集、运输、处理的全过程监管", "促进餐厨垃圾资源化利用", []⟩
theorem rule_087a2ec4ec71_47 (x : Record) :
    review check_087a2ec4ec71_47 x = .missing ↔ gap check_087a2ec4ec71_47 x :=
  missing_iff check_087a2ec4ec71_47 x
example : tests check_087a2ec4ec71_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市电动自行车充换电设施安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960fa3e55e3807
原文节选
第十四条（节选）　电动自行车租赁企业和即时配送、快递等电动自行车集中使用企业应当履行安全生产主体责任，建立健全安全管理制度，加强安全教育和培训，督促从业人员规范使用电动自行车以及充换电设施，防范和减少安全事故。
并列五项任务
-/
def check_f728c9b64678_14 : Rule := ⟨"电动自行车租赁企业和即时配送、快递等电动自行车集中使用企业", "履行安全生产主体责任", "建立健全安全管理制度", ["加强安全教育和培训", "督促从业人员规范使用电动自行车以及充换电设施", "防范和减少安全事故"]⟩
theorem rule_f728c9b64678_14 (x : Record) :
    review check_f728c9b64678_14 x = .missing ↔ gap check_f728c9b64678_14 x :=
  missing_iff check_f728c9b64678_14 x
example : tests check_f728c9b64678_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市电动自行车充换电设施安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960fa3e55e3807
原文节选
第十六条（节选）　市、区县（自治县）人民政府及有关部门和单位应当组织开展电动自行车充换电安全教育，宣传普及有关知识，引导安全充换电。
并列三项任务
-/
def check_f728c9b64678_16 : Rule := ⟨"市、区县（自治县）人民政府及有关部门和单位", "组织开展电动自行车充换电安全教育", "宣传普及有关知识", ["引导安全充换电"]⟩
theorem rule_f728c9b64678_16 (x : Record) :
    review check_f728c9b64678_16 x = .missing ↔ gap check_f728c9b64678_16 x :=
  missing_iff check_f728c9b64678_16 x
example : tests check_f728c9b64678_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第九条（节选）　人民检察院应当建立健全检调对接、检察听证制度，完善参与化解矛盾纠纷工作机制。
并列两项任务
-/
def check_1200e13e8daf_9 : Rule := ⟨"人民检察院", "建立健全检调对接、检察听证制度", "完善参与化解矛盾纠纷工作机制", []⟩
theorem rule_1200e13e8daf_9 (x : Record) :
    review check_1200e13e8daf_9 x = .missing ↔ gap check_1200e13e8daf_9 x :=
  missing_iff check_1200e13e8daf_9 x
example : tests check_1200e13e8daf_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第十四条（节选）　市、区县（自治县）人民政府应当推动高价值专利前瞻性布局，支持关键核心技术、原创性技术、引领性技术的研发和专利密集型产品的培育，促进专利密集型产业发展。
并列三项任务
-/
def check_cadb0a146849_14 : Rule := ⟨"市、区县（自治县）人民政府", "推动高价值专利前瞻性布局", "支持关键核心技术、原创性技术、引领性技术的研发和专利密集型产品的培育", ["促进专利密集型产业发展"]⟩
theorem rule_cadb0a146849_14 (x : Record) :
    review check_cadb0a146849_14 x = .missing ↔ gap check_cadb0a146849_14 x :=
  missing_iff check_cadb0a146849_14 x
example : tests check_cadb0a146849_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第十六条（节选）　市、区县（自治县）人民政府应当建立健全地理标志保护体系，支持地理标志申请，建设地理标志产品保护示范区，培育地理标志产业，推动地理标志与特色产业发展、生态文明建设、历史文化传承以及乡村振兴有机融合，提升地理标志品牌影响力和产品附加值。
并列六项任务
-/
def check_cadb0a146849_16 : Rule := ⟨"市、区县（自治县）人民政府", "建立健全地理标志保护体系", "支持地理标志申请", ["建设地理标志产品保护示范区", "培育地理标志产业", "推动地理标志与特色产业发展、生态文明建设、历史文化传承以及乡村振兴有机融合", "提升地理标志品牌影响力和产品附加值"]⟩
theorem rule_cadb0a146849_16 (x : Record) :
    review check_cadb0a146849_16 x = .missing ↔ gap check_cadb0a146849_16 x :=
  missing_iff check_cadb0a146849_16 x
example : tests check_cadb0a146849_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第十八条（节选）　农业农村、城市管理和林业部门应当鼓励植物新品种培育、种质资源研发以及育种材料创新，支持育成品种、自育亲本、实质性派生品种和具有特异性状的育种材料等申请植物新品种权。
并列两项任务
-/
def check_cadb0a146849_18 : Rule := ⟨"农业农村、城市管理和林业部门", "鼓励植物新品种培育、种质资源研发以及育种材料创新", "支持育成品种、自育亲本、实质性派生品种和具有特异性状的育种材料等申请植物新品种权", []⟩
theorem rule_cadb0a146849_18 (x : Record) :
    review check_cadb0a146849_18 x = .missing ↔ gap check_cadb0a146849_18 x :=
  missing_iff check_cadb0a146849_18 x
example : tests check_cadb0a146849_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第二十五条（节选）　市、区县（自治县）人民政府应当落实知识产权保护属地责任，加强知识产权行政执法能力建设，推动建立健全知识产权保护体系。
并列三项任务
-/
def check_cadb0a146849_25 : Rule := ⟨"市、区县（自治县）人民政府", "落实知识产权保护属地责任", "加强知识产权行政执法能力建设", ["推动建立健全知识产权保护体系"]⟩
theorem rule_cadb0a146849_25 (x : Record) :
    review check_cadb0a146849_25 x = .missing ↔ gap check_cadb0a146849_25 x :=
  missing_iff check_cadb0a146849_25 x
example : tests check_cadb0a146849_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第三十四条（节选）　市、区县（自治县）人民政府应当鼓励和支持社会力量参与知识产权保护和促进相关工作，构建多方参与的知识产权保护工作格局。
并列两项任务
-/
def check_cadb0a146849_34 : Rule := ⟨"市、区县（自治县）人民政府", "鼓励和支持社会力量参与知识产权保护和促进相关工作", "构建多方参与的知识产权保护工作格局", []⟩
theorem rule_cadb0a146849_34 (x : Record) :
    review check_cadb0a146849_34 x = .missing ↔ gap check_cadb0a146849_34 x :=
  missing_iff check_cadb0a146849_34 x
example : tests check_cadb0a146849_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第四十三条（节选）　市、区县（自治县）人民政府应当加强知识产权人才队伍建设，制定并组织实施知识产权专业人才培育和引进计划。
并列两项任务
-/
def check_cadb0a146849_43 : Rule := ⟨"市、区县（自治县）人民政府", "加强知识产权人才队伍建设", "制定并组织实施知识产权专业人才培育和引进计划", []⟩
theorem rule_cadb0a146849_43 (x : Record) :
    review check_cadb0a146849_43 x = .missing ↔ gap check_cadb0a146849_43 x :=
  missing_iff check_cadb0a146849_43 x
example : tests check_cadb0a146849_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第四十九条（节选）　市、区县（自治县）人民政府及有关部门应当支持知识产权代理、评估、咨询、信息利用、法律服务等服务机构发展，培育知识产权品牌服务机构。
并列两项任务
-/
def check_cadb0a146849_49 : Rule := ⟨"市、区县（自治县）人民政府及有关部门", "支持知识产权代理、评估、咨询、信息利用、法律服务等服务机构发展", "培育知识产权品牌服务机构", []⟩
theorem rule_cadb0a146849_49 (x : Record) :
    review check_cadb0a146849_49 x = .missing ↔ gap check_cadb0a146849_49 x :=
  missing_iff check_cadb0a146849_49 x
example : tests check_cadb0a146849_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929d1c99785736
原文节选
第四条（节选）　市、区县（自治县）人民政府应当加强对社会保障卡一卡通工作的组织领导，建立健全社会保障卡一卡通工作推进机制，统筹本行政区域社会保障卡一卡通工作。
并列三项任务
-/
def check_c0ee4c4494de_4 : Rule := ⟨"市、区县（自治县）人民政府", "加强对社会保障卡一卡通工作的组织领导", "建立健全社会保障卡一卡通工作推进机制", ["统筹本行政区域社会保障卡一卡通工作"]⟩
theorem rule_c0ee4c4494de_4 (x : Record) :
    review check_c0ee4c4494de_4 x = .missing ↔ gap check_c0ee4c4494de_4 x :=
  missing_iff check_c0ee4c4494de_4 x
example : tests check_c0ee4c4494de_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929d1c99785736
原文节选
第十六条（节选）　市、区县（自治县）人民政府及其有关部门应当加强线上线下业务安全管理，采取相应技术措施和其他必要措施，加强风险监测，建立突发事件应急处置机制，做好信息、网络和数据安全工作；
并列五项任务
-/
def check_c0ee4c4494de_16 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门", "加强线上线下业务安全管理", "采取相应技术措施和其他必要措施", ["加强风险监测", "建立突发事件应急处置机制", "做好信息、网络和数据安全工作"]⟩
theorem rule_c0ee4c4494de_16 (x : Record) :
    review check_c0ee4c4494de_16 x = .missing ↔ gap check_c0ee4c4494de_16 x :=
  missing_iff check_c0ee4c4494de_16 x
example : tests check_c0ee4c4494de_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第十三条（节选）　检察机关应当创新检务公开的手段和途径，充分发挥法律监督职能作用，促进诚信建设。
并列三项任务
-/
def check_380fb232551f_13 : Rule := ⟨"检察机关", "创新检务公开的手段和途径", "充分发挥法律监督职能作用", ["促进诚信建设"]⟩
theorem rule_380fb232551f_13 (x : Record) :
    review check_380fb232551f_13 x = .missing ↔ gap check_380fb232551f_13 x :=
  missing_iff check_380fb232551f_13 x
example : tests check_380fb232551f_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第二十七条（节选）　信用服务机构、信用信息提供单位应当建立社会信用信息安全管理和应急处置制度，制定本单位工作人员信息查询规范，采取安全保密措施，保障社会信用信息归集、采集、开放、查询和应用全过程的安全。
并列四项任务
-/
def check_380fb232551f_27 : Rule := ⟨"信用服务机构、信用信息提供单位", "建立社会信用信息安全管理和应急处置制度", "制定本单位工作人员信息查询规范", ["采取安全保密措施", "保障社会信用信息归集、采集、开放、查询和应用全过程的安全"]⟩
theorem rule_380fb232551f_27 (x : Record) :
    review check_380fb232551f_27 x = .missing ↔ gap check_380fb232551f_27 x :=
  missing_iff check_380fb232551f_27 x
example : tests check_380fb232551f_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第二十六条（节选）　市、区县（自治县）农业农村、林业主管部门应当加大对育种创新的支持，加强种子试验示范、质量监测、技术推广等服务设施和能力建设，开展品种展示示范、跟踪评价和宣传推介。
并列三项任务
-/
def check_a6e075c21a58_26 : Rule := ⟨"市、区县（自治县）农业农村、林业主管部门", "加大对育种创新的支持", "加强种子试验示范、质量监测、技术推广等服务设施和能力建设", ["开展品种展示示范、跟踪评价和宣传推介"]⟩
theorem rule_a6e075c21a58_26 (x : Record) :
    review check_a6e075c21a58_26 x = .missing ↔ gap check_a6e075c21a58_26 x :=
  missing_iff check_a6e075c21a58_26 x
example : tests check_a6e075c21a58_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第二十八条（节选）　市人民政府应当落实国家南繁科研育种基地建设规划，支持重庆南繁基地建设，加大科研支持力度，完善配套设施，提升科研育种水平。
并列五项任务
-/
def check_a6e075c21a58_28 : Rule := ⟨"市人民政府", "落实国家南繁科研育种基地建设规划", "支持重庆南繁基地建设", ["加大科研支持力度", "完善配套设施", "提升科研育种水平"]⟩
theorem rule_a6e075c21a58_28 (x : Record) :
    review check_a6e075c21a58_28 x = .missing ↔ gap check_a6e075c21a58_28 x :=
  missing_iff check_a6e075c21a58_28 x
example : tests check_a6e075c21a58_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第九条（节选）　市、区县（自治县）人民政府应当加强科技安全制度建设，防范化解科技领域重大风险，提高科技安全治理水平。
并列三项任务
-/
def check_5d8cb914bc4c_9 : Rule := ⟨"市、区县（自治县）人民政府", "加强科技安全制度建设", "防范化解科技领域重大风险", ["提高科技安全治理水平"]⟩
theorem rule_5d8cb914bc4c_9 (x : Record) :
    review check_5d8cb914bc4c_9 x = .missing ↔ gap check_5d8cb914bc4c_9 x :=
  missing_iff check_5d8cb914bc4c_9 x
example : tests check_5d8cb914bc4c_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第十五条（节选）　市、区县（自治县）人民政府及其有关部门应当建立以市场为导向的绿色低碳技术创新体系，推动实现碳达峰碳中和目标；
并列两项任务
-/
def check_5d8cb914bc4c_15 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门", "建立以市场为导向的绿色低碳技术创新体系", "推动实现碳达峰碳中和目标", []⟩
theorem rule_5d8cb914bc4c_15 (x : Record) :
    review check_5d8cb914bc4c_15 x = .missing ↔ gap check_5d8cb914bc4c_15 x :=
  missing_iff check_5d8cb914bc4c_15 x
example : tests check_5d8cb914bc4c_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第十六条（节选）　市、区县（自治县）人民政府及其有关部门应当建立包容审慎监管机制，推动开展新技术、新产品、新服务、新模式的场景化应用。
并列两项任务
-/
def check_5d8cb914bc4c_16 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门", "建立包容审慎监管机制", "推动开展新技术、新产品、新服务、新模式的场景化应用", []⟩
theorem rule_5d8cb914bc4c_16 (x : Record) :
    review check_5d8cb914bc4c_16 x = .missing ↔ gap check_5d8cb914bc4c_16 x :=
  missing_iff check_5d8cb914bc4c_16 x
example : tests check_5d8cb914bc4c_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第十八条（节选）　市、区县（自治县）有关部门应当强化对创新基地的分类管理，实施分类支持，完善以激励创新为导向的运行管理机制、评估考核机制、资源配置机制。
并列三项任务
-/
def check_5d8cb914bc4c_18 : Rule := ⟨"市、区县（自治县）有关部门", "强化对创新基地的分类管理", "实施分类支持", ["完善以激励创新为导向的运行管理机制、评估考核机制、资源配置机制"]⟩
theorem rule_5d8cb914bc4c_18 (x : Record) :
    review check_5d8cb914bc4c_18 x = .missing ↔ gap check_5d8cb914bc4c_18 x :=
  missing_iff check_5d8cb914bc4c_18 x
example : tests check_5d8cb914bc4c_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第二十条（节选）　市、区县（自治县）有关部门应当加强对科技中介服务机构的管理和服务，促进科技中介服务机构发展，培育技术经理人、技术经纪人等科技服务人才。
并列三项任务
-/
def check_5d8cb914bc4c_20 : Rule := ⟨"市、区县（自治县）有关部门", "加强对科技中介服务机构的管理和服务", "促进科技中介服务机构发展", ["培育技术经理人、技术经纪人等科技服务人才"]⟩
theorem rule_5d8cb914bc4c_20 (x : Record) :
    review check_5d8cb914bc4c_20 x = .missing ↔ gap check_5d8cb914bc4c_20 x :=
  missing_iff check_5d8cb914bc4c_20 x
example : tests check_5d8cb914bc4c_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第二十八条（节选）　市人民政府应当统筹规划科学技术研究开发机构的布局和设置，构建以市场为导向的发展体系。
并列两项任务
-/
def check_5d8cb914bc4c_28 : Rule := ⟨"市人民政府", "统筹规划科学技术研究开发机构的布局和设置", "构建以市场为导向的发展体系", []⟩
theorem rule_5d8cb914bc4c_28 (x : Record) :
    review check_5d8cb914bc4c_28 x = .missing ↔ gap check_5d8cb914bc4c_28 x :=
  missing_iff check_5d8cb914bc4c_28 x
example : tests check_5d8cb914bc4c_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第四十三条（节选）　市人民政府应当实施分类指导，加强对市内各类特色创新园区规划建设、产业发展和创新资源配置的统筹。
并列两项任务
-/
def check_5d8cb914bc4c_43 : Rule := ⟨"市人民政府", "实施分类指导", "加强对市内各类特色创新园区规划建设、产业发展和创新资源配置的统筹", []⟩
theorem rule_5d8cb914bc4c_43 (x : Record) :
    review check_5d8cb914bc4c_43 x = .missing ↔ gap check_5d8cb914bc4c_43 x :=
  missing_iff check_5d8cb914bc4c_43 x
example : tests check_5d8cb914bc4c_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第五十一条（节选）　市、区县（自治县）人民政府应当采取措施，建立以财政投入为引导、企业投入为主体、金融市场为支撑的多元科技创新投入体系。
并列两项任务
-/
def check_5d8cb914bc4c_51 : Rule := ⟨"市、区县（自治县）人民政府", "采取措施", "建立以财政投入为引导、企业投入为主体、金融市场为支撑的多元科技创新投入体系", []⟩
theorem rule_5d8cb914bc4c_51 (x : Record) :
    review check_5d8cb914bc4c_51 x = .missing ↔ gap check_5d8cb914bc4c_51 x :=
  missing_iff check_5d8cb914bc4c_51 x
example : tests check_5d8cb914bc4c_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第六十条（节选）　市、区县（自治县）人民政府应当采取措施建立符合科技型企业特点的科技金融服务体系，完善风险补偿机制，支持商业银行、担保机构、保险机构、股权投资机构等机构创新金融产品，开展股权投资、债权融资、科技保险以及知识产权质押、知识价值信用贷款等科技金融服务。
并列四项任务
-/
def check_5d8cb914bc4c_60 : Rule := ⟨"市、区县（自治县）人民政府", "采取措施建立符合科技型企业特点的科技金融服务体系", "完善风险补偿机制", ["支持商业银行、担保机构、保险机构、股权投资机构等机构创新金融产品", "开展股权投资、债权融资、科技保险以及知识产权质押、知识价值信用贷款等科技金融服务"]⟩
theorem rule_5d8cb914bc4c_60 (x : Record) :
    review check_5d8cb914bc4c_60 x = .missing ↔ gap check_5d8cb914bc4c_60 x :=
  missing_iff check_5d8cb914bc4c_60 x
example : tests check_5d8cb914bc4c_60 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第五条（节选）　市、区县（自治县）人民政府应当健全基层应急管理体系，加强人才、科技、装备、专业培训、业务指导等方面的支持，保障乡镇人民政府、街道办事处、居民委员会、村民委员会提升基层防范化解安全风险和处置突发事件的能力。
并列三项任务
-/
def check_423c1931157d_5 : Rule := ⟨"市、区县（自治县）人民政府", "健全基层应急管理体系", "加强人才、科技、装备、专业培训、业务指导等方面的支持", ["保障乡镇人民政府、街道办事处、居民委员会、村民委员会提升基层防范化解安全风险和处置突发事件的能力"]⟩
theorem rule_423c1931157d_5 (x : Record) :
    review check_423c1931157d_5 x = .missing ↔ gap check_423c1931157d_5 x :=
  missing_iff check_423c1931157d_5 x
example : tests check_423c1931157d_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第三十五条（节选）　市、区县（自治县）人民政府及其有关部门应当加强空域、陆域、水域、地下空间新型救援装备配备，推动直升机、无人机、智能机器人和深水打捞、生命探测、远距离应急通信、复杂地形智能搜救、卫星基站等现代化装备在应急救援、指挥调度、应急通信等环节的应用。
并列两项任务
-/
def check_423c1931157d_35 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门", "加强空域、陆域、水域、地下空间新型救援装备配备", "推动直升机、无人机、智能机器人和深水打捞、生命探测、远距离应急通信、复杂地形智能搜救、卫星基站等现代化装备在应急救援、指挥调度、应急通信等环节的应用", []⟩
theorem rule_423c1931157d_35 (x : Record) :
    review check_423c1931157d_35 x = .missing ↔ gap check_423c1931157d_35 x :=
  missing_iff check_423c1931157d_35 x
example : tests check_423c1931157d_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第四十一条（节选）　市、区县（自治县）人民政府及其有关部门、乡镇人民政府、街道办事处、专业机构、监测网点和重点企业应当建立健全值班值守制度并严格执行，加强信息共享与情报合作。
并列两项任务
-/
def check_423c1931157d_41 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门、乡镇人民政府、街道办事处、专业机构、监测网点和重点企业", "建立健全值班值守制度并严格执行", "加强信息共享与情报合作", []⟩
theorem rule_423c1931157d_41 (x : Record) :
    review check_423c1931157d_41 x = .missing ↔ gap check_423c1931157d_41 x :=
  missing_iff check_423c1931157d_41 x
example : tests check_423c1931157d_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第十二条（节选）　市、区县（自治县）人民政府及有关部门和单位应当加强心理健康促进和精神障碍预防能力建设，建立健全心理健康教育、心理咨询、心理治疗、精神科治疗等有效衔接的心理健康促进与服务机制。
并列两项任务
-/
def check_a2c7177e9fd0_12 : Rule := ⟨"市、区县（自治县）人民政府及有关部门和单位", "加强心理健康促进和精神障碍预防能力建设", "建立健全心理健康教育、心理咨询、心理治疗、精神科治疗等有效衔接的心理健康促进与服务机制", []⟩
theorem rule_a2c7177e9fd0_12 (x : Record) :
    review check_a2c7177e9fd0_12 x = .missing ↔ gap check_a2c7177e9fd0_12 x :=
  missing_iff check_a2c7177e9fd0_12 x
example : tests check_a2c7177e9fd0_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第四十九条（节选）　人力社保、卫生健康、民政、残联等部门和单位应当加强对精神障碍康复从业人员和严重精神障碍患者服务管理工作人员的能力培训，提高专业化水平。
并列两项任务
-/
def check_a2c7177e9fd0_49 : Rule := ⟨"人力社保、卫生健康、民政、残联等部门和单位", "加强对精神障碍康复从业人员和严重精神障碍患者服务管理工作人员的能力培训", "提高专业化水平", []⟩
theorem rule_a2c7177e9fd0_49 (x : Record) :
    review check_a2c7177e9fd0_49 x = .missing ↔ gap check_a2c7177e9fd0_49 x :=
  missing_iff check_a2c7177e9fd0_49 x
example : tests check_a2c7177e9fd0_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第二十六条（节选）　各级人民政府、政府统计机构和有关部门以及各单位应当执行国家有关统计资料保密管理的规定，加强对统计资料的保密管理。
并列两项任务
-/
def check_842985b7e795_26 : Rule := ⟨"各级人民政府、政府统计机构和有关部门以及各单位", "执行国家有关统计资料保密管理的规定", "加强对统计资料的保密管理", []⟩
theorem rule_842985b7e795_26 (x : Record) :
    review check_842985b7e795_26 x = .missing ↔ gap check_842985b7e795_26 x :=
  missing_iff check_842985b7e795_26 x
example : tests check_842985b7e795_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第二十七条（节选）　人力社保、卫生计生、民政、财政等部门应当探索建立符合本市实际的长期护理保险制度，保障失能老年人的长期照料护理需求。
并列两项任务
-/
def check_829fc067c267_27 : Rule := ⟨"人力社保、卫生计生、民政、财政等部门", "探索建立符合本市实际的长期护理保险制度", "保障失能老年人的长期照料护理需求", []⟩
theorem rule_829fc067c267_27 (x : Record) :
    review check_829fc067c267_27 x = .missing ↔ gap check_829fc067c267_27 x :=
  missing_iff check_829fc067c267_27 x
example : tests check_829fc067c267_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第四十一条（节选）　市、区县（自治县）人民政府应当建立和完善激励政策，鼓励、扶持社会力量参与养老服务设施和老年护理机构的建设、运营，提供适应老年人需要的生活服务、日间照料、疾病护理与康复等服务。
并列三项任务
-/
def check_829fc067c267_41 : Rule := ⟨"市、区县（自治县）人民政府", "建立和完善激励政策", "鼓励、扶持社会力量参与养老服务设施和老年护理机构的建设、运营", ["提供适应老年人需要的生活服务、日间照料、疾病护理与康复等服务"]⟩
theorem rule_829fc067c267_41 (x : Record) :
    review check_829fc067c267_41 x = .missing ↔ gap check_829fc067c267_41 x :=
  missing_iff check_829fc067c267_41 x
example : tests check_829fc067c267_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第四十八条（节选）　人力社保部门应当建立养老服务人员劳动报酬指导价位定期发布制度，促进养老服务人员劳动报酬合理增长。
并列两项任务
-/
def check_829fc067c267_48 : Rule := ⟨"人力社保部门", "建立养老服务人员劳动报酬指导价位定期发布制度", "促进养老服务人员劳动报酬合理增长", []⟩
theorem rule_829fc067c267_48 (x : Record) :
    review check_829fc067c267_48 x = .missing ↔ gap check_829fc067c267_48 x :=
  missing_iff check_829fc067c267_48 x
example : tests check_829fc067c267_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第十三条（节选）　市、区县（自治县）人民政府应当建立健全专业监测与群测群防相结合的自然灾害综合监测预警体系，加强对各类自然灾害的常态化监测，提升数字化、精细化动态监测预警能力。
并列三项任务
-/
def check_7204e72cd1df_13 : Rule := ⟨"市、区县（自治县）人民政府", "建立健全专业监测与群测群防相结合的自然灾害综合监测预警体系", "加强对各类自然灾害的常态化监测", ["提升数字化、精细化动态监测预警能力"]⟩
theorem rule_7204e72cd1df_13 (x : Record) :
    review check_7204e72cd1df_13 x = .missing ↔ gap check_7204e72cd1df_13 x :=
  missing_iff check_7204e72cd1df_13 x
example : tests check_7204e72cd1df_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第二十三条（节选）　港口、码头、装卸站、水上服务区、船舶以及有关作业活动单位应当制定防治船舶及其作业活动污染水域环境的应急预案，配备必要的应急救援设备、设施，并定期组织演练。
并列三项任务
-/
def check_f2ca92bce3e8_23 : Rule := ⟨"港口、码头、装卸站、水上服务区、船舶以及有关作业活动单位", "制定防治船舶及其作业活动污染水域环境的应急预案", "配备必要的应急救援设备、设施", ["并定期组织演练"]⟩
theorem rule_f2ca92bce3e8_23 (x : Record) :
    review check_f2ca92bce3e8_23 x = .missing ↔ gap check_f2ca92bce3e8_23 x :=
  missing_iff check_f2ca92bce3e8_23 x
example : tests check_f2ca92bce3e8_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第十二条（节选）　新闻出版、广电等部门应当加强对媒体开展艾滋病防治宣传的引导和监督，提升公众的艾滋病防治意识。
并列两项任务
-/
def check_bf2be12d91e4_12 : Rule := ⟨"新闻出版、广电等部门", "加强对媒体开展艾滋病防治宣传的引导和监督", "提升公众的艾滋病防治意识", []⟩
theorem rule_bf2be12d91e4_12 (x : Record) :
    review check_bf2be12d91e4_12 x = .missing ↔ gap check_bf2be12d91e4_12 x :=
  missing_iff check_bf2be12d91e4_12 x
example : tests check_bf2be12d91e4_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第十三条（节选）　卫生健康、疾病预防控制、药品监管等部门应当组织推广使用安全套，建立和完善安全套供应网络。
并列两项任务
-/
def check_bf2be12d91e4_13 : Rule := ⟨"卫生健康、疾病预防控制、药品监管等部门", "组织推广使用安全套", "建立和完善安全套供应网络", []⟩
theorem rule_bf2be12d91e4_13 (x : Record) :
    review check_bf2be12d91e4_13 x = .missing ↔ gap check_bf2be12d91e4_13 x :=
  missing_iff check_bf2be12d91e4_13 x
example : tests check_bf2be12d91e4_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第十六条（节选）　宣传、网信、公安、文化旅游等部门应当加强对社交媒体、网络平台和社交软件的监管，清理和查处涉黄涉毒违法犯罪活动。
并列两项任务
-/
def check_bf2be12d91e4_16 : Rule := ⟨"宣传、网信、公安、文化旅游等部门", "加强对社交媒体、网络平台和社交软件的监管", "清理和查处涉黄涉毒违法犯罪活动", []⟩
theorem rule_bf2be12d91e4_16 (x : Record) :
    review check_bf2be12d91e4_16 x = .missing ↔ gap check_bf2be12d91e4_16 x :=
  missing_iff check_bf2be12d91e4_16 x
example : tests check_bf2be12d91e4_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第四十二条（节选）　市、区县（自治县）人民政府应当加强艾滋病防治机构和专业队伍建设，健全职业意外感染保障制度，推动实现预防、监测、治疗、救助等艾滋病防治体系的全流程规范化管理。
并列三项任务
-/
def check_bf2be12d91e4_42 : Rule := ⟨"市、区县（自治县）人民政府", "加强艾滋病防治机构和专业队伍建设", "健全职业意外感染保障制度", ["推动实现预防、监测、治疗、救助等艾滋病防治体系的全流程规范化管理"]⟩
theorem rule_bf2be12d91e4_42 (x : Record) :
    review check_bf2be12d91e4_42 x = .missing ↔ gap check_bf2be12d91e4_42 x :=
  missing_iff check_bf2be12d91e4_42 x
example : tests check_bf2be12d91e4_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第十八条（节选）　市、区县（自治县）人民政府应当培育和规范节能服务市场，支持节能服务机构开展节能咨询、设计、评估、检测、审计、认证等服务，培育发展节能服务产业。
并列三项任务
-/
def check_e23e4cd68bef_18 : Rule := ⟨"市、区县（自治县）人民政府", "培育和规范节能服务市场", "支持节能服务机构开展节能咨询、设计、评估、检测、审计、认证等服务", ["培育发展节能服务产业"]⟩
theorem rule_e23e4cd68bef_18 (x : Record) :
    review check_e23e4cd68bef_18 x = .missing ↔ gap check_e23e4cd68bef_18 x :=
  missing_iff check_e23e4cd68bef_18 x
example : tests check_e23e4cd68bef_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第三十条（节选）　农业农村、科技、交通运输等有关部门应当支持、推广在农业生产、农产品加工储运等方面应用节能技术和节能产品，鼓励更新和淘汰高耗能农业机械和渔业船舶。
并列两项任务
-/
def check_e23e4cd68bef_30 : Rule := ⟨"农业农村、科技、交通运输等有关部门", "支持、推广在农业生产、农产品加工储运等方面应用节能技术和节能产品", "鼓励更新和淘汰高耗能农业机械和渔业船舶", []⟩
theorem rule_e23e4cd68bef_30 (x : Record) :
    review check_e23e4cd68bef_30 x = .missing ↔ gap check_e23e4cd68bef_30 x :=
  missing_iff check_e23e4cd68bef_30 x
example : tests check_e23e4cd68bef_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第四条（节选）　市、区县（自治县）人民政府应当采取措施，促进城乡客运服务一体化，提升公共服务均等化水平，保障城乡居民安全、经济、便捷出行。
并列四项任务
-/
def check_054a00526d21_4 : Rule := ⟨"市、区县（自治县）人民政府", "采取措施", "促进城乡客运服务一体化", ["提升公共服务均等化水平", "保障城乡居民安全、经济、便捷出行"]⟩
theorem rule_054a00526d21_4 (x : Record) :
    review check_054a00526d21_4 x = .missing ↔ gap check_054a00526d21_4 x :=
  missing_iff check_054a00526d21_4 x
example : tests check_054a00526d21_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第六十二条（节选）　市、区县（自治县）人民政府应当组织交通、公安等部门建立联合执法机制，依法查处道路运输非法营运等行为，维护道路运输市场秩序。
并列三项任务
-/
def check_054a00526d21_62 : Rule := ⟨"市、区县（自治县）人民政府", "组织交通、公安等部门建立联合执法机制", "依法查处道路运输非法营运等行为", ["维护道路运输市场秩序"]⟩
theorem rule_054a00526d21_62 (x : Record) :
    review check_054a00526d21_62 x = .missing ↔ gap check_054a00526d21_62 x :=
  missing_iff check_054a00526d21_62 x
example : tests check_054a00526d21_62 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第九十三条（节选）　区县（自治县）人民政府及其交通主管部门应当加强组织协调、业务指导、执法监督，建立健全行政处罚协调配合机制，完善评议、考核制度。
并列三项任务
-/
def check_054a00526d21_93 : Rule := ⟨"区县（自治县）人民政府及其交通主管部门", "加强组织协调、业务指导、执法监督", "建立健全行政处罚协调配合机制", ["完善评议、考核制度"]⟩
theorem rule_054a00526d21_93 (x : Record) :
    review check_054a00526d21_93 x = .missing ↔ gap check_054a00526d21_93 x :=
  missing_iff check_054a00526d21_93 x
example : tests check_054a00526d21_93 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第六条（节选）　市、区县（自治县）人民政府、邮政管理部门应当加快培育邮政业新业态和新模式，支持邮政企业、快递企业按照规定探索无人机、无人车等运载工具的场景应用，推动邮政业数字化发展。
并列三项任务
-/
def check_579a902cfc87_6 : Rule := ⟨"市、区县（自治县）人民政府、邮政管理部门", "加快培育邮政业新业态和新模式", "支持邮政企业、快递企业按照规定探索无人机、无人车等运载工具的场景应用", ["推动邮政业数字化发展"]⟩
theorem rule_579a902cfc87_6 (x : Record) :
    review check_579a902cfc87_6 x = .missing ↔ gap check_579a902cfc87_6 x :=
  missing_iff check_579a902cfc87_6 x
example : tests check_579a902cfc87_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第七条（节选）　邮政管理、商务、发展改革、交通、口岸物流、海关等部门应当建立邮件快件进出境协作机制，推动进出境邮件快件便捷通关。
并列两项任务
-/
def check_579a902cfc87_7 : Rule := ⟨"邮政管理、商务、发展改革、交通、口岸物流、海关等部门", "建立邮件快件进出境协作机制", "推动进出境邮件快件便捷通关", []⟩
theorem rule_579a902cfc87_7 (x : Record) :
    review check_579a902cfc87_7 x = .missing ↔ gap check_579a902cfc87_7 x :=
  missing_iff check_579a902cfc87_7 x
example : tests check_579a902cfc87_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第八条（节选）　市、区县（自治县）人民政府及商务、邮政管理等部门应当采取措施，加强邮政业环境污染治理，促进邮政业绿色发展。
并列三项任务
-/
def check_579a902cfc87_8 : Rule := ⟨"市、区县（自治县）人民政府及商务、邮政管理等部门", "采取措施", "加强邮政业环境污染治理", ["促进邮政业绿色发展"]⟩
theorem rule_579a902cfc87_8 (x : Record) :
    review check_579a902cfc87_8 x = .missing ↔ gap check_579a902cfc87_8 x :=
  missing_iff check_579a902cfc87_8 x
example : tests check_579a902cfc87_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第三十九条（节选）　市、区县（自治县）人民政府应当加强水库、堤防护岸、水源等骨干工程和防汛抗旱应急设施的建设和管理，提高防灾抗灾能力。
并列两项任务
-/
def check_fc6ab9ce9327_39 : Rule := ⟨"市、区县（自治县）人民政府", "加强水库、堤防护岸、水源等骨干工程和防汛抗旱应急设施的建设和管理", "提高防灾抗灾能力", []⟩
theorem rule_fc6ab9ce9327_39 (x : Record) :
    review check_fc6ab9ce9327_39 x = .missing ↔ gap check_fc6ab9ce9327_39 x :=
  missing_iff check_fc6ab9ce9327_39 x
example : tests check_fc6ab9ce9327_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文节选
第二十一条（节选）　市、区县（自治县）人民政府应当加强农村村民住宅抗震防灾知识宣传教育，开展农村村民住宅抗震技术研究和工程示范，引导和扶持农村村民抗震安全住宅建设。
并列三项任务
-/
def check_552d0ab6a9d8_21 : Rule := ⟨"市、区县（自治县）人民政府", "加强农村村民住宅抗震防灾知识宣传教育", "开展农村村民住宅抗震技术研究和工程示范", ["引导和扶持农村村民抗震安全住宅建设"]⟩
theorem rule_552d0ab6a9d8_21 (x : Record) :
    review check_552d0ab6a9d8_21 x = .missing ↔ gap check_552d0ab6a9d8_21 x :=
  missing_iff check_552d0ab6a9d8_21 x
example : tests check_552d0ab6a9d8_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文节选
第二十三条（节选）　市、区县（自治县）人民政府应当加强防震减灾宣传教育，提高公民防震减灾意识。
并列两项任务
-/
def check_552d0ab6a9d8_23 : Rule := ⟨"市、区县（自治县）人民政府", "加强防震减灾宣传教育", "提高公民防震减灾意识", []⟩
theorem rule_552d0ab6a9d8_23 (x : Record) :
    review check_552d0ab6a9d8_23 x = .missing ↔ gap check_552d0ab6a9d8_23 x :=
  missing_iff check_552d0ab6a9d8_23 x
example : tests check_552d0ab6a9d8_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文节选
第二十七条（节选）　市、区县（自治县）人民政府应当建立地震应急救援物资、应急处置装备和生活必需品的储备制度，安排抗震救灾资金，保障抗震救灾需要。
并列三项任务
-/
def check_552d0ab6a9d8_27 : Rule := ⟨"市、区县（自治县）人民政府", "建立地震应急救援物资、应急处置装备和生活必需品的储备制度", "安排抗震救灾资金", ["保障抗震救灾需要"]⟩
theorem rule_552d0ab6a9d8_27 (x : Record) :
    review check_552d0ab6a9d8_27 x = .missing ↔ gap check_552d0ab6a9d8_27 x :=
  missing_iff check_552d0ab6a9d8_27 x
example : tests check_552d0ab6a9d8_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市青年创业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831
原文节选
第九条（节选）　市、区县（自治县）人民政府应当建立健全青年创业人才及创业成果评价制度，明确评价主体、标准与程序；
并列两项任务
-/
def check_ea51b41c1ea1_9 : Rule := ⟨"市、区县（自治县）人民政府", "建立健全青年创业人才及创业成果评价制度", "明确评价主体、标准与程序", []⟩
theorem rule_ea51b41c1ea1_9 (x : Record) :
    review check_ea51b41c1ea1_9 x = .missing ↔ gap check_ea51b41c1ea1_9 x :=
  missing_iff check_ea51b41c1ea1_9 x
example : tests check_ea51b41c1ea1_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市青年创业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831
原文节选
第十八条（节选）　市、区县（自治县）人民政府及教育、科技、人力社保等部门应当制定和落实支持大学生创业的政策措施，完善高等学校周边产业布局规划，推进环大学创新创业生态圈建设，建立政产学研用融合平台，促进高等学校、科研机构、企业之间共享创新资源，推动创新创业成果转化。
并列六项任务
-/
def check_ea51b41c1ea1_18 : Rule := ⟨"市、区县（自治县）人民政府及教育、科技、人力社保等部门", "制定和落实支持大学生创业的政策措施", "完善高等学校周边产业布局规划", ["推进环大学创新创业生态圈建设", "建立政产学研用融合平台", "促进高等学校、科研机构、企业之间共享创新资源", "推动创新创业成果转化"]⟩
theorem rule_ea51b41c1ea1_18 (x : Record) :
    review check_ea51b41c1ea1_18 x = .missing ↔ gap check_ea51b41c1ea1_18 x :=
  missing_iff check_ea51b41c1ea1_18 x
example : tests check_ea51b41c1ea1_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市青年创业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831
原文节选
第十九条（节选）　市、区县（自治县）人民政府及其有关部门应当完善扶持政策，加强指导服务，支持高校毕业生、青年科技人员、青年退役军人、青年农民工等返乡入乡创业。
并列三项任务
-/
def check_ea51b41c1ea1_19 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门", "完善扶持政策", "加强指导服务", ["支持高校毕业生、青年科技人员、青年退役军人、青年农民工等返乡入乡创业"]⟩
theorem rule_ea51b41c1ea1_19 (x : Record) :
    review check_ea51b41c1ea1_19 x = .missing ↔ gap check_ea51b41c1ea1_19 x :=
  missing_iff check_ea51b41c1ea1_19 x
example : tests check_ea51b41c1ea1_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第三十六条（节选）　市、区县（自治县）人民政府应当保障专门学校具备完成义务教育教学任务的条件，保障没有完成义务教育的未成年人继续接受义务教育；
并列两项任务
-/
def check_da9d7d22325c_36 : Rule := ⟨"市、区县（自治县）人民政府", "保障专门学校具备完成义务教育教学任务的条件", "保障没有完成义务教育的未成年人继续接受义务教育", []⟩
theorem rule_da9d7d22325c_36 (x : Record) :
    review check_da9d7d22325c_36 x = .missing ↔ gap check_da9d7d22325c_36 x :=
  missing_iff check_da9d7d22325c_36 x
example : tests check_da9d7d22325c_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第四十六条（节选）　市、区县（自治县）人民政府及其有关部门应当加强预防未成年人犯罪工作支持体系建设，培育、引导和规范有关企业事业单位、社会组织、专业服务机构、志愿服务组织等社会力量参与预防未成年人犯罪工作；
并列两项任务
-/
def check_da9d7d22325c_46 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门", "加强预防未成年人犯罪工作支持体系建设", "培育、引导和规范有关企业事业单位、社会组织、专业服务机构、志愿服务组织等社会力量参与预防未成年人犯罪工作", []⟩
theorem rule_da9d7d22325c_46 (x : Record) :
    review check_da9d7d22325c_46 x = .missing ↔ gap check_da9d7d22325c_46 x :=
  missing_iff check_da9d7d22325c_46 x
example : tests check_da9d7d22325c_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第七条（节选）　行业协会应当加强行业自律，推进行业诚信建设，宣传普及食品安全知识，引导食品小作坊和食品摊贩依法生产经营，维护其合法权益。
并列五项任务
-/
def check_979be1d2888f_7 : Rule := ⟨"行业协会", "加强行业自律", "推进行业诚信建设", ["宣传普及食品安全知识", "引导食品小作坊和食品摊贩依法生产经营", "维护其合法权益"]⟩
theorem rule_979be1d2888f_7 (x : Record) :
    review check_979be1d2888f_7 x = .missing ↔ gap check_979be1d2888f_7 x :=
  missing_iff check_979be1d2888f_7 x
example : tests check_979be1d2888f_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第三十四条（节选）　区县（自治县）人民政府应当定期组织食品药品监督管理、市政管理、工商行政管理等有关部门及乡镇人民政府、街道办事处对本行政区域内食品小作坊和食品摊贩的生产经营活动开展综合治理，依法查处违法生产经营行为。
并列两项任务
-/
def check_979be1d2888f_34 : Rule := ⟨"区县（自治县）人民政府", "定期组织食品药品监督管理、市政管理、工商行政管理等有关部门及乡镇人民政府、街道办事处对本行政区域内食品小作坊和食品摊贩的生产经营活动开展综合治理", "依法查处违法生产经营行为", []⟩
theorem rule_979be1d2888f_34 (x : Record) :
    review check_979be1d2888f_34 x = .missing ↔ gap check_979be1d2888f_34 x :=
  missing_iff check_979be1d2888f_34 x
example : tests check_979be1d2888f_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆火锅产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9027e98647ce
原文节选
第八条（节选）　农业农村、商务等部门应当支持火锅食品原料优质供给基地建设，培育地理标志产品，促进种植和养殖基地规模化、标准化、特色化、绿色化发展，提升火锅食品原料供应能力和品质。
并列四项任务
-/
def check_e17ec1af8ed5_8 : Rule := ⟨"农业农村、商务等部门", "支持火锅食品原料优质供给基地建设", "培育地理标志产品", ["促进种植和养殖基地规模化、标准化、特色化、绿色化发展", "提升火锅食品原料供应能力和品质"]⟩
theorem rule_e17ec1af8ed5_8 (x : Record) :
    review check_e17ec1af8ed5_8 x = .missing ↔ gap check_e17ec1af8ed5_8 x :=
  missing_iff check_e17ec1af8ed5_8 x
example : tests check_e17ec1af8ed5_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆火锅产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9027e98647ce
原文节选
第二十条（节选）　市、区县（自治县）人民政府及其有关部门应当加强火锅产业经营者梯度培育，支持个体工商户自愿依法转型为企业，优化中小微企业公共服务，加强规模以上、限额以上企业培育和引进，支持具备条件的企业上市发展。
并列五项任务
-/
def check_e17ec1af8ed5_20 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门", "加强火锅产业经营者梯度培育", "支持个体工商户自愿依法转型为企业", ["优化中小微企业公共服务", "加强规模以上、限额以上企业培育和引进", "支持具备条件的企业上市发展"]⟩
theorem rule_e17ec1af8ed5_20 (x : Record) :
    review check_e17ec1af8ed5_20 x = .missing ↔ gap check_e17ec1af8ed5_20 x :=
  missing_iff check_e17ec1af8ed5_20 x
example : tests check_e17ec1af8ed5_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《重庆火锅产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9027e98647ce
原文节选
第二十二条（节选）　市商务、经济信息、卫生健康、市场监管等部门应当加强重庆火锅相关标准体系建设，推动制定和完善食品原料、制作技艺、风味类型、辣度、麻度等火锅生产经营相关标准。
并列两项任务
-/
def check_e17ec1af8ed5_22 : Rule := ⟨"市商务、经济信息、卫生健康、市场监管等部门", "加强重庆火锅相关标准体系建设", "推动制定和完善食品原料、制作技艺、风味类型、辣度、麻度等火锅生产经营相关标准", []⟩
theorem rule_e17ec1af8ed5_22 (x : Record) :
    review check_e17ec1af8ed5_22 x = .missing ↔ gap check_e17ec1af8ed5_22 x :=
  missing_iff check_e17ec1af8ed5_22 x
example : tests check_e17ec1af8ed5_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
