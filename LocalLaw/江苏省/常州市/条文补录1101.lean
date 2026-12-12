import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《常州市三星村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
原文节选
第九条（节选）　市、金坛区人民政府及其有关部门应当加强三星村遗址保护利用人才队伍建设，建立健全人才培养、使用、评价和激励机制。
并列两项任务
-/
def check_2b711e4313dd_9 : Rule := ⟨"市、金坛区人民政府及其有关部门", "加强三星村遗址保护利用人才队伍建设", "建立健全人才培养、使用、评价和激励机制", []⟩
theorem rule_2b711e4313dd_9 (x : Record) :
    review check_2b711e4313dd_9 x = .missing ↔ gap check_2b711e4313dd_9 x :=
  missing_iff check_2b711e4313dd_9 x
example : tests check_2b711e4313dd_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市三星村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
原文节选
第二十一条（节选）　市、金坛区人民政府及其有关部门应当落实三星村遗址安全责任制，加强对遗址安全的监督管理，提升遗址安全防范水平。
并列三项任务
-/
def check_2b711e4313dd_21 : Rule := ⟨"市、金坛区人民政府及其有关部门", "落实三星村遗址安全责任制", "加强对遗址安全的监督管理", ["提升遗址安全防范水平"]⟩
theorem rule_2b711e4313dd_21 (x : Record) :
    review check_2b711e4313dd_21 x = .missing ↔ gap check_2b711e4313dd_21 x :=
  missing_iff check_2b711e4313dd_21 x
example : tests check_2b711e4313dd_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市三星村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
原文节选
第二十七条（节选）　市、金坛区人民政府及其有关部门应当推进三星村遗址价值内涵的研究和阐释，支持开展与其他遗址的跨区域文化研究和交流。
并列两项任务
-/
def check_2b711e4313dd_27 : Rule := ⟨"市、金坛区人民政府及其有关部门", "推进三星村遗址价值内涵的研究和阐释", "支持开展与其他遗址的跨区域文化研究和交流", []⟩
theorem rule_2b711e4313dd_27 (x : Record) :
    review check_2b711e4313dd_27 x = .missing ↔ gap check_2b711e4313dd_27 x :=
  missing_iff check_2b711e4313dd_27 x
example : tests check_2b711e4313dd_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市三星村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
原文节选
第二十九条（节选）　市、金坛区人民政府及其有关部门和单位应当加强三星村遗址相关知识产权保护，建立相关管理制度，依法查处知识产权侵权行为。
并列三项任务
-/
def check_2b711e4313dd_29 : Rule := ⟨"市、金坛区人民政府及其有关部门和单位", "加强三星村遗址相关知识产权保护", "建立相关管理制度", ["依法查处知识产权侵权行为"]⟩
theorem rule_2b711e4313dd_29 (x : Record) :
    review check_2b711e4313dd_29 x = .missing ↔ gap check_2b711e4313dd_29 x :=
  missing_iff check_2b711e4313dd_29 x
example : tests check_2b711e4313dd_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第十二条（节选）　市、县级市（区）人民政府及其有关部门应当强化规划统筹引领和土地要素支撑，制定完善政策措施，加强产业用地的供应管理与服务，建立健全全周期服务机制。
并列四项任务
-/
def check_1b1079f1390b_12 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "强化规划统筹引领和土地要素支撑", "制定完善政策措施", ["加强产业用地的供应管理与服务", "建立健全全周期服务机制"]⟩
theorem rule_1b1079f1390b_12 (x : Record) :
    review check_1b1079f1390b_12 x = .missing ↔ gap check_1b1079f1390b_12 x :=
  missing_iff check_1b1079f1390b_12 x
example : tests check_1b1079f1390b_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第十七条（节选）　市、县级市（区）人民政府应当完善公共资源交易制度，实行交易目录清单管理，健全出让、转让规则；
并列三项任务
-/
def check_1b1079f1390b_17 : Rule := ⟨"市、县级市（区）人民政府", "完善公共资源交易制度", "实行交易目录清单管理", ["健全出让、转让规则"]⟩
theorem rule_1b1079f1390b_17 (x : Record) :
    review check_1b1079f1390b_17 x = .missing ↔ gap check_1b1079f1390b_17 x :=
  missing_iff check_1b1079f1390b_17 x
example : tests check_1b1079f1390b_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第十八条（节选）　人力资源社会保障部门应当加强人力资源服务信息化建设，及时公布人力资源供给与市场需求信息；
并列两项任务
-/
def check_1b1079f1390b_18 : Rule := ⟨"人力资源社会保障部门", "加强人力资源服务信息化建设", "及时公布人力资源供给与市场需求信息", []⟩
theorem rule_1b1079f1390b_18 (x : Record) :
    review check_1b1079f1390b_18 x = .missing ↔ gap check_1b1079f1390b_18 x :=
  missing_iff check_1b1079f1390b_18 x
example : tests check_1b1079f1390b_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第二十三条（节选）　市、县级市（区）人民政府与人民法院应当建立破产处置协调联动机制，统筹协调解决企业破产过程中的财产处置、风险防范、权益保障等问题。
并列两项任务
-/
def check_1b1079f1390b_23 : Rule := ⟨"市、县级市（区）人民政府与人民法院", "建立破产处置协调联动机制", "统筹协调解决企业破产过程中的财产处置、风险防范、权益保障等问题", []⟩
theorem rule_1b1079f1390b_23 (x : Record) :
    review check_1b1079f1390b_23 x = .missing ↔ gap check_1b1079f1390b_23 x :=
  missing_iff check_1b1079f1390b_23 x
example : tests check_1b1079f1390b_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第二十五条（节选）　市、县级市（区）人民政府应当建立促进民营经济发展工作协调机制，制定完善政策措施，协调解决民营经济发展中的重大问题。
并列三项任务
-/
def check_1b1079f1390b_25 : Rule := ⟨"市、县级市（区）人民政府", "建立促进民营经济发展工作协调机制", "制定完善政策措施", ["协调解决民营经济发展中的重大问题"]⟩
theorem rule_1b1079f1390b_25 (x : Record) :
    review check_1b1079f1390b_25 x = .missing ↔ gap check_1b1079f1390b_25 x :=
  missing_iff check_1b1079f1390b_25 x
example : tests check_1b1079f1390b_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第二十八条（节选）　市人民政府及其有关部门应当统筹建设全市人口、法人、电子证照、社会信用、自然资源和空间地理等基础数据库，建设完善宏观经济、健康医疗、社会保障、生态环保、应急管理、既有建筑等专题数据库。
并列两项任务
-/
def check_1b1079f1390b_28 : Rule := ⟨"市人民政府及其有关部门", "统筹建设全市人口、法人、电子证照、社会信用、自然资源和空间地理等基础数据库", "建设完善宏观经济、健康医疗、社会保障、生态环保、应急管理、既有建筑等专题数据库", []⟩
theorem rule_1b1079f1390b_28 (x : Record) :
    review check_1b1079f1390b_28 x = .missing ↔ gap check_1b1079f1390b_28 x :=
  missing_iff check_1b1079f1390b_28 x
example : tests check_1b1079f1390b_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第三十三条（节选）　税务机关应当加强对经营主体的税收政策宣传辅导和风险提示，提供税收信息和税收政策网上查询、咨询服务。
并列两项任务
-/
def check_1b1079f1390b_33 : Rule := ⟨"税务机关", "加强对经营主体的税收政策宣传辅导和风险提示", "提供税收信息和税收政策网上查询、咨询服务", []⟩
theorem rule_1b1079f1390b_33 (x : Record) :
    review check_1b1079f1390b_33 x = .missing ↔ gap check_1b1079f1390b_33 x :=
  missing_iff check_1b1079f1390b_33 x
example : tests check_1b1079f1390b_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第四十一条（节选）　市、县级市（区）人民政府及其有关部门应当推进绿色制造体系建设，支持建设绿色工厂、开发绿色产品、建设绿色工业园区、打造绿色供应链。
并列两项任务
-/
def check_1b1079f1390b_41 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "推进绿色制造体系建设", "支持建设绿色工厂、开发绿色产品、建设绿色工业园区、打造绿色供应链", []⟩
theorem rule_1b1079f1390b_41 (x : Record) :
    review check_1b1079f1390b_41 x = .missing ↔ gap check_1b1079f1390b_41 x :=
  missing_iff check_1b1079f1390b_41 x
example : tests check_1b1079f1390b_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第四十二条（节选）　市、县级市（区）人民政府应当制定完善政策措施，推进多场景分布式新能源建设，支持建设（近）零碳园区和工厂，推广微电网、虚拟电厂、源网荷储一体化项目等建设和应用。
并列四项任务
-/
def check_1b1079f1390b_42 : Rule := ⟨"市、县级市（区）人民政府", "制定完善政策措施", "推进多场景分布式新能源建设", ["支持建设（近）零碳园区和工厂", "推广微电网、虚拟电厂、源网荷储一体化项目等建设和应用"]⟩
theorem rule_1b1079f1390b_42 (x : Record) :
    review check_1b1079f1390b_42 x = .missing ↔ gap check_1b1079f1390b_42 x :=
  missing_iff check_1b1079f1390b_42 x
