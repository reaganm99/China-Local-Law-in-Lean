import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第五条（节选）　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，健全地方立法工作机制，发挥在地方立法工作中的主导作用。
并列三项任务
-/
def check_eda75d09a9c1_5 : Rule := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调", "健全地方立法工作机制", ["发挥在地方立法工作中的主导作用"]⟩
theorem rule_eda75d09a9c1_5 (x : Record) :
    review check_eda75d09a9c1_5 x = .missing ↔ gap check_eda75d09a9c1_5 x :=
  missing_iff check_eda75d09a9c1_5 x
example : tests check_eda75d09a9c1_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第五条（节选）　市、县（市、区）人民政府应当建立健全大气污染防治协调机制，组织实施防治工作。
并列两项任务
-/
def check_9baf11b4df71_5 : Rule := ⟨"市、县（市、区）人民政府", "建立健全大气污染防治协调机制", "组织实施防治工作", []⟩
theorem rule_9baf11b4df71_5 (x : Record) :
    review check_9baf11b4df71_5 x = .missing ↔ gap check_9baf11b4df71_5 x :=
  missing_iff check_9baf11b4df71_5 x
example : tests check_9baf11b4df71_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第十九条（节选）　市、县（市、区）人民政府应当加强煤炭质量和煤炭市场秩序的监督管理，鼓励和支持洁净煤技术的开发和推广，促进煤炭清洁高效利用。
并列三项任务
-/
def check_9baf11b4df71_19 : Rule := ⟨"市、县（市、区）人民政府", "加强煤炭质量和煤炭市场秩序的监督管理", "鼓励和支持洁净煤技术的开发和推广", ["促进煤炭清洁高效利用"]⟩
theorem rule_9baf11b4df71_19 (x : Record) :
    review check_9baf11b4df71_19 x = .missing ↔ gap check_9baf11b4df71_19 x :=
  missing_iff check_9baf11b4df71_19 x
example : tests check_9baf11b4df71_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当开展挥发性有机物污染治理，监督检查产生含挥发性有机物废气的生产经营单位达到本省执行的排放控制标准。
并列两项任务
-/
def check_9baf11b4df71_29 : Rule := ⟨"市、县（市、区）人民政府", "开展挥发性有机物污染治理", "监督检查产生含挥发性有机物废气的生产经营单位达到本省执行的排放控制标准", []⟩
theorem rule_9baf11b4df71_29 (x : Record) :
    review check_9baf11b4df71_29 x = .missing ↔ gap check_9baf11b4df71_29 x :=
  missing_iff check_9baf11b4df71_29 x
example : tests check_9baf11b4df71_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当加强对城市核心区域停车场的运营管理，建立完善机动车停车费动态调节机制，实施差异化收费激励政策，鼓励居民绿色出行。
并列四项任务
-/
def check_9baf11b4df71_38 : Rule := ⟨"市、县（市、区）人民政府", "加强对城市核心区域停车场的运营管理", "建立完善机动车停车费动态调节机制", ["实施差异化收费激励政策", "鼓励居民绿色出行"]⟩
theorem rule_9baf11b4df71_38 (x : Record) :
    review check_9baf11b4df71_38 x = .missing ↔ gap check_9baf11b4df71_38 x :=
  missing_iff check_9baf11b4df71_38 x
example : tests check_9baf11b4df71_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第四十一条（节选）　市、县（市、区）人民政府应当加强公共绿地、风景林地、防护绿地、行道树及干道绿化带的绿化建设，规范各类建设项目的配套绿化标准，促进城镇绿化总量增长。
并列三项任务
-/
def check_9baf11b4df71_41 : Rule := ⟨"市、县（市、区）人民政府", "加强公共绿地、风景林地、防护绿地、行道树及干道绿化带的绿化建设", "规范各类建设项目的配套绿化标准", ["促进城镇绿化总量增长"]⟩
theorem rule_9baf11b4df71_41 (x : Record) :
    review check_9baf11b4df71_41 x = .missing ↔ gap check_9baf11b4df71_41 x :=
  missing_iff check_9baf11b4df71_41 x
