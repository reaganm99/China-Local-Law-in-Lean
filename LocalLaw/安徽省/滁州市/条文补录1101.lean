import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《凤阳明中都城和明皇陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101
原文节选
第二十三条（节选）　市、县人民政府应当制定措施，引进和培养与明中都城和明皇陵遗址相关的考古、研究、宣传、旅游、创意、古建筑等专业人才并支持明中都城和明皇陵遗址考古工作站建设。
并列两项任务
-/
def check_71b5291fa827_23 : Rule := ⟨"市、县人民政府", "制定措施", "引进和培养与明中都城和明皇陵遗址相关的考古、研究、宣传、旅游、创意、古建筑等专业人才并支持明中都城和明皇陵遗址考古工作站建设", []⟩
theorem rule_71b5291fa827_23 (x : Record) :
    review check_71b5291fa827_23 x = .missing ↔ gap check_71b5291fa827_23 x :=
  missing_iff check_71b5291fa827_23 x
example : tests check_71b5291fa827_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
原文节选
第十条（节选）　市、县（市、区）人民政府应当制定有利于乡村旅游产业发展的政策措施，推进乡村旅游与农业、文化、科技、体育、健康等产业融合发展。
并列两项任务
-/
def check_6aea984817b4_10 : Rule := ⟨"市、县（市、区）人民政府", "制定有利于乡村旅游产业发展的政策措施", "推进乡村旅游与农业、文化、科技、体育、健康等产业融合发展", []⟩
theorem rule_6aea984817b4_10 (x : Record) :
    review check_6aea984817b4_10 x = .missing ↔ gap check_6aea984817b4_10 x :=
  missing_iff check_6aea984817b4_10 x
example : tests check_6aea984817b4_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
原文节选
第十五条（节选）　市、县（市、区）人民政府应当统筹推进道路、通信、水电、绿化等乡村旅游基础设施建设，完善集散中心、服务驿站、加油站、厕所、停车场、公交车、充电桩、指示标识等乡村旅游配套服务及设施。
并列两项任务
-/
def check_6aea984817b4_15 : Rule := ⟨"市、县（市、区）人民政府", "统筹推进道路、通信、水电、绿化等乡村旅游基础设施建设", "完善集散中心、服务驿站、加油站、厕所、停车场、公交车、充电桩、指示标识等乡村旅游配套服务及设施", []⟩
theorem rule_6aea984817b4_15 (x : Record) :
    review check_6aea984817b4_15 x = .missing ↔ gap check_6aea984817b4_15 x :=
  missing_iff check_6aea984817b4_15 x
example : tests check_6aea984817b4_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
原文节选
第十七条（节选）　市、县（市、区）人民政府应当制定促进乡村旅游投资的政策措施，鼓励和支持社会资本参与乡村旅游资源开发和项目建设。
并列两项任务
-/
def check_6aea984817b4_17 : Rule := ⟨"市、县（市、区）人民政府", "制定促进乡村旅游投资的政策措施", "鼓励和支持社会资本参与乡村旅游资源开发和项目建设", []⟩
theorem rule_6aea984817b4_17 (x : Record) :
    review check_6aea984817b4_17 x = .missing ↔ gap check_6aea984817b4_17 x :=
  missing_iff check_6aea984817b4_17 x
example : tests check_6aea984817b4_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
原文节选
第十九条（节选）　市、县（市、区）人民政府应当建立健全乡村旅游人才培养、引进和使用机制，制定和实施相关激励措施，促进乡村旅游人才队伍建设。
并列三项任务
-/
def check_6aea984817b4_19 : Rule := ⟨"市、县（市、区）人民政府", "建立健全乡村旅游人才培养、引进和使用机制", "制定和实施相关激励措施", ["促进乡村旅游人才队伍建设"]⟩
theorem rule_6aea984817b4_19 (x : Record) :
    review check_6aea984817b4_19 x = .missing ↔ gap check_6aea984817b4_19 x :=
  missing_iff check_6aea984817b4_19 x