example : tests check_1b1079f1390b_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第四十五条（节选）　科学技术、发展改革、工业和信息化、教育等部门应当加快培育绿色技术相关科技创新平台，支持经营主体开展绿色技术创新。
并列两项任务
-/
def check_1b1079f1390b_45 : Rule := ⟨"科学技术、发展改革、工业和信息化、教育等部门", "加快培育绿色技术相关科技创新平台", "支持经营主体开展绿色技术创新", []⟩
theorem rule_1b1079f1390b_45 (x : Record) :
    review check_1b1079f1390b_45 x = .missing ↔ gap check_1b1079f1390b_45 x :=
  missing_iff check_1b1079f1390b_45 x
example : tests check_1b1079f1390b_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第五十条（节选）　市、县级市（区）人民政府及其有关部门应当制定完善相关政策措施，加强对企业文化建设的支持和引导。
并列两项任务
-/
def check_1b1079f1390b_50 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "制定完善相关政策措施", "加强对企业文化建设的支持和引导", []⟩
theorem rule_1b1079f1390b_50 (x : Record) :
    review check_1b1079f1390b_50 x = .missing ↔ gap check_1b1079f1390b_50 x :=
  missing_iff check_1b1079f1390b_50 x
example : tests check_1b1079f1390b_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第五十九条（节选）　市、县级市（区）人民政府及其司法行政部门应当完善公共法律服务体系，整合公共法律服务资源，健全公共法律服务网络，加强法治宣传教育，提升涉企公共法律服务能力和水平。
并列五项任务
-/
def check_1b1079f1390b_59 : Rule := ⟨"市、县级市（区）人民政府及其司法行政部门", "完善公共法律服务体系", "整合公共法律服务资源", ["健全公共法律服务网络", "加强法治宣传教育", "提升涉企公共法律服务能力和水平"]⟩
theorem rule_1b1079f1390b_59 (x : Record) :
    review check_1b1079f1390b_59 x = .missing ↔ gap check_1b1079f1390b_59 x :=
  missing_iff check_1b1079f1390b_59 x
example : tests check_1b1079f1390b_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第三十六条（节选）　市、县级市（区）物业管理主管部门应当加强对物业管理委员会的监督、指导，督促其规范运作。
并列两项任务
-/
def check_b8e68550ffb2_36 : Rule := ⟨"市、县级市（区）物业管理主管部门", "加强对物业管理委员会的监督、指导", "督促其规范运作", []⟩
theorem rule_b8e68550ffb2_36 (x : Record) :
    review check_b8e68550ffb2_36 x = .missing ↔ gap check_b8e68550ffb2_36 x :=
  missing_iff check_b8e68550ffb2_36 x
example : tests check_b8e68550ffb2_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第六十四条（节选）　市、县级市（区）物业管理主管部门应当完善管理制度，建立日常监督检查机制，保障住宅专项维修资金的安全。
并列三项任务
-/
def check_b8e68550ffb2_64 : Rule := ⟨"市、县级市（区）物业管理主管部门", "完善管理制度", "建立日常监督检查机制", ["保障住宅专项维修资金的安全"]⟩
theorem rule_b8e68550ffb2_64 (x : Record) :
    review check_b8e68550ffb2_64 x = .missing ↔ gap check_b8e68550ffb2_64 x :=
  missing_iff check_b8e68550ffb2_64 x
example : tests check_b8e68550ffb2_64 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第十条（节选）　市、县级市（区）人民政府及其有关部门应当支持搭建智能制造展示、交易、交流、合作平台，鼓励智能制造领域企业参加境内外展览展销等活动，加强智能制造相关企业、产品和服务的宣传。
并列三项任务
-/
def check_d736eb92c986_10 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "支持搭建智能制造展示、交易、交流、合作平台", "鼓励智能制造领域企业参加境内外展览展销等活动", ["加强智能制造相关企业、产品和服务的宣传"]⟩
theorem rule_d736eb92c986_10 (x : Record) :
    review check_d736eb92c986_10 x = .missing ↔ gap check_d736eb92c986_10 x :=
  missing_iff check_d736eb92c986_10 x
example : tests check_d736eb92c986_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第十一条（节选）　市人民政府及其有关部门应当推动智能制造领域国际交流合作，构建开放共赢的智能制造生态。
并列两项任务
-/
def check_d736eb92c986_11 : Rule := ⟨"市人民政府及其有关部门", "推动智能制造领域国际交流合作", "构建开放共赢的智能制造生态", []⟩
theorem rule_d736eb92c986_11 (x : Record) :
    review check_d736eb92c986_11 x = .missing ↔ gap check_d736eb92c986_11 x :=
  missing_iff check_d736eb92c986_11 x
example : tests check_d736eb92c986_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第十四条（节选）　市、县级市（区）人民政府及其有关部门应当制定政策，加大智能制造科技投入；
并列两项任务
-/
def check_d736eb92c986_14 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "制定政策", "加大智能制造科技投入", []⟩
theorem rule_d736eb92c986_14 (x : Record) :
    review check_d736eb92c986_14 x = .missing ↔ gap check_d736eb92c986_14 x :=
  missing_iff check_d736eb92c986_14 x
example : tests check_d736eb92c986_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第十六条（节选）　市、县级市（区）人民政府及其有关部门应当统筹智能制造装备产业布局，优化资源配置，支持企业间建立产业链供需对接和配套协作机制。
并列三项任务
-/
def check_d736eb92c986_16 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "统筹智能制造装备产业布局", "优化资源配置", ["支持企业间建立产业链供需对接和配套协作机制"]⟩
theorem rule_d736eb92c986_16 (x : Record) :
    review check_d736eb92c986_16 x = .missing ↔ gap check_d736eb92c986_16 x :=
  missing_iff check_d736eb92c986_16 x
example : tests check_d736eb92c986_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第十七条（节选）　市、县级市（区）人民政府及其有关部门应当制定政策，推进软件产业生态建设，引进和培育先进工业软件企业；
并列三项任务
-/
def check_d736eb92c986_17 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "制定政策", "推进软件产业生态建设", ["引进和培育先进工业软件企业"]⟩
theorem rule_d736eb92c986_17 (x : Record) :
    review check_d736eb92c986_17 x = .missing ↔ gap check_d736eb92c986_17 x :=
  missing_iff check_d736eb92c986_17 x
example : tests check_d736eb92c986_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第十八条（节选）　市、县级市（区）人民政府及其有关部门应当采取措施，引进和培育高水平系统解决方案供应商，宣传推广优秀方案和实践案例。
并列三项任务
-/
def check_d736eb92c986_18 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "采取措施", "引进和培育高水平系统解决方案供应商", ["宣传推广优秀方案和实践案例"]⟩
theorem rule_d736eb92c986_18 (x : Record) :
    review check_d736eb92c986_18 x = .missing ↔ gap check_d736eb92c986_18 x :=
  missing_iff check_d736eb92c986_18 x
example : tests check_d736eb92c986_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第二十一条（节选）　市、县级市（区）人民政府及其有关部门应当建立支持中小企业智能化改造工作机制，制定中小企业智能化改造支持政策。
并列两项任务
-/
def check_d736eb92c986_21 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "建立支持中小企业智能化改造工作机制", "制定中小企业智能化改造支持政策", []⟩
theorem rule_d736eb92c986_21 (x : Record) :
    review check_d736eb92c986_21 x = .missing ↔ gap check_d736eb92c986_21 x :=
  missing_iff check_d736eb92c986_21 x
example : tests check_d736eb92c986_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第二十二条（节选）　市、县级市（区）人民政府及其有关部门应当建立完善智能工厂梯度培育体系，推进智能工厂建设。
并列两项任务
-/
def check_d736eb92c986_22 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "建立完善智能工厂梯度培育体系", "推进智能工厂建设", []⟩
theorem rule_d736eb92c986_22 (x : Record) :
    review check_d736eb92c986_22 x = .missing ↔ gap check_d736eb92c986_22 x :=
  missing_iff check_d736eb92c986_22 x
example : tests check_d736eb92c986_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第二十五条（节选）　工业和信息化、发展改革、市场监督管理等部门应当实施绿色制造工程，支持企业建设数字化能碳管理中心；
并列两项任务
-/
def check_d736eb92c986_25 : Rule := ⟨"工业和信息化、发展改革、市场监督管理等部门", "实施绿色制造工程", "支持企业建设数字化能碳管理中心", []⟩
theorem rule_d736eb92c986_25 (x : Record) :
    review check_d736eb92c986_25 x = .missing ↔ gap check_d736eb92c986_25 x :=
  missing_iff check_d736eb92c986_25 x