example : tests check_9baf11b4df71_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《延安市安塞腰鼓保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec03d0490ed6
原文节选
第九条（节选）　市、县（市、区）文化和旅游主管部门应当规范代表性传承人的评审认定标准和程序，加强评估和动态管理，完善退出机制；
并列三项任务
-/
def check_dc808ef86621_9 : Rule := ⟨"市、县（市、区）文化和旅游主管部门", "规范代表性传承人的评审认定标准和程序", "加强评估和动态管理", ["完善退出机制"]⟩
theorem rule_dc808ef86621_9 (x : Record) :
    review check_dc808ef86621_9 x = .missing ↔ gap check_dc808ef86621_9 x :=
  missing_iff check_dc808ef86621_9 x
example : tests check_dc808ef86621_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《延安市安塞腰鼓保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec03d0490ed6
原文节选
第十三条（节选）　市、县（市、区）人民政府应当制定人才扶持政策，创新人才培育模式，建立安塞腰鼓传承人才培养机制。
并列三项任务
-/
def check_dc808ef86621_13 : Rule := ⟨"市、县（市、区）人民政府", "制定人才扶持政策", "创新人才培育模式", ["建立安塞腰鼓传承人才培养机制"]⟩
theorem rule_dc808ef86621_13 (x : Record) :
    review check_dc808ef86621_13 x = .missing ↔ gap check_dc808ef86621_13 x :=
  missing_iff check_dc808ef86621_13 x
example : tests check_dc808ef86621_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《延安市宝塔山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0
原文节选
第十九条（节选）　市人民政府、宝塔区人民政府应当鼓励和支持以宝塔山所承载的革命精神为主题的文艺创作、宣传教育、创意产品开发、对外交流以及文物史料的搜集、整理、出版、陈列等工作，提升宝塔山作为爱国主义、革命传统和延安精神三大教育基地的影响力。
并列两项任务
-/
def check_f598022aefb8_19 : Rule := ⟨"市人民政府、宝塔区人民政府", "鼓励和支持以宝塔山所承载的革命精神为主题的文艺创作、宣传教育、创意产品开发、对外交流以及文物史料的搜集、整理、出版、陈列等工作", "提升宝塔山作为爱国主义、革命传统和延安精神三大教育基地的影响力", []⟩
theorem rule_f598022aefb8_19 (x : Record) :
    review check_f598022aefb8_19 x = .missing ↔ gap check_f598022aefb8_19 x :=
  missing_iff check_f598022aefb8_19 x
example : tests check_f598022aefb8_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《延安市宝塔山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0
原文节选
第二十三条（节选）　市人民政府、宝塔区人民政府应当定期组织自然资源、水务和其他有关部门对宝塔山山体滑坡、崩塌和泥石流隐患进行研判，划定重点防治区，并采取有效措施进行防治。
并列三项任务
-/
def check_f598022aefb8_23 : Rule := ⟨"市人民政府、宝塔区人民政府", "定期组织自然资源、水务和其他有关部门对宝塔山山体滑坡、崩塌和泥石流隐患进行研判", "划定重点防治区", ["并采取有效措施进行防治"]⟩
theorem rule_f598022aefb8_23 (x : Record) :
    review check_f598022aefb8_23 x = .missing ↔ gap check_f598022aefb8_23 x :=
  missing_iff check_f598022aefb8_23 x