example : tests check_6aea984817b4_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
原文节选
第二十七条（节选）　文化和旅游、发展改革、市场监管等部门应当推动乡村旅游诚信体系建设，倡导经营者、从业者文明诚信守法；
并列两项任务
-/
def check_6aea984817b4_27 : Rule := ⟨"文化和旅游、发展改革、市场监管等部门", "推动乡村旅游诚信体系建设", "倡导经营者、从业者文明诚信守法", []⟩
theorem rule_6aea984817b4_27 (x : Record) :
    review check_6aea984817b4_27 x = .missing ↔ gap check_6aea984817b4_27 x :=
  missing_iff check_6aea984817b4_27 x
example : tests check_6aea984817b4_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强与长三角区域城市优化营商环境的交流合作，推进在工作机制和改革举措等方面等高对接，推动市场规则有效衔接和政务服务相互协作，加快实现政务服务标准统一、资质互认、区域通办。
并列四项任务
-/
def check_3a4a2cfe2c46_5 : Rule := ⟨"市、县（市、区）人民政府", "加强与长三角区域城市优化营商环境的交流合作", "推进在工作机制和改革举措等方面等高对接", ["推动市场规则有效衔接和政务服务相互协作", "加快实现政务服务标准统一、资质互认、区域通办"]⟩
theorem rule_3a4a2cfe2c46_5 (x : Record) :
    review check_3a4a2cfe2c46_5 x = .missing ↔ gap check_3a4a2cfe2c46_5 x :=
  missing_iff check_3a4a2cfe2c46_5 x
example : tests check_3a4a2cfe2c46_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第十六条（节选）　市、县（市、区）人民政府应当建立健全融资担保体系，加强货币信贷政策、财政政策和产业政策协调联动，完善银企融资对接、银担全面合作、银税信息共享、融资担保机构风险补偿机制，拓宽企业的直接融资渠道。
并列四项任务
-/
def check_3a4a2cfe2c46_16 : Rule := ⟨"市、县（市、区）人民政府", "建立健全融资担保体系", "加强货币信贷政策、财政政策和产业政策协调联动", ["完善银企融资对接、银担全面合作、银税信息共享、融资担保机构风险补偿机制", "拓宽企业的直接融资渠道"]⟩
theorem rule_3a4a2cfe2c46_16 (x : Record) :
    review check_3a4a2cfe2c46_16 x = .missing ↔ gap check_3a4a2cfe2c46_16 x :=
  missing_iff check_3a4a2cfe2c46_16 x
example : tests check_3a4a2cfe2c46_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第十九条（节选）　市、县（市、区）人民政府应当完善惠企政策直达平台，整合分散在不同部门的惠企政策并及时发布更新，提供一站式网上检索、匹配、申报、兑现服务。
并列三项任务
-/
def check_3a4a2cfe2c46_19 : Rule := ⟨"市、县（市、区）人民政府", "完善惠企政策直达平台", "整合分散在不同部门的惠企政策并及时发布更新", ["提供一站式网上检索、匹配、申报、兑现服务"]⟩
theorem rule_3a4a2cfe2c46_19 (x : Record) :
    review check_3a4a2cfe2c46_19 x = .missing ↔ gap check_3a4a2cfe2c46_19 x :=
  missing_iff check_3a4a2cfe2c46_19 x
example : tests check_3a4a2cfe2c46_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第三十七条（节选）　自然资源和规划、住房和城乡建设、税务等部门应当加强部门协作，实行不动产登记、交易、税费缴纳一窗受理、并行办理。
并列两项任务
-/
def check_3a4a2cfe2c46_37 : Rule := ⟨"自然资源和规划、住房和城乡建设、税务等部门", "加强部门协作", "实行不动产登记、交易、税费缴纳一窗受理、并行办理", []⟩
theorem rule_3a4a2cfe2c46_37 (x : Record) :
    review check_3a4a2cfe2c46_37 x = .missing ↔ gap check_3a4a2cfe2c46_37 x :=
  missing_iff check_3a4a2cfe2c46_37 x