example : tests check_d736eb92c986_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第二十七条（节选）　市、县级市（区）人民政府及其有关部门应当推进工业互联网、物联网、新一代移动通信等网络基础设施建设，加强工业数据中心、智能计算中心等算力基础设施建设。
并列两项任务
-/
def check_d736eb92c986_27 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "推进工业互联网、物联网、新一代移动通信等网络基础设施建设", "加强工业数据中心、智能计算中心等算力基础设施建设", []⟩
theorem rule_d736eb92c986_27 (x : Record) :
    review check_d736eb92c986_27 x = .missing ↔ gap check_d736eb92c986_27 x :=
  missing_iff check_d736eb92c986_27 x
example : tests check_d736eb92c986_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第二十八条（节选）　市、县级市（区）人民政府及其有关部门应当推动工业互联网平台体系建设，支持创建国家级、省级重点工业互联网平台。
并列两项任务
-/
def check_d736eb92c986_28 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "推动工业互联网平台体系建设", "支持创建国家级、省级重点工业互联网平台", []⟩
theorem rule_d736eb92c986_28 (x : Record) :
    review check_d736eb92c986_28 x = .missing ↔ gap check_d736eb92c986_28 x :=
  missing_iff check_d736eb92c986_28 x
example : tests check_d736eb92c986_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第三十一条（节选）　市、县级市（区）人民政府及其有关部门应当加强智能制造人才队伍建设，引进和培养智能制造领域的科技创新人才、经营管理人才和技能人才，完善人才培养、选拔评价、激励保障等措施；
并列三项任务
-/
def check_d736eb92c986_31 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "加强智能制造人才队伍建设", "引进和培养智能制造领域的科技创新人才、经营管理人才和技能人才", ["完善人才培养、选拔评价、激励保障等措施"]⟩
theorem rule_d736eb92c986_31 (x : Record) :
    review check_d736eb92c986_31 x = .missing ↔ gap check_d736eb92c986_31 x :=
  missing_iff check_d736eb92c986_31 x
example : tests check_d736eb92c986_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第二十条（节选）　市、县级市（区）人民政府及其有关部门应当推进儿童友好道路交通系统建设，提升儿童出行的安全性、便捷性和舒适性。
并列两项任务
-/
def check_d3c245e3de8e_20 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "推进儿童友好道路交通系统建设", "提升儿童出行的安全性、便捷性和舒适性", []⟩
theorem rule_d3c245e3de8e_20 (x : Record) :
    review check_d3c245e3de8e_20 x = .missing ↔ gap check_d3c245e3de8e_20 x :=
  missing_iff check_d3c245e3de8e_20 x
example : tests check_d3c245e3de8e_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第二十六条（节选）　市、县级市（区）人民政府应当采取规划、土地、住房、财政、信贷、保险、人才等措施，增加功能完善、规模适度、覆盖城乡的普惠托育服务供给。
并列两项任务
-/
def check_d3c245e3de8e_26 : Rule := ⟨"市、县级市（区）人民政府", "采取规划、土地、住房、财政、信贷、保险、人才等措施", "增加功能完善、规模适度、覆盖城乡的普惠托育服务供给", []⟩
theorem rule_d3c245e3de8e_26 (x : Record) :
    review check_d3c245e3de8e_26 x = .missing ↔ gap check_d3c245e3de8e_26 x :=
  missing_iff check_d3c245e3de8e_26 x
example : tests check_d3c245e3de8e_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第二十七条（节选）　市、县级市（区）人民政府应当构建优质均衡的基本公共教育服务体系，完善特殊教育服务机制，健全家庭经济困难学生资助体系，采取措施保障留守儿童、流动儿童、困境儿童、残疾儿童平等享受基本公共教育服务。
并列四项任务
-/
def check_d3c245e3de8e_27 : Rule := ⟨"市、县级市（区）人民政府", "构建优质均衡的基本公共教育服务体系", "完善特殊教育服务机制", ["健全家庭经济困难学生资助体系", "采取措施保障留守儿童、流动儿童、困境儿童、残疾儿童平等享受基本公共教育服务"]⟩
theorem rule_d3c245e3de8e_27 (x : Record) :
    review check_d3c245e3de8e_27 x = .missing ↔ gap check_d3c245e3de8e_27 x :=
  missing_iff check_d3c245e3de8e_27 x
example : tests check_d3c245e3de8e_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第二十九条（节选）　教育、卫生健康等部门应当加强儿童心理健康和精神卫生教育，构建儿童心理健康教育、咨询服务、评估治疗、危机干预和心理援助公共服务网络，建立儿童心理问题早期发现和及时干预机制，做好心理治疗、心理危机干预以及精神障碍早期识别和诊断治疗等工作。
并列四项任务
-/
def check_d3c245e3de8e_29 : Rule := ⟨"教育、卫生健康等部门", "加强儿童心理健康和精神卫生教育", "构建儿童心理健康教育、咨询服务、评估治疗、危机干预和心理援助公共服务网络", ["建立儿童心理问题早期发现和及时干预机制", "做好心理治疗、心理危机干预以及精神障碍早期识别和诊断治疗等工作"]⟩
theorem rule_d3c245e3de8e_29 (x : Record) :
    review check_d3c245e3de8e_29 x = .missing ↔ gap check_d3c245e3de8e_29 x :=
  missing_iff check_d3c245e3de8e_29 x
example : tests check_d3c245e3de8e_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第四十一条（节选）　市、县级市（区）人民政府应当建立与经济社会发展水平相适应的儿童友好城市建设投入保障机制，发展普惠性儿童服务。
并列两项任务
-/
def check_d3c245e3de8e_41 : Rule := ⟨"市、县级市（区）人民政府", "建立与经济社会发展水平相适应的儿童友好城市建设投入保障机制", "发展普惠性儿童服务", []⟩
theorem rule_d3c245e3de8e_41 (x : Record) :
    review check_d3c245e3de8e_41 x = .missing ↔ gap check_d3c245e3de8e_41 x :=
  missing_iff check_d3c245e3de8e_41 x
example : tests check_d3c245e3de8e_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第四十二条（节选）　市、县级市（区）人民政府及其有关部门和单位应当加强儿童发展各领域专业人才队伍建设，制定并实施人才培养和职业培训规划，建立人才激励机制，提升专业化、规范化水平。
并列四项任务
-/
def check_d3c245e3de8e_42 : Rule := ⟨"市、县级市（区）人民政府及其有关部门和单位", "加强儿童发展各领域专业人才队伍建设", "制定并实施人才培养和职业培训规划", ["建立人才激励机制", "提升专业化、规范化水平"]⟩
theorem rule_d3c245e3de8e_42 (x : Record) :
    review check_d3c245e3de8e_42 x = .missing ↔ gap check_d3c245e3de8e_42 x :=
  missing_iff check_d3c245e3de8e_42 x
example : tests check_d3c245e3de8e_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第四十二条（节选）　市、县级市（区）人民政府应当组织交通运输等主管部门制定公共汽车客运突发事件应急预案，建立应急联动处置机制，协调、解决公共汽车客运安全方面的重大问题。
并列三项任务
-/
def check_f610e5a9c0ba_42 : Rule := ⟨"市、县级市（区）人民政府", "组织交通运输等主管部门制定公共汽车客运突发事件应急预案", "建立应急联动处置机制", ["协调、解决公共汽车客运安全方面的重大问题"]⟩
theorem rule_f610e5a9c0ba_42 (x : Record) :
    review check_f610e5a9c0ba_42 x = .missing ↔ gap check_f610e5a9c0ba_42 x :=
  missing_iff check_f610e5a9c0ba_42 x
example : tests check_f610e5a9c0ba_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第八条（节选）　市、县级市（区）人民政府以及相关部门和机构应当开展劳动教育宣传活动，引导全社会积极开展劳动教育工作。
并列两项任务
-/
def check_7164a3c0e01f_8 : Rule := ⟨"市、县级市（区）人民政府以及相关部门和机构", "开展劳动教育宣传活动", "引导全社会积极开展劳动教育工作", []⟩
theorem rule_7164a3c0e01f_8 (x : Record) :
    review check_7164a3c0e01f_8 x = .missing ↔ gap check_7164a3c0e01f_8 x :=
  missing_iff check_7164a3c0e01f_8 x
example : tests check_7164a3c0e01f_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第三十七条（节选）　市、县级市（区）人民政府应当加强对劳动教育经费的保障，推动校内劳动教育场所和校外劳动教育实践基地建设，组织教育行政部门和有关部门、单位加强学校劳动教育设施标准化建设，建立学校劳动教育器材、耗材补充机制。
并列四项任务
-/
def check_7164a3c0e01f_37 : Rule := ⟨"市、县级市（区）人民政府", "加强对劳动教育经费的保障", "推动校内劳动教育场所和校外劳动教育实践基地建设", ["组织教育行政部门和有关部门、单位加强学校劳动教育设施标准化建设", "建立学校劳动教育器材、耗材补充机制"]⟩
theorem rule_7164a3c0e01f_37 (x : Record) :
    review check_7164a3c0e01f_37 x = .missing ↔ gap check_7164a3c0e01f_37 x :=
  missing_iff check_7164a3c0e01f_37 x