example : tests check_f598022aefb8_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第三十七条（节选）　延安革命纪念地管理机构、县（市、区）文物主管部门应当加强对革命文物和革命文献档案史料、口述资料的调查工作，做好馆藏革命文物的认定、定级、建账和建档工作。
并列两项任务
-/
def check_424ec1f04578_37 : Rule := ⟨"延安革命纪念地管理机构、县（市、区）文物主管部门", "加强对革命文物和革命文献档案史料、口述资料的调查工作", "做好馆藏革命文物的认定、定级、建账和建档工作", []⟩
theorem rule_424ec1f04578_37 (x : Record) :
    review check_424ec1f04578_37 x = .missing ↔ gap check_424ec1f04578_37 x :=
  missing_iff check_424ec1f04578_37 x
example : tests check_424ec1f04578_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第十七条（节选）　市、县（区）人民政府应当定期开展延河流域地下水污染状况调查，建立地下水污染防治区划体系，划定地下水污染治理区、防控区和一般保护区。
并列三项任务
-/
def check_58458c5574c3_17 : Rule := ⟨"市、县（区）人民政府", "定期开展延河流域地下水污染状况调查", "建立地下水污染防治区划体系", ["划定地下水污染治理区、防控区和一般保护区"]⟩
theorem rule_58458c5574c3_17 (x : Record) :
    review check_58458c5574c3_17 x = .missing ↔ gap check_58458c5574c3_17 x :=
  missing_iff check_58458c5574c3_17 x
example : tests check_58458c5574c3_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第二十六条（节选）　市、县（区）人民政府应当加强污水收集管网建设和改造，实施雨污分流。
并列两项任务
-/
def check_58458c5574c3_26 : Rule := ⟨"市、县（区）人民政府", "加强污水收集管网建设和改造", "实施雨污分流", []⟩
theorem rule_58458c5574c3_26 (x : Record) :
    review check_58458c5574c3_26 x = .missing ↔ gap check_58458c5574c3_26 x :=
  missing_iff check_58458c5574c3_26 x
example : tests check_58458c5574c3_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《延安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998
原文节选
第二十条（节选）　市、县（市、区）人民政府应当建立多元化海绵城市建设投资融资机制，鼓励吸引社会资本参与海绵城市投资、建设、运营管理。
并列两项任务
-/
def check_4c81fa3ef5d0_20 : Rule := ⟨"市、县（市、区）人民政府", "建立多元化海绵城市建设投资融资机制", "鼓励吸引社会资本参与海绵城市投资、建设、运营管理", []⟩
theorem rule_4c81fa3ef5d0_20 (x : Record) :
    review check_4c81fa3ef5d0_20 x = .missing ↔ gap check_4c81fa3ef5d0_20 x :=
  missing_iff check_4c81fa3ef5d0_20 x
example : tests check_4c81fa3ef5d0_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《延安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998
原文节选
第二十一条（节选）　市、县（市、区）人民政府以及相关部门应当开展海绵城市建设管理人员业务培训，加强人才队伍建设。
并列两项任务
-/
def check_4c81fa3ef5d0_21 : Rule := ⟨"市、县（市、区）人民政府以及相关部门", "开展海绵城市建设管理人员业务培训", "加强人才队伍建设", []⟩
theorem rule_4c81fa3ef5d0_21 (x : Record) :
    review check_4c81fa3ef5d0_21 x = .missing ↔ gap check_4c81fa3ef5d0_21 x :=
  missing_iff check_4c81fa3ef5d0_21 x
example : tests check_4c81fa3ef5d0_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第九条（节选）　市、县（市、区）人民政府应当加强苹果种质资源的普查、保护、开发与利用工作，完善品种选育和示范推广机制。
并列两项任务
-/
def check_3cef652fa6bf_9 : Rule := ⟨"市、县（市、区）人民政府", "加强苹果种质资源的普查、保护、开发与利用工作", "完善品种选育和示范推广机制", []⟩
theorem rule_3cef652fa6bf_9 (x : Record) :
    review check_3cef652fa6bf_9 x = .missing ↔ gap check_3cef652fa6bf_9 x :=
  missing_iff check_3cef652fa6bf_9 x