example : tests check_3a4a2cfe2c46_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第八条（节选）　市、县（市、区）人民政府应当统筹区域布局，优化资源配置，发展总部经济，完善光伏产业链建设，构建先进光伏产业生态体系。
并列五项任务
-/
def check_b70f48f99b83_8 : Rule := ⟨"市、县（市、区）人民政府", "统筹区域布局", "优化资源配置", ["发展总部经济", "完善光伏产业链建设", "构建先进光伏产业生态体系"]⟩
theorem rule_b70f48f99b83_8 (x : Record) :
    review check_b70f48f99b83_8 x = .missing ↔ gap check_b70f48f99b83_8 x :=
  missing_iff check_b70f48f99b83_8 x
example : tests check_b70f48f99b83_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第二十条（节选）　市、县（市、区）人民政府应当发展绿色电力资源，落实国家统一大市场要求，推动光伏发电项目有序开发建设，支持分布式光伏用户侧建设光伏发电项目，提升绿色电力发电比例。
并列五项任务
-/
def check_b70f48f99b83_20 : Rule := ⟨"市、县（市、区）人民政府", "发展绿色电力资源", "落实国家统一大市场要求", ["推动光伏发电项目有序开发建设", "支持分布式光伏用户侧建设光伏发电项目", "提升绿色电力发电比例"]⟩
theorem rule_b70f48f99b83_20 (x : Record) :
    review check_b70f48f99b83_20 x = .missing ↔ gap check_b70f48f99b83_20 x :=
  missing_iff check_b70f48f99b83_20 x
example : tests check_b70f48f99b83_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滁州市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f
原文节选
第二十二条（节选）　市、县（市、区）人民政府和有关部门应当支持社会力量通过参资入股、整体租赁、委托管理等方式，建设、运营、管理政府投资的养老机构。
并列两项任务
-/
def check_0b0baaf00115_22 : Rule := ⟨"市、县（市、区）人民政府和有关部门", "支持社会力量通过参资入股、整体租赁、委托管理等方式", "建设、运营、管理政府投资的养老机构", []⟩
theorem rule_0b0baaf00115_22 (x : Record) :
    review check_0b0baaf00115_22 x = .missing ↔ gap check_0b0baaf00115_22 x :=
  missing_iff check_0b0baaf00115_22 x
example : tests check_0b0baaf00115_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滁州市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f
原文节选
第二十七条（节选）　市、县（市、区）人民政府及其卫生健康、医疗保障、民政等部门应当完善医养康养结合政策，建立健全老年健康服务体系，扶持护理型养老机构发展，保障老年人的基本健康养老服务需求。
并列四项任务
-/
def check_0b0baaf00115_27 : Rule := ⟨"市、县（市、区）人民政府及其卫生健康、医疗保障、民政等部门", "完善医养康养结合政策", "建立健全老年健康服务体系", ["扶持护理型养老机构发展", "保障老年人的基本健康养老服务需求"]⟩
theorem rule_0b0baaf00115_27 (x : Record) :
    review check_0b0baaf00115_27 x = .missing ↔ gap check_0b0baaf00115_27 x :=
  missing_iff check_0b0baaf00115_27 x
example : tests check_0b0baaf00115_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滁州市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
原文节选
第七条（节选）　市、县、区人民政府及有关部门应当组织开展饮用水水源保护的宣传教育，普及饮用水水源保护法律法规和科学知识。
并列两项任务
-/
def check_ce9b5e1b2b82_7 : Rule := ⟨"市、县、区人民政府及有关部门", "组织开展饮用水水源保护的宣传教育", "普及饮用水水源保护法律法规和科学知识", []⟩
theorem rule_ce9b5e1b2b82_7 (x : Record) :
    review check_ce9b5e1b2b82_7 x = .missing ↔ gap check_ce9b5e1b2b82_7 x :=
  missing_iff check_ce9b5e1b2b82_7 x