example : tests check_7164a3c0e01f_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第三十九条（节选）　教育科学研究机构应当配备劳动教育教研员，履行推进课程教学改革、教学诊断与改进、课程教学资源建设、培育推广优秀教学成果等劳动教育研究指导职责。
并列两项任务
-/
def check_7164a3c0e01f_39 : Rule := ⟨"教育科学研究机构", "配备劳动教育教研员", "履行推进课程教学改革、教学诊断与改进、课程教学资源建设、培育推广优秀教学成果等劳动教育研究指导职责", []⟩
theorem rule_7164a3c0e01f_39 (x : Record) :
    review check_7164a3c0e01f_39 x = .missing ↔ gap check_7164a3c0e01f_39 x :=
  missing_iff check_7164a3c0e01f_39 x
example : tests check_7164a3c0e01f_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第四十四条（节选）　教育行政部门应当制定并组织、指导和督促学校、劳动教育实践基地制定劳动教育安全事件应急预案，加强应急准备、人员培训和应急演练，开展应急处置、应急救援和事后恢复等工作。
并列三项任务
-/
def check_7164a3c0e01f_44 : Rule := ⟨"教育行政部门", "制定并组织、指导和督促学校、劳动教育实践基地制定劳动教育安全事件应急预案", "加强应急准备、人员培训和应急演练", ["开展应急处置、应急救援和事后恢复等工作"]⟩
theorem rule_7164a3c0e01f_44 (x : Record) :
    review check_7164a3c0e01f_44 x = .missing ↔ gap check_7164a3c0e01f_44 x :=
  missing_iff check_7164a3c0e01f_44 x
example : tests check_7164a3c0e01f_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第五十八条（节选）　市、辖市（区）人民政府应当组织开展市民公开课、专题报告、名家讲座、公益体验等多种形式的宣传，普及历史文化名城保护的相关知识。
并列两项任务
-/
def check_b939f66f4944_58 : Rule := ⟨"市、辖市（区）人民政府", "组织开展市民公开课、专题报告、名家讲座、公益体验等多种形式的宣传", "普及历史文化名城保护的相关知识", []⟩
theorem rule_b939f66f4944_58 (x : Record) :
    review check_b939f66f4944_58 x = .missing ↔ gap check_b939f66f4944_58 x :=
  missing_iff check_b939f66f4944_58 x
example : tests check_b939f66f4944_58 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第五十九条（节选）　教育行政主管部门和学校应当保护学校自身发展中形成的历史文化资源，建立多方参与的保护决策机制；
并列两项任务
-/
def check_b939f66f4944_59 : Rule := ⟨"教育行政主管部门和学校", "保护学校自身发展中形成的历史文化资源", "建立多方参与的保护决策机制", []⟩
theorem rule_b939f66f4944_59 (x : Record) :
    review check_b939f66f4944_59 x = .missing ↔ gap check_b939f66f4944_59 x :=
  missing_iff check_b939f66f4944_59 x
example : tests check_b939f66f4944_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第三十条（节选）　市、县级市（区）人民政府应当加强对地下管线安全运行管理工作的领导，组织相关部门开展地下管线安全检查和专项整治，推进城市生命线综合监管和智慧监测，建立风险监测、分析预警、联动处置机制。
并列四项任务
-/
def check_365cc74902ec_30 : Rule := ⟨"市、县级市（区）人民政府", "加强对地下管线安全运行管理工作的领导", "组织相关部门开展地下管线安全检查和专项整治", ["推进城市生命线综合监管和智慧监测", "建立风险监测、分析预警、联动处置机制"]⟩
theorem rule_365cc74902ec_30 (x : Record) :
    review check_365cc74902ec_30 x = .missing ↔ gap check_365cc74902ec_30 x :=
  missing_iff check_365cc74902ec_30 x
example : tests check_365cc74902ec_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第三十一条（节选）　管线行业主管部门应当加强对本行业地下管线安全运行的监督管理，组织开展地下管线运行维护专项检查、安全隐患排查治理；
并列两项任务
-/
def check_365cc74902ec_31 : Rule := ⟨"管线行业主管部门", "加强对本行业地下管线安全运行的监督管理", "组织开展地下管线运行维护专项检查、安全隐患排查治理", []⟩
theorem rule_365cc74902ec_31 (x : Record) :
    review check_365cc74902ec_31 x = .missing ↔ gap check_365cc74902ec_31 x :=
  missing_iff check_365cc74902ec_31 x
example : tests check_365cc74902ec_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文节选
第十八条（节选）　市、辖市（区）人民政府应当建立绿化废弃物收集、运输和处置体系，鼓励社会资本参与建设运行，促进绿化废弃物资源化、无害化利用。
并列三项任务
-/
def check_262b98132db9_18 : Rule := ⟨"市、辖市（区）人民政府", "建立绿化废弃物收集、运输和处置体系", "鼓励社会资本参与建设运行", ["促进绿化废弃物资源化、无害化利用"]⟩
theorem rule_262b98132db9_18 (x : Record) :
    review check_262b98132db9_18 x = .missing ↔ gap check_262b98132db9_18 x :=
  missing_iff check_262b98132db9_18 x
example : tests check_262b98132db9_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第二十二条（节选）　市、县级市（区）人民政府应当建立养老服务指导中心，整合养老服务、医疗卫生等资源，统筹推进覆盖城乡的综合性养老服务中心、居家养老服务站建设，完善居家养老服务网络。
并列四项任务
-/
def check_6849e1409f67_22 : Rule := ⟨"市、县级市（区）人民政府", "建立养老服务指导中心", "整合养老服务、医疗卫生等资源", ["统筹推进覆盖城乡的综合性养老服务中心、居家养老服务站建设", "完善居家养老服务网络"]⟩
theorem rule_6849e1409f67_22 (x : Record) :
    review check_6849e1409f67_22 x = .missing ↔ gap check_6849e1409f67_22 x :=
  missing_iff check_6849e1409f67_22 x
example : tests check_6849e1409f67_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第三十一条（节选）　市、县级市（区）人民政府以及国有资产监督管理机构应当推动国有经济对普惠养老的支持，支持国有经济在养老基础设施领域布局，引导国有资本培育发展以普惠养老服务为主责主业的国有企业。
并列三项任务
-/
def check_6849e1409f67_31 : Rule := ⟨"市、县级市（区）人民政府以及国有资产监督管理机构", "推动国有经济对普惠养老的支持", "支持国有经济在养老基础设施领域布局", ["引导国有资本培育发展以普惠养老服务为主责主业的国有企业"]⟩
theorem rule_6849e1409f67_31 (x : Record) :
    review check_6849e1409f67_31 x = .missing ↔ gap check_6849e1409f67_31 x :=
  missing_iff check_6849e1409f67_31 x
example : tests check_6849e1409f67_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第四十六条（节选）　市、县级市（区）人民政府及其有关部门应当建立养老服务人才培养工作机制，完善养老服务人才培养、使用、评价和激励措施。
并列两项任务
-/
def check_6849e1409f67_46 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "建立养老服务人才培养工作机制", "完善养老服务人才培养、使用、评价和激励措施", []⟩
theorem rule_6849e1409f67_46 (x : Record) :
    review check_6849e1409f67_46 x = .missing ↔ gap check_6849e1409f67_46 x :=
  missing_iff check_6849e1409f67_46 x
example : tests check_6849e1409f67_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第四十八条（节选）　市人民政府以及市民政部门应当建立本市区域内养老服务的协同机制，强化区域养老服务政策的统筹协调和养老服务资源的统筹管理。
并列两项任务
-/
def check_6849e1409f67_48 : Rule := ⟨"市人民政府以及市民政部门", "建立本市区域内养老服务的协同机制", "强化区域养老服务政策的统筹协调和养老服务资源的统筹管理", []⟩
theorem rule_6849e1409f67_48 (x : Record) :
    review check_6849e1409f67_48 x = .missing ↔ gap check_6849e1409f67_48 x :=
  missing_iff check_6849e1409f67_48 x
example : tests check_6849e1409f67_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第四十九条（节选）　市人民政府应当建立全市统一的智慧养老管理服务平台，整合养老服务信息与户籍、医疗、社会保险、社会救助、老年人健康数据等信息，推动跨部门信息共享和工作协同；
并列三项任务
-/
def check_6849e1409f67_49 : Rule := ⟨"市人民政府", "建立全市统一的智慧养老管理服务平台", "整合养老服务信息与户籍、医疗、社会保险、社会救助、老年人健康数据等信息", ["推动跨部门信息共享和工作协同"]⟩
theorem rule_6849e1409f67_49 (x : Record) :
    review check_6849e1409f67_49 x = .missing ↔ gap check_6849e1409f67_49 x :=
  missing_iff check_6849e1409f67_49 x