example : tests check_3cef652fa6bf_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第十二条（节选）　市、县（市、区）人民政府应当引导新建、改建果园优化栽培模式，调整新优品种结构，促进色系、口感、果形、规格差异化发展。
并列三项任务
-/
def check_3cef652fa6bf_12 : Rule := ⟨"市、县（市、区）人民政府", "引导新建、改建果园优化栽培模式", "调整新优品种结构", ["促进色系、口感、果形、规格差异化发展"]⟩
theorem rule_3cef652fa6bf_12 (x : Record) :
    review check_3cef652fa6bf_12 x = .missing ↔ gap check_3cef652fa6bf_12 x :=
  missing_iff check_3cef652fa6bf_12 x
example : tests check_3cef652fa6bf_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第十四条（节选）　市、县（市、区）苹果产业主管部门应当加强对苹果种植过程中农药、肥料等农业投入品使用的管理和指导，推广使用生物有机肥、绿色综合防控技术等，保障苹果质量安全。
并列三项任务
-/
def check_3cef652fa6bf_14 : Rule := ⟨"市、县（市、区）苹果产业主管部门", "加强对苹果种植过程中农药、肥料等农业投入品使用的管理和指导", "推广使用生物有机肥、绿色综合防控技术等", ["保障苹果质量安全"]⟩
theorem rule_3cef652fa6bf_14 (x : Record) :
    review check_3cef652fa6bf_14 x = .missing ↔ gap check_3cef652fa6bf_14 x :=
  missing_iff check_3cef652fa6bf_14 x
example : tests check_3cef652fa6bf_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第三十条（节选）　市、县（市、区）人民政府及其有关部门应当引导支持苹果产业与特色旅游、历史文化、健康养生等产业融合发展，组织开展苹果文化节、采摘节等活动，支持创作苹果文艺作品和文创产品，提升苹果产业建设综合效益。
并列四项任务
-/
def check_3cef652fa6bf_30 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "引导支持苹果产业与特色旅游、历史文化、健康养生等产业融合发展", "组织开展苹果文化节、采摘节等活动", ["支持创作苹果文艺作品和文创产品", "提升苹果产业建设综合效益"]⟩
theorem rule_3cef652fa6bf_30 (x : Record) :
    review check_3cef652fa6bf_30 x = .missing ↔ gap check_3cef652fa6bf_30 x :=
  missing_iff check_3cef652fa6bf_30 x
example : tests check_3cef652fa6bf_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第三十二条（节选）　市、县（市、区）人民政府及其有关部门应当支持和推动苹果加工基地、销售地、集散地和产业园区建设，完善冷库、物流等配套设施和服务功能，推动苹果产业集群集聚发展。
并列三项任务
-/
def check_3cef652fa6bf_32 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "支持和推动苹果加工基地、销售地、集散地和产业园区建设", "完善冷库、物流等配套设施和服务功能", ["推动苹果产业集群集聚发展"]⟩
theorem rule_3cef652fa6bf_32 (x : Record) :
    review check_3cef652fa6bf_32 x = .missing ↔ gap check_3cef652fa6bf_32 x :=
  missing_iff check_3cef652fa6bf_32 x
example : tests check_3cef652fa6bf_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当建立苹果全产业链、全流程数字化大数据平台，支持苹果全产业链与5G、物联网、人工智能、区块链等信息技术融合，推动苹果产业全程自动化、智能化。
并列三项任务
-/
def check_3cef652fa6bf_39 : Rule := ⟨"市、县（市、区）人民政府", "建立苹果全产业链、全流程数字化大数据平台", "支持苹果全产业链与5G、物联网、人工智能、区块链等信息技术融合", ["推动苹果产业全程自动化、智能化"]⟩
theorem rule_3cef652fa6bf_39 (x : Record) :
    review check_3cef652fa6bf_39 x = .missing ↔ gap check_3cef652fa6bf_39 x :=
  missing_iff check_3cef652fa6bf_39 x