example : tests check_ce9b5e1b2b82_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滁州市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
原文节选
第二十六条（节选）　市、县、区人民政府应当组织编制饮用水水源突发污染事故应急预案，做好物资和技术储备，配备应急处置设施设备、进行应急演练。
并列三项任务
-/
def check_ce9b5e1b2b82_26 : Rule := ⟨"市、县、区人民政府", "组织编制饮用水水源突发污染事故应急预案", "做好物资和技术储备", ["配备应急处置设施设备、进行应急演练"]⟩
theorem rule_ce9b5e1b2b82_26 (x : Record) :
    review check_ce9b5e1b2b82_26 x = .missing ↔ gap check_ce9b5e1b2b82_26 x :=
  missing_iff check_ce9b5e1b2b82_26 x
example : tests check_ce9b5e1b2b82_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滁州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32
原文节选
第六条（节选）　村（居）民委员会等基层群众性自治组织应当加强文明行为宣传和引导，协助开展文明行为促进工作。
并列两项任务
-/
def check_1b32cbeff3d9_6 : Rule := ⟨"村（居）民委员会等基层群众性自治组织", "加强文明行为宣传和引导", "协助开展文明行为促进工作", []⟩
theorem rule_1b32cbeff3d9_6 (x : Record) :
    review check_1b32cbeff3d9_6 x = .missing ↔ gap check_1b32cbeff3d9_6 x :=
  missing_iff check_1b32cbeff3d9_6 x
example : tests check_1b32cbeff3d9_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滁州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32
原文节选
第十三条（节选）　市、县级人民政府应当组织开展文明城市、文明村镇（社区）、文明单位、文明家庭、文明校园等创建活动，建立健全文明行为表彰奖励制度。
并列两项任务
-/
def check_1b32cbeff3d9_13 : Rule := ⟨"市、县级人民政府", "组织开展文明城市、文明村镇（社区）、文明单位、文明家庭、文明校园等创建活动", "建立健全文明行为表彰奖励制度", []⟩
theorem rule_1b32cbeff3d9_13 (x : Record) :
    review check_1b32cbeff3d9_13 x = .missing ↔ gap check_1b32cbeff3d9_13 x :=
  missing_iff check_1b32cbeff3d9_13 x
example : tests check_1b32cbeff3d9_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滁州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32
原文节选
第十九条（节选）　教育行政主管部门和教育机构应当推进文明校园建设，开展文明礼仪、文明行为规范教育，促进学生、儿童养成文明行为习惯；
并列三项任务
-/
def check_1b32cbeff3d9_19 : Rule := ⟨"教育行政主管部门和教育机构", "推进文明校园建设", "开展文明礼仪、文明行为规范教育", ["促进学生、儿童养成文明行为习惯"]⟩
theorem rule_1b32cbeff3d9_19 (x : Record) :
    review check_1b32cbeff3d9_19 x = .missing ↔ gap check_1b32cbeff3d9_19 x :=
  missing_iff check_1b32cbeff3d9_19 x
example : tests check_1b32cbeff3d9_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
原文节选
第十条（节选）　文化主管部门应当组织开展调查，收集文字、图片、音像等相关资料和实物，建立资料库。
并列三项任务
-/
def check_a13211c19c37_10 : Rule := ⟨"文化主管部门", "组织开展调查", "收集文字、图片、音像等相关资料和实物", ["建立资料库"]⟩
theorem rule_a13211c19c37_10 (x : Record) :
    review check_a13211c19c37_10 x = .missing ↔ gap check_a13211c19c37_10 x :=
  missing_iff check_a13211c19c37_10 x
example : tests check_a13211c19c37_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
原文节选
第二十条（节选）　市、县（市、区）人民政府应当加强对非物质文化遗产保护的宣传，提高全社会保护非物质文化遗产的意识。
并列两项任务
-/
def check_a13211c19c37_20 : Rule := ⟨"市、县（市、区）人民政府", "加强对非物质文化遗产保护的宣传", "提高全社会保护非物质文化遗产的意识", []⟩
theorem rule_a13211c19c37_20 (x : Record) :
    review check_a13211c19c37_20 x = .missing ↔ gap check_a13211c19c37_20 x :=
  missing_iff check_a13211c19c37_20 x
example : tests check_a13211c19c37_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