example : tests check_6849e1409f67_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第二十九条（节选）　住房城乡建设主管部门应当加大居民住宅建设工程外墙外保温系统质量监督抽查力度，督促责任主体严格落实工程质量安全责任和作业现场安全管控要求。
并列两项任务
-/
def check_245a87d91a38_29 : Rule := ⟨"住房城乡建设主管部门", "加大居民住宅建设工程外墙外保温系统质量监督抽查力度", "督促责任主体严格落实工程质量安全责任和作业现场安全管控要求", []⟩
theorem rule_245a87d91a38_29 (x : Record) :
    review check_245a87d91a38_29 x = .missing ↔ gap check_245a87d91a38_29 x :=
  missing_iff check_245a87d91a38_29 x
example : tests check_245a87d91a38_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第三十八条（节选）　市、县级市（区）人民政府应当组织消防救援、公安、住房城乡建设、城市管理等部门以及镇人民政府、街道办事处，建立居民住宅区消防安全协作联动机制，加强消防工作统筹协调，推进协同共管。
并列四项任务
-/
def check_245a87d91a38_38 : Rule := ⟨"市、县级市（区）人民政府", "组织消防救援、公安、住房城乡建设、城市管理等部门以及镇人民政府、街道办事处", "建立居民住宅区消防安全协作联动机制", ["加强消防工作统筹协调", "推进协同共管"]⟩
theorem rule_245a87d91a38_38 (x : Record) :
    review check_245a87d91a38_38 x = .missing ↔ gap check_245a87d91a38_38 x :=
  missing_iff check_245a87d91a38_38 x
example : tests check_245a87d91a38_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第二十六条（节选）　市、县级市（区）人民政府及相关部门、精神文明建设指导机构应当建立长效机制，做好文明城市建设工作，培育精神文明建设特色品牌。
并列三项任务
-/
def check_7972025b1b45_26 : Rule := ⟨"市、县级市（区）人民政府及相关部门、精神文明建设指导机构", "建立长效机制", "做好文明城市建设工作", ["培育精神文明建设特色品牌"]⟩
theorem rule_7972025b1b45_26 (x : Record) :
    review check_7972025b1b45_26 x = .missing ↔ gap check_7972025b1b45_26 x :=
  missing_iff check_7972025b1b45_26 x
example : tests check_7972025b1b45_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第十三条（节选）　市、县级市（区）人民政府应当统筹区域布局，优化资源配置，推动新能源产业集聚集群发展；
并列三项任务
-/
def check_5e1a84009411_13 : Rule := ⟨"市、县级市（区）人民政府", "统筹区域布局", "优化资源配置", ["推动新能源产业集聚集群发展"]⟩
theorem rule_5e1a84009411_13 (x : Record) :
    review check_5e1a84009411_13 x = .missing ↔ gap check_5e1a84009411_13 x :=
  missing_iff check_5e1a84009411_13 x
example : tests check_5e1a84009411_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第十九条（节选）　市、县级市（区）人民政府应当推动新一代信息技术与新能源产业融合发展，提升企业在设计、生产、管理和服务等各环节的数字化、智能化水平。
并列两项任务
-/
def check_5e1a84009411_19 : Rule := ⟨"市、县级市（区）人民政府", "推动新一代信息技术与新能源产业融合发展", "提升企业在设计、生产、管理和服务等各环节的数字化、智能化水平", []⟩
theorem rule_5e1a84009411_19 (x : Record) :
    review check_5e1a84009411_19 x = .missing ↔ gap check_5e1a84009411_19 x :=
  missing_iff check_5e1a84009411_19 x
example : tests check_5e1a84009411_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第二十一条（节选）　市场监督管理部门应当加强对新能源产业标准体系建设的服务和指导，推动地方标准上升为国家标准、行业标准。
并列两项任务
-/
def check_5e1a84009411_21 : Rule := ⟨"市场监督管理部门", "加强对新能源产业标准体系建设的服务和指导", "推动地方标准上升为国家标准、行业标准", []⟩
theorem rule_5e1a84009411_21 (x : Record) :
    review check_5e1a84009411_21 x = .missing ↔ gap check_5e1a84009411_21 x :=
  missing_iff check_5e1a84009411_21 x
example : tests check_5e1a84009411_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第二十五条（节选）　市、县级市（区）人民政府及其有关部门应当发挥新能源产业集聚优势，鼓励国际合作园区围绕新能源产业开展国际合作，吸引国内外新能源企业在本市设立企业总部和功能性机构；
并列三项任务
-/
def check_5e1a84009411_25 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "发挥新能源产业集聚优势", "鼓励国际合作园区围绕新能源产业开展国际合作", ["吸引国内外新能源企业在本市设立企业总部和功能性机构"]⟩
theorem rule_5e1a84009411_25 (x : Record) :
    review check_5e1a84009411_25 x = .missing ↔ gap check_5e1a84009411_25 x :=
  missing_iff check_5e1a84009411_25 x
example : tests check_5e1a84009411_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第二十八条（节选）　市、县级市（区）人民政府及其有关部门应当发挥企业在新能源技术创新中的主体作用，推进各类创新要素向企业集聚，提高企业技术创新能力。
并列三项任务
-/
def check_5e1a84009411_28 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "发挥企业在新能源技术创新中的主体作用", "推进各类创新要素向企业集聚", ["提高企业技术创新能力"]⟩
theorem rule_5e1a84009411_28 (x : Record) :
    review check_5e1a84009411_28 x = .missing ↔ gap check_5e1a84009411_28 x :=
  missing_iff check_5e1a84009411_28 x
example : tests check_5e1a84009411_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第三十一条（节选）　市、县级市（区）人民政府及其有关部门应当建立与新能源产业发展需要相匹配的人才激励机制，加强新能源产业高层次、高技能人才的培养和引进，支持高层次、高技能人才在企业、科创平台和高等学校、职业学校、科研机构之间双岗互聘。
并列三项任务
-/
def check_5e1a84009411_31 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "建立与新能源产业发展需要相匹配的人才激励机制", "加强新能源产业高层次、高技能人才的培养和引进", ["支持高层次、高技能人才在企业、科创平台和高等学校、职业学校、科研机构之间双岗互聘"]⟩
theorem rule_5e1a84009411_31 (x : Record) :
    review check_5e1a84009411_31 x = .missing ↔ gap check_5e1a84009411_31 x :=
  missing_iff check_5e1a84009411_31 x
example : tests check_5e1a84009411_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第四十四条（节选）　市、县级市（区）人民政府及其有关部门应当支持车联网和智能网联汽车发展，推进车联网技术和产品的运用，鼓励支持企业等相关主体依法开展智能网联汽车道路测试、示范应用、商业运营等活动。
并列三项任务
-/
def check_5e1a84009411_44 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "支持车联网和智能网联汽车发展", "推进车联网技术和产品的运用", ["鼓励支持企业等相关主体依法开展智能网联汽车道路测试、示范应用、商业运营等活动"]⟩
theorem rule_5e1a84009411_44 (x : Record) :
    review check_5e1a84009411_44 x = .missing ↔ gap check_5e1a84009411_44 x :=
  missing_iff check_5e1a84009411_44 x
example : tests check_5e1a84009411_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第四十六条（节选）　市、县级市（区）人民政府及其有关部门应当及时公开新能源产业发展有关的政务信息、科技信息和服务信息，开展政策咨询，加强对新能源企业的指导。
并列三项任务
-/
def check_5e1a84009411_46 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "及时公开新能源产业发展有关的政务信息、科技信息和服务信息", "开展政策咨询", ["加强对新能源企业的指导"]⟩
theorem rule_5e1a84009411_46 (x : Record) :
    review check_5e1a84009411_46 x = .missing ↔ gap check_5e1a84009411_46 x :=
  missing_iff check_5e1a84009411_46 x
example : tests check_5e1a84009411_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第五十一条（节选）　知识产权主管部门以及有关部门应当推进知识产权强链工程的实施，完善高价值专利培育的体制机制，推动新能源领域专利导航，组织开展中小企业知识产权托管服务，培育知识产权交易市场。
并列五项任务
-/
def check_5e1a84009411_51 : Rule := ⟨"知识产权主管部门以及有关部门", "推进知识产权强链工程的实施", "完善高价值专利培育的体制机制", ["推动新能源领域专利导航", "组织开展中小企业知识产权托管服务", "培育知识产权交易市场"]⟩
theorem rule_5e1a84009411_51 (x : Record) :
    review check_5e1a84009411_51 x = .missing ↔ gap check_5e1a84009411_51 x :=
  missing_iff check_5e1a84009411_51 x
example : tests check_5e1a84009411_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第十二条（节选）　市、辖市（区）人民政府应当统筹推进旅游度假区建设，制定旅游度假区相关扶持政策，优化度假区业态，提升度假区品质，推动创建更多国家级和省级旅游度假区。
并列五项任务
-/
def check_e3a47bcb1548_12 : Rule := ⟨"市、辖市（区）人民政府", "统筹推进旅游度假区建设", "制定旅游度假区相关扶持政策", ["优化度假区业态", "提升度假区品质", "推动创建更多国家级和省级旅游度假区"]⟩
theorem rule_e3a47bcb1548_12 (x : Record) :
    review check_e3a47bcb1548_12 x = .missing ↔ gap check_e3a47bcb1548_12 x :=
  missing_iff check_e3a47bcb1548_12 x