example : tests check_3cef652fa6bf_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《延安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342651284118
原文节选
第九条（节选）　市、县（市、区）市场监管部门应当督促中介服务机构严格落实明码标价和收费公示制度，加强对中介服务收费的监督检查，依法查处价格违法行为。
并列三项任务
-/
def check_46148f3ee559_9 : Rule := ⟨"市、县（市、区）市场监管部门", "督促中介服务机构严格落实明码标价和收费公示制度", "加强对中介服务收费的监督检查", ["依法查处价格违法行为"]⟩
theorem rule_46148f3ee559_9 (x : Record) :
    review check_46148f3ee559_9 x = .missing ↔ gap check_46148f3ee559_9 x :=
  missing_iff check_46148f3ee559_9 x
example : tests check_46148f3ee559_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文节选
第十一条（节选）　文化和旅游主管部门应当组织开展陕北民歌资源调查，运用图文、影音等数字化多媒体方式，开展陕北民歌相关资料、口述历史、传承人情况、代表性实物以及技艺的收集归档、记录保存，建立陕北民歌资源数据库和信息共享平台。
并列四项任务
-/
def check_b33a8b7e0bf3_11 : Rule := ⟨"文化和旅游主管部门", "组织开展陕北民歌资源调查", "运用图文、影音等数字化多媒体方式", ["开展陕北民歌相关资料、口述历史、传承人情况、代表性实物以及技艺的收集归档、记录保存", "建立陕北民歌资源数据库和信息共享平台"]⟩
theorem rule_b33a8b7e0bf3_11 (x : Record) :
    review check_b33a8b7e0bf3_11 x = .missing ↔ gap check_b33a8b7e0bf3_11 x :=
  missing_iff check_b33a8b7e0bf3_11 x
example : tests check_b33a8b7e0bf3_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当促进陕北民歌与文化、旅游、体育等产业深度融合，推动陕北民歌创造性转化、创新性发展。
并列两项任务
-/
def check_b33a8b7e0bf3_26 : Rule := ⟨"市、县（市、区）人民政府", "促进陕北民歌与文化、旅游、体育等产业深度融合", "推动陕北民歌创造性转化、创新性发展", []⟩
theorem rule_b33a8b7e0bf3_26 (x : Record) :
    review check_b33a8b7e0bf3_26 x = .missing ↔ gap check_b33a8b7e0bf3_26 x :=
  missing_iff check_b33a8b7e0bf3_26 x
example : tests check_b33a8b7e0bf3_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文节选
第二十九条（节选）　市、县（市、区）文化和旅游、市场监督管理等部门应当加强对陕北民歌演出市场、演出内容的监督管理，保障陕北民歌演出市场健康有序发展。
并列两项任务
-/
def check_b33a8b7e0bf3_29 : Rule := ⟨"市、县（市、区）文化和旅游、市场监督管理等部门", "加强对陕北民歌演出市场、演出内容的监督管理", "保障陕北民歌演出市场健康有序发展", []⟩
theorem rule_b33a8b7e0bf3_29 (x : Record) :
    review check_b33a8b7e0bf3_29 x = .missing ↔ gap check_b33a8b7e0bf3_29 x :=
  missing_iff check_b33a8b7e0bf3_29 x
example : tests check_b33a8b7e0bf3_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当建立热源保障机制和集中供热补贴机制，制定集中供热突发事件应急预案确保集中供热稳定、可持续运行。
并列两项任务
-/
def check_670cafe70ca9_35 : Rule := ⟨"市、县（市、区）人民政府", "建立热源保障机制和集中供热补贴机制", "制定集中供热突发事件应急预案确保集中供热稳定、可持续运行", []⟩
theorem rule_670cafe70ca9_35 (x : Record) :
    review check_670cafe70ca9_35 x = .missing ↔ gap check_670cafe70ca9_35 x :=
  missing_iff check_670cafe70ca9_35 x
example : tests check_670cafe70ca9_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