example : tests check_e3a47bcb1548_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第十五条（节选）　市、辖市（区）人民政府应当加强对近园、未园、意园、约园等江南古典园林的保护和修缮，鼓励和支持开发具有常州特色的江南园林旅游产品。
并列两项任务
-/
def check_e3a47bcb1548_15 : Rule := ⟨"市、辖市（区）人民政府", "加强对近园、未园、意园、约园等江南古典园林的保护和修缮", "鼓励和支持开发具有常州特色的江南园林旅游产品", []⟩
theorem rule_e3a47bcb1548_15 (x : Record) :
    review check_e3a47bcb1548_15 x = .missing ↔ gap check_e3a47bcb1548_15 x :=
  missing_iff check_e3a47bcb1548_15 x
example : tests check_e3a47bcb1548_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第十六条（节选）　旅游主管部门应当指导开发红色旅游景区和红色旅游线路，培育红色旅游品牌。
并列两项任务
-/
def check_e3a47bcb1548_16 : Rule := ⟨"旅游主管部门", "指导开发红色旅游景区和红色旅游线路", "培育红色旅游品牌", []⟩
theorem rule_e3a47bcb1548_16 (x : Record) :
    review check_e3a47bcb1548_16 x = .missing ↔ gap check_e3a47bcb1548_16 x :=
  missing_iff check_e3a47bcb1548_16 x
example : tests check_e3a47bcb1548_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第十七条（节选）　市、辖市（区）人民政府应当统筹推进乡村旅游发展，鼓励和支持依托特色小镇、传统村落、特色田园乡村、美丽乡村建设等发展乡村旅游。
并列两项任务
-/
def check_e3a47bcb1548_17 : Rule := ⟨"市、辖市（区）人民政府", "统筹推进乡村旅游发展", "鼓励和支持依托特色小镇、传统村落、特色田园乡村、美丽乡村建设等发展乡村旅游", []⟩
theorem rule_e3a47bcb1548_17 (x : Record) :
    review check_e3a47bcb1548_17 x = .missing ↔ gap check_e3a47bcb1548_17 x :=
  missing_iff check_e3a47bcb1548_17 x
example : tests check_e3a47bcb1548_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第十八条（节选）　工业和信息化主管部门应当加强对工业文化资源的研究与挖掘，推动工业遗产资源保护利用政策的制定。
并列两项任务
-/
def check_e3a47bcb1548_18 : Rule := ⟨"工业和信息化主管部门", "加强对工业文化资源的研究与挖掘", "推动工业遗产资源保护利用政策的制定", []⟩
theorem rule_e3a47bcb1548_18 (x : Record) :
    review check_e3a47bcb1548_18 x = .missing ↔ gap check_e3a47bcb1548_18 x :=
  missing_iff check_e3a47bcb1548_18 x
example : tests check_e3a47bcb1548_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第二十条（节选）　旅游主管部门应当制定激励政策，鼓励国内和国外旅游者来本市开展各类主题研学旅行活动。
并列两项任务
-/
def check_e3a47bcb1548_20 : Rule := ⟨"旅游主管部门", "制定激励政策", "鼓励国内和国外旅游者来本市开展各类主题研学旅行活动", []⟩
theorem rule_e3a47bcb1548_20 (x : Record) :
    review check_e3a47bcb1548_20 x = .missing ↔ gap check_e3a47bcb1548_20 x :=
  missing_iff check_e3a47bcb1548_20 x
example : tests check_e3a47bcb1548_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第二十四条（节选）　市、辖市（区）人民政府以及相关部门应当扶持地方特色餐饮，推进建设特色餐饮集聚区。
并列两项任务
-/
def check_e3a47bcb1548_24 : Rule := ⟨"市、辖市（区）人民政府以及相关部门", "扶持地方特色餐饮", "推进建设特色餐饮集聚区", []⟩
theorem rule_e3a47bcb1548_24 (x : Record) :
    review check_e3a47bcb1548_24 x = .missing ↔ gap check_e3a47bcb1548_24 x :=
  missing_iff check_e3a47bcb1548_24 x
example : tests check_e3a47bcb1548_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第七条（节选）　市、县级市（区）人民政府应当制定政策措施，鼓励、支持和引导单位和个人参与水生态环境保护与修复、水资源合理利用、促进绿色发展的活动。
并列两项任务
-/
def check_16696d088346_7 : Rule := ⟨"市、县级市（区）人民政府", "制定政策措施", "鼓励、支持和引导单位和个人参与水生态环境保护与修复、水资源合理利用、促进绿色发展的活动", []⟩
theorem rule_16696d088346_7 (x : Record) :
    review check_16696d088346_7 x = .missing ↔ gap check_16696d088346_7 x :=
  missing_iff check_16696d088346_7 x
example : tests check_16696d088346_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第十七条（节选）　市、县级市（区）人民政府应当组织开展山水林田湖草一体化保护和系统治理，建立统一监管机制、部门协调机制和区域协作机制。
并列两项任务
-/
def check_16696d088346_17 : Rule := ⟨"市、县级市（区）人民政府", "组织开展山水林田湖草一体化保护和系统治理", "建立统一监管机制、部门协调机制和区域协作机制", []⟩
theorem rule_16696d088346_17 (x : Record) :
    review check_16696d088346_17 x = .missing ↔ gap check_16696d088346_17 x :=
  missing_iff check_16696d088346_17 x
example : tests check_16696d088346_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第十八条（节选）　溧阳市、金坛区人民政府应当制定并组织实施本区域水源涵养区内历史遗留矿山地质环境保护与修复方案，促进自然恢复。
并列两项任务
-/
def check_16696d088346_18 : Rule := ⟨"溧阳市、金坛区人民政府", "制定并组织实施本区域水源涵养区内历史遗留矿山地质环境保护与修复方案", "促进自然恢复", []⟩
theorem rule_16696d088346_18 (x : Record) :
    review check_16696d088346_18 x = .missing ↔ gap check_16696d088346_18 x :=
  missing_iff check_16696d088346_18 x
example : tests check_16696d088346_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第三十二条（节选）　市、县级市（区）人民政府应当建立健全水生态保护补偿、损害赔偿等制度，加强水生态环境的保护与修复。
并列两项任务
-/
def check_16696d088346_32 : Rule := ⟨"市、县级市（区）人民政府", "建立健全水生态保护补偿、损害赔偿等制度", "加强水生态环境的保护与修复", []⟩
theorem rule_16696d088346_32 (x : Record) :
    review check_16696d088346_32 x = .missing ↔ gap check_16696d088346_32 x :=
  missing_iff check_16696d088346_32 x
example : tests check_16696d088346_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第三十六条（节选）　市、县级市（区）人民政府应当加强城镇污水处理能力建设，提升污水集中收集处理率。
并列两项任务
-/
def check_16696d088346_36 : Rule := ⟨"市、县级市（区）人民政府", "加强城镇污水处理能力建设", "提升污水集中收集处理率", []⟩
theorem rule_16696d088346_36 (x : Record) :
    review check_16696d088346_36 x = .missing ↔ gap check_16696d088346_36 x :=
  missing_iff check_16696d088346_36 x
example : tests check_16696d088346_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第四十五条（节选）　市、县级市（区）人民政府应当建立新污染物治理管理机制，组织生态环境等部门开展新污染物治理工作。
并列两项任务
-/
def check_16696d088346_45 : Rule := ⟨"市、县级市（区）人民政府", "建立新污染物治理管理机制", "组织生态环境等部门开展新污染物治理工作", []⟩
theorem rule_16696d088346_45 (x : Record) :
    review check_16696d088346_45 x = .missing ↔ gap check_16696d088346_45 x :=
  missing_iff check_16696d088346_45 x
example : tests check_16696d088346_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第四十七条（节选）　市、县级市（区）人民政府应当组织生态环境、住房城乡建设、水行政、农业农村等部门，开展工业排污口、城镇污水处理厂排污口、农业排污口以及其他入河排污口的排查整治，明确责任主体，实施分类管理，并建立入河排污口长效管理机制。
并列五项任务
-/
def check_16696d088346_47 : Rule := ⟨"市、县级市（区）人民政府", "组织生态环境、住房城乡建设、水行政、农业农村等部门", "开展工业排污口、城镇污水处理厂排污口、农业排污口以及其他入河排污口的排查整治", ["明确责任主体", "实施分类管理", "并建立入河排污口长效管理机制"]⟩
theorem rule_16696d088346_47 (x : Record) :
    review check_16696d088346_47 x = .missing ↔ gap check_16696d088346_47 x :=
  missing_iff check_16696d088346_47 x
example : tests check_16696d088346_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第四十二条（节选）　市、县级市（区）人民政府应当加强对水利、航道、市政等涉河建设项目及其实施计划的统筹协调，整合利用各项建设资金，提高资金综合使用效益。
并列三项任务
-/
def check_9009cfd5370c_42 : Rule := ⟨"市、县级市（区）人民政府", "加强对水利、航道、市政等涉河建设项目及其实施计划的统筹协调", "整合利用各项建设资金", ["提高资金综合使用效益"]⟩
theorem rule_9009cfd5370c_42 (x : Record) :
    review check_9009cfd5370c_42 x = .missing ↔ gap check_9009cfd5370c_42 x :=
  missing_iff check_9009cfd5370c_42 x
example : tests check_9009cfd5370c_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第三十三条（节选）　市、县级市（区）人民政府应当组织发展改革、工业和信息化、生态环境、城市管理、农业农村、商务、文化广电和旅游、市场监督管理、邮政管理等部门，明确生活垃圾源头减量工作目标，建立生活垃圾源头减量工作机制和激励机制，落实生活垃圾源头减量和资源化利用措施。
并列四项任务
-/
def check_677d81819e91_33 : Rule := ⟨"市、县级市（区）人民政府", "组织发展改革、工业和信息化、生态环境、城市管理、农业农村、商务、文化广电和旅游、市场监督管理、邮政管理等部门", "明确生活垃圾源头减量工作目标", ["建立生活垃圾源头减量工作机制和激励机制", "落实生活垃圾源头减量和资源化利用措施"]⟩
theorem rule_677d81819e91_33 (x : Record) :
    review check_677d81819e91_33 x = .missing ↔ gap check_677d81819e91_33 x :=
  missing_iff check_677d81819e91_33 x
example : tests check_677d81819e91_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第三十六条（节选）　电子商务企业应当提供可循环使用的包装物，并运用计价优惠等机制，引导消费者使用环保包装。
并列三项任务
-/
def check_677d81819e91_36 : Rule := ⟨"电子商务企业", "提供可循环使用的包装物", "并运用计价优惠等机制", ["引导消费者使用环保包装"]⟩
theorem rule_677d81819e91_36 (x : Record) :
    review check_677d81819e91_36 x = .missing ↔ gap check_677d81819e91_36 x :=
  missing_iff check_677d81819e91_36 x
example : tests check_677d81819e91_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第四十一条（节选）　业主大会、业主委员会应当接受居民委员会生活垃圾管理工作的指导，配合做好业主的组织、动员、宣传、督导工作。
并列两项任务
-/
def check_677d81819e91_41 : Rule := ⟨"业主大会、业主委员会", "接受居民委员会生活垃圾管理工作的指导", "配合做好业主的组织、动员、宣传、督导工作", []⟩
theorem rule_677d81819e91_41 (x : Record) :
    review check_677d81819e91_41 x = .missing ↔ gap check_677d81819e91_41 x :=
  missing_iff check_677d81819e91_41 x
example : tests check_677d81819e91_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文节选
第四十二条（节选）　特种设备安全监督管理部门应当加强对电梯生产、使用、维护保养单位和检验检测机构的诚信监管，建立相关单位的信用档案；
并列两项任务
-/
def check_31a59af7b458_42 : Rule := ⟨"特种设备安全监督管理部门", "加强对电梯生产、使用、维护保养单位和检验检测机构的诚信监管", "建立相关单位的信用档案", []⟩
theorem rule_31a59af7b458_42 (x : Record) :
    review check_31a59af7b458_42 x = .missing ↔ gap check_31a59af7b458_42 x :=
  missing_iff check_31a59af7b458_42 x
example : tests check_31a59af7b458_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文节选
第四十六条（节选）　特种设备安全监督管理部门及有关部门应当公开投诉举报电话、通讯地址、电子邮箱和网络举报平台等，及时处理投诉、举报并将处理情况向投诉举报人反馈。
并列两项任务
-/
def check_31a59af7b458_46 : Rule := ⟨"特种设备安全监督管理部门及有关部门", "公开投诉举报电话、通讯地址、电子邮箱和网络举报平台等", "及时处理投诉、举报并将处理情况向投诉举报人反馈", []⟩
theorem rule_31a59af7b458_46 (x : Record) :
    review check_31a59af7b458_46 x = .missing ↔ gap check_31a59af7b458_46 x :=
  missing_iff check_31a59af7b458_46 x
example : tests check_31a59af7b458_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第十条（节选）　市人民政府及其有关部门应当建立与本市高等学校的常态化沟通机制，促进基础研究、应用研究和人才培养贯通协调发展。
并列两项任务
-/
def check_b13862ed2e0b_10 : Rule := ⟨"市人民政府及其有关部门", "建立与本市高等学校的常态化沟通机制", "促进基础研究、应用研究和人才培养贯通协调发展", []⟩
theorem rule_b13862ed2e0b_10 (x : Record) :
    review check_b13862ed2e0b_10 x = .missing ↔ gap check_b13862ed2e0b_10 x :=
  missing_iff check_b13862ed2e0b_10 x
example : tests check_b13862ed2e0b_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第十一条（节选）　市、县级市（区）人民政府及其有关部门应当制定相关政策，支持各类创新主体开展技术创新，推动关键技术突破和重大成果产出。
并列三项任务
-/
def check_b13862ed2e0b_11 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "制定相关政策", "支持各类创新主体开展技术创新", ["推动关键技术突破和重大成果产出"]⟩
theorem rule_b13862ed2e0b_11 (x : Record) :
    review check_b13862ed2e0b_11 x = .missing ↔ gap check_b13862ed2e0b_11 x :=
  missing_iff check_b13862ed2e0b_11 x
example : tests check_b13862ed2e0b_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第十四条（节选）　市、县级市（区）人民政府应当完善科技成果技术转移体系，建立科技成果转化机制，提高科技成果转化水平。
并列三项任务
-/
def check_b13862ed2e0b_14 : Rule := ⟨"市、县级市（区）人民政府", "完善科技成果技术转移体系", "建立科技成果转化机制", ["提高科技成果转化水平"]⟩
theorem rule_b13862ed2e0b_14 (x : Record) :
    review check_b13862ed2e0b_14 x = .missing ↔ gap check_b13862ed2e0b_14 x :=
  missing_iff check_b13862ed2e0b_14 x
example : tests check_b13862ed2e0b_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第二十八条（节选）　市、县级市（区）人民政府应当支持科技创新平台建设，建立和完善科技研究开发体系。
并列两项任务
-/
def check_b13862ed2e0b_28 : Rule := ⟨"市、县级市（区）人民政府", "支持科技创新平台建设", "建立和完善科技研究开发体系", []⟩
theorem rule_b13862ed2e0b_28 (x : Record) :
    review check_b13862ed2e0b_28 x = .missing ↔ gap check_b13862ed2e0b_28 x :=
  missing_iff check_b13862ed2e0b_28 x
example : tests check_b13862ed2e0b_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第四十四条（节选）　市、县级市（区）人民政府应当优化创新资源配置，支持科技园区发展；
并列两项任务
-/
def check_b13862ed2e0b_44 : Rule := ⟨"市、县级市（区）人民政府", "优化创新资源配置", "支持科技园区发展", []⟩
theorem rule_b13862ed2e0b_44 (x : Record) :
    review check_b13862ed2e0b_44 x = .missing ↔ gap check_b13862ed2e0b_44 x :=
  missing_iff check_b13862ed2e0b_44 x
example : tests check_b13862ed2e0b_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第五十条（节选）　市、县级市（区）人民政府应当建立健全覆盖科技创新全周期、全链条的金融支持体系，引导金融机构、投资机构等为科技创新活动提供投资、贷款、担保、保险等金融服务。
并列两项任务
-/
def check_b13862ed2e0b_50 : Rule := ⟨"市、县级市（区）人民政府", "建立健全覆盖科技创新全周期、全链条的金融支持体系", "引导金融机构、投资机构等为科技创新活动提供投资、贷款、担保、保险等金融服务", []⟩
theorem rule_b13862ed2e0b_50 (x : Record) :
    review check_b13862ed2e0b_50 x = .missing ↔ gap check_b13862ed2e0b_50 x :=
  missing_iff check_b13862ed2e0b_50 x
example : tests check_b13862ed2e0b_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第五十九条（节选）　市、县级市（区）人民政府应当推进规范化、市场化的知识产权运营服务体系建设，促进知识产权各项要素高效配置和合理流动。
并列两项任务
-/
def check_b13862ed2e0b_59 : Rule := ⟨"市、县级市（区）人民政府", "推进规范化、市场化的知识产权运营服务体系建设", "促进知识产权各项要素高效配置和合理流动", []⟩
theorem rule_b13862ed2e0b_59 (x : Record) :
    review check_b13862ed2e0b_59 x = .missing ↔ gap check_b13862ed2e0b_59 x :=
  missing_iff check_b13862ed2e0b_59 x
example : tests check_b13862ed2e0b_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第六十二条（节选）　市、县级市（区）人民政府及其有关部门应当建立健全知识产权管理工作机制，促进科技创新、知识产权、产业创新相互融合。
并列两项任务
-/
def check_b13862ed2e0b_62 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "建立健全知识产权管理工作机制", "促进科技创新、知识产权、产业创新相互融合", []⟩
theorem rule_b13862ed2e0b_62 (x : Record) :
    review check_b13862ed2e0b_62 x = .missing ↔ gap check_b13862ed2e0b_62 x :=
  missing_iff check_b13862ed2e0b_62 x
example : tests check_b13862ed2e0b_62 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第六十五条（节选）　市、县级市（区）人民政府以及有关部门和单位应当发展科学技术普及事业，推动科普培训、科普资源开发和科普设施建设，普及科技知识。
并列三项任务
-/
def check_b13862ed2e0b_65 : Rule := ⟨"市、县级市（区）人民政府以及有关部门和单位", "发展科学技术普及事业", "推动科普培训、科普资源开发和科普设施建设", ["普及科技知识"]⟩
theorem rule_b13862ed2e0b_65 (x : Record) :
    review check_b13862ed2e0b_65 x = .missing ↔ gap check_b13862ed2e0b_65 x :=
  missing_iff check_b13862ed2e0b_65 x
example : tests check_b13862ed2e0b_65 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第六十六条（节选）　市、县级市（区）人民政府应当统筹保障科技创新发展用地需求，鼓励通过多种供地方式，保障科学基础设施、重要科研机构、重大科技创新平台等用地需求。
并列三项任务
-/
def check_b13862ed2e0b_66 : Rule := ⟨"市、县级市（区）人民政府", "统筹保障科技创新发展用地需求", "鼓励通过多种供地方式", ["保障科学基础设施、重要科研机构、重大科技创新平台等用地需求"]⟩
theorem rule_b13862ed2e0b_66 (x : Record) :
    review check_b13862ed2e0b_66 x = .missing ↔ gap check_b13862ed2e0b_66 x :=
  missing_iff check_b13862ed2e0b_66 x
example : tests check_b13862ed2e0b_66 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第六十八条（节选）　市、县级市（区）人民政府及其有关部门应当推动科技服务业发展，引进和发展高端科技服务机构，构建覆盖科技创新全链条的科技服务业体系。
并列三项任务
-/
def check_b13862ed2e0b_68 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "推动科技服务业发展", "引进和发展高端科技服务机构", ["构建覆盖科技创新全链条的科技服务业体系"]⟩
theorem rule_b13862ed2e0b_68 (x : Record) :
    review check_b13862ed2e0b_68 x = .missing ↔ gap check_b13862ed2e0b_68 x :=
  missing_iff check_b13862ed2e0b_68 x
example : tests check_b13862ed2e0b_68 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市租赁厂房安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c40e3b971394
原文节选
第五条（节选）　市、县级市（区）人民政府应当加强对租赁厂房安全管理工作的组织领导，推进租赁厂房安全管理规范化建设，建立租赁厂房安全部门协同监管机制和风险隐患排查治理机制，加强对有关部门和下级人民政府租赁厂房安全管理工作的监督、检查。
并列四项任务
-/
def check_ea3d823dac28_5 : Rule := ⟨"市、县级市（区）人民政府", "加强对租赁厂房安全管理工作的组织领导", "推进租赁厂房安全管理规范化建设", ["建立租赁厂房安全部门协同监管机制和风险隐患排查治理机制", "加强对有关部门和下级人民政府租赁厂房安全管理工作的监督、检查"]⟩
theorem rule_ea3d823dac28_5 (x : Record) :
    review check_ea3d823dac28_5 x = .missing ↔ gap check_ea3d823dac28_5 x :=
  missing_iff check_ea3d823dac28_5 x
example : tests check_ea3d823dac28_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第四十条（节选）　市、县级市（区）住房城乡建设、交通运输、公安、应急管理等有关部门应当加强轨道交通安全监督管理，督促轨道交通经营单位采取措施及时消除安全隐患。
并列两项任务
-/
def check_29712bb6cde3_40 : Rule := ⟨"市、县级市（区）住房城乡建设、交通运输、公安、应急管理等有关部门", "加强轨道交通安全监督管理", "督促轨道交通经营单位采取措施及时消除安全隐患", []⟩
theorem rule_29712bb6cde3_40 (x : Record) :
    review check_29712bb6cde3_40 x = .missing ↔ gap check_29712bb6cde3_40 x :=
  missing_iff check_29712bb6cde3_40 x
example : tests check_29712bb6cde3_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第四条（节选）　市、辖市（区）人民政府应当加强道路交通安全管理工作的领导，保障道路交通安全管理经费投入，建立健全道路交通安全管理工作协调机制，落实道路交通安全责任制和突发事件交通保障机制，推进道路交通安全网格化管理，提升道路交通安全管理工作水平。
并列六项任务
-/
def check_924585373bff_4 : Rule := ⟨"市、辖市（区）人民政府", "加强道路交通安全管理工作的领导", "保障道路交通安全管理经费投入", ["建立健全道路交通安全管理工作协调机制", "落实道路交通安全责任制和突发事件交通保障机制", "推进道路交通安全网格化管理", "提升道路交通安全管理工作水平"]⟩
theorem rule_924585373bff_4 (x : Record) :
    review check_924585373bff_4 x = .missing ↔ gap check_924585373bff_4 x :=
  missing_iff check_924585373bff_4 x
example : tests check_924585373bff_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第二十八条（节选）　外卖配送、快递企业应当强化车辆日常安全检查和维护，加强从业人员道路交通安全教育和考核，配备必要的安全防护设施设备，保障行驶安全。
并列四项任务
-/
def check_924585373bff_28 : Rule := ⟨"外卖配送、快递企业", "强化车辆日常安全检查和维护", "加强从业人员道路交通安全教育和考核", ["配备必要的安全防护设施设备", "保障行驶安全"]⟩
theorem rule_924585373bff_28 (x : Record) :
    review check_924585373bff_28 x = .missing ↔ gap check_924585373bff_28 x :=
  missing_iff check_924585373bff_28 x
example : tests check_924585373bff_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb
原文节选
第十二条（节选）　市、县级市（区）人民政府及其文化旅游等部门应当支持传承人开展锡剧传承、传播活动，鼓励其设立锡剧传习所、工作室等，开展带徒授艺、参与锡剧艺术教学和公益演出等活动，并提供必要的经费资助。
并列四项任务
-/
def check_ed37d0668b9d_12 : Rule := ⟨"市、县级市（区）人民政府及其文化旅游等部门", "支持传承人开展锡剧传承、传播活动", "鼓励其设立锡剧传习所、工作室等", ["开展带徒授艺、参与锡剧艺术教学和公益演出等活动", "并提供必要的经费资助"]⟩
theorem rule_ed37d0668b9d_12 (x : Record) :
    review check_ed37d0668b9d_12 x = .missing ↔ gap check_ed37d0668b9d_12 x :=
  missing_iff check_ed37d0668b9d_12 x
example : tests check_ed37d0668b9d_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb
原文节选
第十六条（节选）　市人民政府应当组织文化旅游、人力资源社会保障、财政等部门，制定深化国有锡剧院团改革的政策措施。
并列两项任务
-/
def check_ed37d0668b9d_16 : Rule := ⟨"市人民政府", "组织文化旅游、人力资源社会保障、财政等部门", "制定深化国有锡剧院团改革的政策措施", []⟩
theorem rule_ed37d0668b9d_16 (x : Record) :
    review check_ed37d0668b9d_16 x = .missing ↔ gap check_ed37d0668b9d_16 x :=
  missing_iff check_ed37d0668b9d_16 x
example : tests check_ed37d0668b9d_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb
原文节选
第十八条（节选）　市人民政府及其文化旅游、教育等部门应当推动在常州艺术高等职业学校开设锡剧相关专业，支持学校开展锡剧人才培养和锡剧艺术研究，加强师资力量配备和专业建设，建立完善专业演员兼职教师制度和锡剧名家项目化授课制度，健全招录、培养、就业全过程激励机制。
并列五项任务
-/
def check_ed37d0668b9d_18 : Rule := ⟨"市人民政府及其文化旅游、教育等部门", "推动在常州艺术高等职业学校开设锡剧相关专业", "支持学校开展锡剧人才培养和锡剧艺术研究", ["加强师资力量配备和专业建设", "建立完善专业演员兼职教师制度和锡剧名家项目化授课制度", "健全招录、培养、就业全过程激励机制"]⟩
theorem rule_ed37d0668b9d_18 (x : Record) :
    review check_ed37d0668b9d_18 x = .missing ↔ gap check_ed37d0668b9d_18 x :=
  missing_iff check_ed37d0668b9d_18 x
example : tests check_ed37d0668b9d_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《常州市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56c146132fbb
原文节选
第十九条（节选）　有关部门和单位应当建立锡剧艺术进校园机制，制定具体实施办法。
并列两项任务
-/
def check_ed37d0668b9d_19 : Rule := ⟨"有关部门和单位", "建立锡剧艺术进校园机制", "制定具体实施办法", []⟩
theorem rule_ed37d0668b9d_19 (x : Record) :
    review check_ed37d0668b9d_19 x = .missing ↔ gap check_ed37d0668b9d_19 x :=
  missing_iff check_ed37d0668b9d_19 x
example : tests check_ed37d0668b9d_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
