import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第二十七条（节选）　市和区（市）县人民政府及其有关部门应当完善信用承诺制度，推进各类信用信息应用场景建设。
并列两项任务
-/
def check_aafa900937ca_27 : Rule := ⟨"市和区（市）县人民政府及其有关部门", "完善信用承诺制度", "推进各类信用信息应用场景建设", []⟩
theorem rule_aafa900937ca_27 (x : Record) :
    review check_aafa900937ca_27 x = .missing ↔ gap check_aafa900937ca_27 x :=
  missing_iff check_aafa900937ca_27 x
example : tests check_aafa900937ca_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第三十三条（节选）　区（市）县人民政府应当推进镇（街道）便民服务中心、村（社区）便民服务站（室）标准化建设，提升基层便民服务水平。
并列两项任务
-/
def check_aafa900937ca_33 : Rule := ⟨"区（市）县人民政府", "推进镇（街道）便民服务中心、村（社区）便民服务站（室）标准化建设", "提升基层便民服务水平", []⟩
theorem rule_aafa900937ca_33 (x : Record) :
    review check_aafa900937ca_33 x = .missing ↔ gap check_aafa900937ca_33 x :=
  missing_iff check_aafa900937ca_33 x
example : tests check_aafa900937ca_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a759437f90898
原文节选
第十条（节选）　会展、外事、投促、文广旅等部门应当支持引进国际知名会展行业组织，鼓励申办国际知名会展活动，推动全球会展产业要素在本市聚集。
并列三项任务
-/
def check_4043a63a668d_10 : Rule := ⟨"会展、外事、投促、文广旅等部门", "支持引进国际知名会展行业组织", "鼓励申办国际知名会展活动", ["推动全球会展产业要素在本市聚集"]⟩
theorem rule_4043a63a668d_10 (x : Record) :
    review check_4043a63a668d_10 x = .missing ↔ gap check_4043a63a668d_10 x :=
  missing_iff check_4043a63a668d_10 x
example : tests check_4043a63a668d_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a759437f90898
原文节选
第二十五条（节选）　举办单位、场馆单位应当加强会展活动中生活垃圾、建筑垃圾等的收集处理和回收再利用，依法履行源头减量和分类投放义务。
并列两项任务
-/
def check_4043a63a668d_25 : Rule := ⟨"举办单位、场馆单位", "加强会展活动中生活垃圾、建筑垃圾等的收集处理和回收再利用", "依法履行源头减量和分类投放义务", []⟩
theorem rule_4043a63a668d_25 (x : Record) :
    review check_4043a63a668d_25 x = .missing ↔ gap check_4043a63a668d_25 x :=
  missing_iff check_4043a63a668d_25 x
example : tests check_4043a63a668d_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第十五条（节选）　市和县（市、区）体育主管部门应当加强社会体育指导员队伍建设，建立和完善本级社会体育指导员激励机制。
并列两项任务
-/
def check_96e70077625b_15 : Rule := ⟨"市和县（市、区）体育主管部门", "加强社会体育指导员队伍建设", "建立和完善本级社会体育指导员激励机制", []⟩
theorem rule_96e70077625b_15 (x : Record) :
    review check_96e70077625b_15 x = .missing ↔ gap check_96e70077625b_15 x :=
  missing_iff check_96e70077625b_15 x
example : tests check_96e70077625b_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第二十五条（节选）　市和县（市、区）人民政府应当加强业余体校、新型体校建设，支持业余体校、新型体校建设高水平运动训练基地。
并列两项任务
-/
def check_96e70077625b_25 : Rule := ⟨"市和县（市、区）人民政府", "加强业余体校、新型体校建设", "支持业余体校、新型体校建设高水平运动训练基地", []⟩
theorem rule_96e70077625b_25 (x : Record) :
    review check_96e70077625b_25 x = .missing ↔ gap check_96e70077625b_25 x :=
  missing_iff check_96e70077625b_25 x
example : tests check_96e70077625b_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第二十六条（节选）　市体育、教育主管部门应当建立小学、初中、高中、大学梯次衔接的竞技体育后备人才培养机制，探索义务教育阶段优秀体育后备人才灵活学籍制度，加强竞技体育后备人才的招收、引进和协同培养。
并列三项任务
-/
def check_96e70077625b_26 : Rule := ⟨"市体育、教育主管部门", "建立小学、初中、高中、大学梯次衔接的竞技体育后备人才培养机制", "探索义务教育阶段优秀体育后备人才灵活学籍制度", ["加强竞技体育后备人才的招收、引进和协同培养"]⟩
theorem rule_96e70077625b_26 (x : Record) :
    review check_96e70077625b_26 x = .missing ↔ gap check_96e70077625b_26 x :=
  missing_iff check_96e70077625b_26 x
example : tests check_96e70077625b_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第四十四条（节选）　市和县（市、区）人民政府应当统筹公共体育场馆与应急避难场所的建设和功能设置，强化自然灾害、公共卫生等突发事件应对和避险避难功能。
并列两项任务
-/
def check_96e70077625b_44 : Rule := ⟨"市和县（市、区）人民政府", "统筹公共体育场馆与应急避难场所的建设和功能设置", "强化自然灾害、公共卫生等突发事件应对和避险避难功能", []⟩
theorem rule_96e70077625b_44 (x : Record) :
    review check_96e70077625b_44 x = .missing ↔ gap check_96e70077625b_44 x :=
  missing_iff check_96e70077625b_44 x
example : tests check_96e70077625b_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第五十条（节选）　市和县（市、区）体育、教育、公安、文广旅、卫生健康、应急管理、市场监管等部门应当依法履行监督管理职责，加强体育项目、体育赛事、体育市场等监管信息共享和执法协作。
并列两项任务
-/
def check_96e70077625b_50 : Rule := ⟨"市和县（市、区）体育、教育、公安、文广旅、卫生健康、应急管理、市场监管等部门", "依法履行监督管理职责", "加强体育项目、体育赛事、体育市场等监管信息共享和执法协作", []⟩
theorem rule_96e70077625b_50 (x : Record) :
    review check_96e70077625b_50 x = .missing ↔ gap check_96e70077625b_50 x :=
  missing_iff check_96e70077625b_50 x
example : tests check_96e70077625b_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第八条（节选）　供水单位应当建立健全内部应急预案，配备与其规模相适应的应急抢险人员及物资设备，定期组织、参加应急演练。
并列三项任务
-/
def check_2b41c3236617_8 : Rule := ⟨"供水单位", "建立健全内部应急预案", "配备与其规模相适应的应急抢险人员及物资设备", ["定期组织、参加应急演练"]⟩
theorem rule_2b41c3236617_8 (x : Record) :
    review check_2b41c3236617_8 x = .missing ↔ gap check_2b41c3236617_8 x :=
  missing_iff check_2b41c3236617_8 x
example : tests check_2b41c3236617_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市促进律师业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15303fa5f2e91
原文节选
第八条（节选）　市和县（市、区）人民政府司法行政部门、市律师协会应当优化中小型律师事务所发展环境，指导中小型律师事务所提升规范化管理水平。
并列两项任务
-/
def check_ec88b77a0d40_8 : Rule := ⟨"市和县（市、区）人民政府司法行政部门、市律师协会", "优化中小型律师事务所发展环境", "指导中小型律师事务所提升规范化管理水平", []⟩
theorem rule_ec88b77a0d40_8 (x : Record) :
    review check_ec88b77a0d40_8 x = .missing ↔ gap check_ec88b77a0d40_8 x :=
  missing_iff check_ec88b77a0d40_8 x
example : tests check_ec88b77a0d40_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市促进律师业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15303fa5f2e91
原文节选
第十条（节选）　市人民政府司法行政部门应当指导市律师协会建设数智化应用场景，推进数字技术在法律服务领域合规运用。
并列两项任务
-/
def check_ec88b77a0d40_10 : Rule := ⟨"市人民政府司法行政部门", "指导市律师协会建设数智化应用场景", "推进数字技术在法律服务领域合规运用", []⟩
theorem rule_ec88b77a0d40_10 (x : Record) :
    review check_ec88b77a0d40_10 x = .missing ↔ gap check_ec88b77a0d40_10 x :=
  missing_iff check_ec88b77a0d40_10 x
example : tests check_ec88b77a0d40_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市促进律师业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15303fa5f2e91
原文节选
第十三条（节选）　市和县（市、区）人民政府司法行政、商务等部门应当指导相关行业协会、商会搭建律师事务所与涉港澳台、涉外企业交流平台，支持律师、律师事务所在服务境内外重大项目、重大经贸活动和重要跨境投资决策等方面发挥作用。
并列两项任务
-/
def check_ec88b77a0d40_13 : Rule := ⟨"市和县（市、区）人民政府司法行政、商务等部门", "指导相关行业协会、商会搭建律师事务所与涉港澳台、涉外企业交流平台", "支持律师、律师事务所在服务境内外重大项目、重大经贸活动和重要跨境投资决策等方面发挥作用", []⟩
theorem rule_ec88b77a0d40_13 (x : Record) :
    review check_ec88b77a0d40_13 x = .missing ↔ gap check_ec88b77a0d40_13 x :=
  missing_iff check_ec88b77a0d40_13 x
example : tests check_ec88b77a0d40_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市促进律师业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15303fa5f2e91
原文节选
第十七条（节选）　市和县（市、区）人民政府司法行政部门、市律师协会应当建立维护律师执业权利快速处置、联动处理机制，及时处理律师维护执业权利的申请。
并列两项任务
-/
def check_ec88b77a0d40_17 : Rule := ⟨"市和县（市、区）人民政府司法行政部门、市律师协会", "建立维护律师执业权利快速处置、联动处理机制", "及时处理律师维护执业权利的申请", []⟩
theorem rule_ec88b77a0d40_17 (x : Record) :
    review check_ec88b77a0d40_17 x = .missing ↔ gap check_ec88b77a0d40_17 x :=
  missing_iff check_ec88b77a0d40_17 x
example : tests check_ec88b77a0d40_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第七条（节选）　市和县（市、区）人民政府有关部门应当推进客运枢纽至重要景区以及景区间直达、接驳线路建设，提高城市公共交通对旅游景区景点覆盖广度。
并列两项任务
-/
def check_81eb5e09953f_7 : Rule := ⟨"市和县（市、区）人民政府有关部门", "推进客运枢纽至重要景区以及景区间直达、接驳线路建设", "提高城市公共交通对旅游景区景点覆盖广度", []⟩
theorem rule_81eb5e09953f_7 (x : Record) :
    review check_81eb5e09953f_7 x = .missing ↔ gap check_81eb5e09953f_7 x :=
  missing_iff check_81eb5e09953f_7 x
example : tests check_81eb5e09953f_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第十一条（节选）　市和县（市、区）人民政府及有关部门应当加强川菜、川茶、川酒等传统美食文化与制作技艺的保护传承，支持老字号、特色餐饮街区与非遗美食工坊建设，发展绿色食品产业，培育具有全国影响力的成都特色美食品牌，建设国际美食之都。
并列五项任务
-/
def check_81eb5e09953f_11 : Rule := ⟨"市和县（市、区）人民政府及有关部门", "加强川菜、川茶、川酒等传统美食文化与制作技艺的保护传承", "支持老字号、特色餐饮街区与非遗美食工坊建设", ["发展绿色食品产业", "培育具有全国影响力的成都特色美食品牌", "建设国际美食之都"]⟩
theorem rule_81eb5e09953f_11 (x : Record) :
    review check_81eb5e09953f_11 x = .missing ↔ gap check_81eb5e09953f_11 x :=
  missing_iff check_81eb5e09953f_11 x
example : tests check_81eb5e09953f_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第十二条（节选）　市和县（市、区）人民政府及有关部门应当培育以竞赛表演、健身休闲、体育传媒等为重点的现代体育服务业和以智能运动装备为重点的高端体育制造业，推动体育运动与旅游体验、商业消费等深度融合。
并列两项任务
-/
def check_81eb5e09953f_12 : Rule := ⟨"市和县（市、区）人民政府及有关部门", "培育以竞赛表演、健身休闲、体育传媒等为重点的现代体育服务业和以智能运动装备为重点的高端体育制造业", "推动体育运动与旅游体验、商业消费等深度融合", []⟩
theorem rule_81eb5e09953f_12 (x : Record) :
    review check_81eb5e09953f_12 x = .missing ↔ gap check_81eb5e09953f_12 x :=
  missing_iff check_81eb5e09953f_12 x
example : tests check_81eb5e09953f_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第十六条（节选）　市和县（市、区）教育主管部门应当加强对中小学研学旅游的指导，支持学校将研学实践纳入教育教学计划。
并列两项任务
-/
def check_81eb5e09953f_16 : Rule := ⟨"市和县（市、区）教育主管部门", "加强对中小学研学旅游的指导", "支持学校将研学实践纳入教育教学计划", []⟩
theorem rule_81eb5e09953f_16 (x : Record) :
    review check_81eb5e09953f_16 x = .missing ↔ gap check_81eb5e09953f_16 x :=
  missing_iff check_81eb5e09953f_16 x
example : tests check_81eb5e09953f_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第十七条（节选）　市和县（市、区）人民政府及有关部门应当加强交通旅游融合服务产品创新，推动交通运输和旅游互促共进。
并列两项任务
-/
def check_81eb5e09953f_17 : Rule := ⟨"市和县（市、区）人民政府及有关部门", "加强交通旅游融合服务产品创新", "推动交通运输和旅游互促共进", []⟩
theorem rule_81eb5e09953f_17 (x : Record) :
    review check_81eb5e09953f_17 x = .missing ↔ gap check_81eb5e09953f_17 x :=
  missing_iff check_81eb5e09953f_17 x
example : tests check_81eb5e09953f_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第二十条（节选）　市和县（市、区）人民政府应当完善支持旅游业融合发展的投融资体系，运用财政资金、政府债券、政策性金融工具等推动旅游业融合发展。
并列两项任务
-/
def check_81eb5e09953f_20 : Rule := ⟨"市和县（市、区）人民政府", "完善支持旅游业融合发展的投融资体系", "运用财政资金、政府债券、政策性金融工具等推动旅游业融合发展", []⟩
theorem rule_81eb5e09953f_20 (x : Record) :
    review check_81eb5e09953f_20 x = .missing ↔ gap check_81eb5e09953f_20 x :=
  missing_iff check_81eb5e09953f_20 x
example : tests check_81eb5e09953f_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第二十五条（节选）　市和县（市、区）人民政府及有关部门应当完善入境旅游便利化政策，优化金融支付、入境通关、离境退税、多语种服务等方面的服务保障，推动旅游经营者提供境外线上预订渠道，提升入境旅游体验和消费便利。
并列四项任务
-/
def check_81eb5e09953f_25 : Rule := ⟨"市和县（市、区）人民政府及有关部门", "完善入境旅游便利化政策", "优化金融支付、入境通关、离境退税、多语种服务等方面的服务保障", ["推动旅游经营者提供境外线上预订渠道", "提升入境旅游体验和消费便利"]⟩
theorem rule_81eb5e09953f_25 (x : Record) :
    review check_81eb5e09953f_25 x = .missing ↔ gap check_81eb5e09953f_25 x :=
  missing_iff check_81eb5e09953f_25 x
example : tests check_81eb5e09953f_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第三十条（节选）　市和县（市、区）人民政府及有关部门应当加强信息沟通，强化联动协同，建立健全职责明确、协同高效、保障有力的旅游市场综合监管机制。
并列三项任务
-/
def check_81eb5e09953f_30 : Rule := ⟨"市和县（市、区）人民政府及有关部门", "加强信息沟通", "强化联动协同", ["建立健全职责明确、协同高效、保障有力的旅游市场综合监管机制"]⟩
theorem rule_81eb5e09953f_30 (x : Record) :
    review check_81eb5e09953f_30 x = .missing ↔ gap check_81eb5e09953f_30 x :=
  missing_iff check_81eb5e09953f_30 x
example : tests check_81eb5e09953f_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cf5b2ce3a31
原文节选
第十五条（节选）　卫生健康主管部门应当加强控制吸烟监测、评估、指导工作，并制定控制吸烟宣传教育工作计划，组织开展多种形式的控制吸烟宣传活动。
并列三项任务
-/
def check_c70095156d47_15 : Rule := ⟨"卫生健康主管部门", "加强控制吸烟监测、评估、指导工作", "并制定控制吸烟宣传教育工作计划", ["组织开展多种形式的控制吸烟宣传活动"]⟩
theorem rule_c70095156d47_15 (x : Record) :
    review check_c70095156d47_15 x = .missing ↔ gap check_c70095156d47_15 x :=
  missing_iff check_c70095156d47_15 x
example : tests check_c70095156d47_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文节选
第十条（节选）　古树名木主管部门应当建立投诉举报制度，受理单位、个人及其他组织的投诉举报，及时处理并回复投诉举报人。
并列三项任务
-/
def check_986f4c53a5f9_10 : Rule := ⟨"古树名木主管部门", "建立投诉举报制度", "受理单位、个人及其他组织的投诉举报", ["及时处理并回复投诉举报人"]⟩
theorem rule_986f4c53a5f9_10 (x : Record) :
    review check_986f4c53a5f9_10 x = .missing ↔ gap check_986f4c53a5f9_10 x :=
  missing_iff check_986f4c53a5f9_10 x
example : tests check_986f4c53a5f9_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第三十六条（节选）　市和县（市、区）人民政府应当健全多元化投融资方式，推进相关资金整合使用。
并列两项任务
-/
def check_8b551e7085db_36 : Rule := ⟨"市和县（市、区）人民政府", "健全多元化投融资方式", "推进相关资金整合使用", []⟩
theorem rule_8b551e7085db_36 (x : Record) :
    review check_8b551e7085db_36 x = .missing ↔ gap check_8b551e7085db_36 x :=
  missing_iff check_8b551e7085db_36 x
example : tests check_8b551e7085db_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文节选
第三十一条（节选）　城市管理综合行政执法部门应当加强对协管人员的日常管理和业务培训，建立退出机制。
并列两项任务
-/
def check_0828bd8d83dc_31 : Rule := ⟨"城市管理综合行政执法部门", "加强对协管人员的日常管理和业务培训", "建立退出机制", []⟩
theorem rule_0828bd8d83dc_31 (x : Record) :
    review check_0828bd8d83dc_31 x = .missing ↔ gap check_0828bd8d83dc_31 x :=
  missing_iff check_0828bd8d83dc_31 x
example : tests check_0828bd8d83dc_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第八条（节选）　公民、法人和其他组织应当支持城市轨道交通建设，保护城市轨道交通设施设备，维护城市轨道交通安全运营秩序。
并列三项任务
-/
def check_41d7b33bcc53_8 : Rule := ⟨"公民、法人和其他组织", "支持城市轨道交通建设", "保护城市轨道交通设施设备", ["维护城市轨道交通安全运营秩序"]⟩
theorem rule_41d7b33bcc53_8 (x : Record) :
    review check_41d7b33bcc53_8 x = .missing ↔ gap check_41d7b33bcc53_8 x :=
  missing_iff check_41d7b33bcc53_8 x
example : tests check_41d7b33bcc53_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第十一条（节选）　工会、共青团、妇联、残联、工商联及其他社会组织应当协助人民政府开展就业促进工作，引导和帮助城乡劳动者实现就业，依法维护城乡劳动者的劳动权利。
并列三项任务
-/
def check_b038cac912cf_11 : Rule := ⟨"工会、共青团、妇联、残联、工商联及其他社会组织", "协助人民政府开展就业促进工作", "引导和帮助城乡劳动者实现就业", ["依法维护城乡劳动者的劳动权利"]⟩
theorem rule_b038cac912cf_11 (x : Record) :
    review check_b038cac912cf_11 x = .missing ↔ gap check_b038cac912cf_11 x :=
  missing_iff check_b038cac912cf_11 x
example : tests check_b038cac912cf_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第十三条（节选）　市和区(市)县人民政府应当建立健全公共就业服务体系，完善公共就业服务机构。
并列两项任务
-/
def check_b038cac912cf_13 : Rule := ⟨"市和区(市)县人民政府", "建立健全公共就业服务体系", "完善公共就业服务机构", []⟩
theorem rule_b038cac912cf_13 (x : Record) :
    review check_b038cac912cf_13 x = .missing ↔ gap check_b038cac912cf_13 x :=
  missing_iff check_b038cac912cf_13 x
example : tests check_b038cac912cf_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第二十四条（节选）　市和区(市)县人力资源社会保障部门应当定期组织开展职业技能培训需求调查，制定培训计划并组织实施。
并列两项任务
-/
def check_b038cac912cf_24 : Rule := ⟨"市和区(市)县人力资源社会保障部门", "定期组织开展职业技能培训需求调查", "制定培训计划并组织实施", []⟩
theorem rule_b038cac912cf_24 (x : Record) :
    review check_b038cac912cf_24 x = .missing ↔ gap check_b038cac912cf_24 x :=
  missing_iff check_b038cac912cf_24 x
example : tests check_b038cac912cf_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第二十七条（节选）　市和区(市)县人民政府应当制定职业院校建设规划，建立职业能力建设多元投人机制。
并列两项任务
-/
def check_b038cac912cf_27 : Rule := ⟨"市和区(市)县人民政府", "制定职业院校建设规划", "建立职业能力建设多元投人机制", []⟩
theorem rule_b038cac912cf_27 (x : Record) :
    review check_b038cac912cf_27 x = .missing ↔ gap check_b038cac912cf_27 x :=
  missing_iff check_b038cac912cf_27 x
example : tests check_b038cac912cf_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第二十八条（节选）　市和区(市)县人民政府应当建立高技能人才工作机制，鼓励企业和院校建立高技能人才培养和研修制度。
并列两项任务
-/
def check_b038cac912cf_28 : Rule := ⟨"市和区(市)县人民政府", "建立高技能人才工作机制", "鼓励企业和院校建立高技能人才培养和研修制度", []⟩
theorem rule_b038cac912cf_28 (x : Record) :
    review check_b038cac912cf_28 x = .missing ↔ gap check_b038cac912cf_28 x :=
  missing_iff check_b038cac912cf_28 x
example : tests check_b038cac912cf_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第三十一条（节选）　市和区(市)县人民政府相关部门应当组织开展职业技能竞赛，促进职业技能竞赛制度化、规范化和社会化。
并列两项任务
-/
def check_b038cac912cf_31 : Rule := ⟨"市和区(市)县人民政府相关部门", "组织开展职业技能竞赛", "促进职业技能竞赛制度化、规范化和社会化", []⟩
theorem rule_b038cac912cf_31 (x : Record) :
    review check_b038cac912cf_31 x = .missing ↔ gap check_b038cac912cf_31 x :=
  missing_iff check_b038cac912cf_31 x
example : tests check_b038cac912cf_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第四十九条（节选）　市和区(市)县人民政府应当建立和完善城乡一体、统一规范的人力资源市场体系，发挥市场在就业促进中的基础性作用。
并列两项任务
-/
def check_b038cac912cf_49 : Rule := ⟨"市和区(市)县人民政府", "建立和完善城乡一体、统一规范的人力资源市场体系", "发挥市场在就业促进中的基础性作用", []⟩
theorem rule_b038cac912cf_49 (x : Record) :
    review check_b038cac912cf_49 x = .missing ↔ gap check_b038cac912cf_49 x :=
  missing_iff check_b038cac912cf_49 x
example : tests check_b038cac912cf_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第五十条（节选）　市和区(市)县人民政府应当建立人力资源市场监管体系和供求信息发布制度，加强对人力资源流动和人才培养的引导。
并列两项任务
-/
def check_b038cac912cf_50 : Rule := ⟨"市和区(市)县人民政府", "建立人力资源市场监管体系和供求信息发布制度", "加强对人力资源流动和人才培养的引导", []⟩
theorem rule_b038cac912cf_50 (x : Record) :
    review check_b038cac912cf_50 x = .missing ↔ gap check_b038cac912cf_50 x :=
  missing_iff check_b038cac912cf_50 x
example : tests check_b038cac912cf_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第三十五条（节选）　市政工程设施主管部门应当建立管廊监管维护制度，明确管理职责。
并列两项任务
-/
def check_9d62371b0773_35 : Rule := ⟨"市政工程设施主管部门", "建立管廊监管维护制度", "明确管理职责", []⟩
theorem rule_9d62371b0773_35 (x : Record) :
    review check_9d62371b0773_35 x = .missing ↔ gap check_9d62371b0773_35 x :=
  missing_iff check_9d62371b0773_35 x
example : tests check_9d62371b0773_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文节选
第三十四条（节选）　市人民政府应当统筹全市数据安全管理工作，建立数据安全责任制，推进完善数据安全综合治理体系。
并列三项任务
-/
def check_d102e837a934_34 : Rule := ⟨"市人民政府", "统筹全市数据安全管理工作", "建立数据安全责任制", ["推进完善数据安全综合治理体系"]⟩
theorem rule_d102e837a934_34 (x : Record) :
    review check_d102e837a934_34 x = .missing ↔ gap check_d102e837a934_34 x :=
  missing_iff check_d102e837a934_34 x
example : tests check_d102e837a934_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市智慧蓉城促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245e68197454
原文节选
第九条（节选）　市和县（市、区）人民政府应当加快推进新一代移动通信、高速光网、工业互联网等通信网络基础设施建设，支持新一代互联网协议、移动通信网络和高速固定宽带网络部署应用，建设高速率、全覆盖的信息通信网络。
并列三项任务
-/
def check_ebf144c54044_9 : Rule := ⟨"市和县（市、区）人民政府", "加快推进新一代移动通信、高速光网、工业互联网等通信网络基础设施建设", "支持新一代互联网协议、移动通信网络和高速固定宽带网络部署应用", ["建设高速率、全覆盖的信息通信网络"]⟩
theorem rule_ebf144c54044_9 (x : Record) :
    review check_ebf144c54044_9 x = .missing ↔ gap check_ebf144c54044_9 x :=
  missing_iff check_ebf144c54044_9 x
example : tests check_ebf144c54044_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市智慧蓉城促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245e68197454
原文节选
第十一条（节选）　市和县（市、区）人民政府及有关部门应当加强公共安全、公共管理、公共服务、经济运行和地理信息领域感知终端建设，推动存量和增量感知终端接入城市物联感知平台，提升城市感知体系承载能力和共建共享水平。
并列三项任务
-/
def check_ebf144c54044_11 : Rule := ⟨"市和县（市、区）人民政府及有关部门", "加强公共安全、公共管理、公共服务、经济运行和地理信息领域感知终端建设", "推动存量和增量感知终端接入城市物联感知平台", ["提升城市感知体系承载能力和共建共享水平"]⟩
theorem rule_ebf144c54044_11 (x : Record) :
    review check_ebf144c54044_11 x = .missing ↔ gap check_ebf144c54044_11 x :=
  missing_iff check_ebf144c54044_11 x
example : tests check_ebf144c54044_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市智慧蓉城促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245e68197454
原文节选
第十五条（节选）　市和县（市、区）人民政府及其发展改革、经信、商务、财政、税务、金融、审计、统计、农业农村等部门应当推进全市统一的经济运行监测分析系统建设，推动经济增长、就业、物价、产业、投资、消费等国计民生数据汇聚整合，构建智能监测体系。
并列三项任务
-/
def check_ebf144c54044_15 : Rule := ⟨"市和县（市、区）人民政府及其发展改革、经信、商务、财政、税务、金融、审计、统计、农业农村等部门", "推进全市统一的经济运行监测分析系统建设", "推动经济增长、就业、物价、产业、投资、消费等国计民生数据汇聚整合", ["构建智能监测体系"]⟩
theorem rule_ebf144c54044_15 (x : Record) :
    review check_ebf144c54044_15 x = .missing ↔ gap check_ebf144c54044_15 x :=
  missing_iff check_ebf144c54044_15 x
example : tests check_ebf144c54044_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市智慧蓉城促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245e68197454
原文节选
第十六条（节选）　市和县（市、区）人民政府及有关部门应当健全社会诉求接诉即办、分类分级处置、提速办理等工作机制，推动12345热线平台与各类线上线下政务服务平台、蓉易诉在线诉讼平台、政府网站以及线下网格化服务管理工作联动融合，加强诉求引导分流、共性问题源头治理、重大问题通报等，推动实现各类诉求快速响应、高效办理、及时反馈。
并列四项任务
-/
def check_ebf144c54044_16 : Rule := ⟨"市和县（市、区）人民政府及有关部门", "健全社会诉求接诉即办、分类分级处置、提速办理等工作机制", "推动12345热线平台与各类线上线下政务服务平台、蓉易诉在线诉讼平台、政府网站以及线下网格化服务管理工作联动融合", ["加强诉求引导分流、共性问题源头治理、重大问题通报等", "推动实现各类诉求快速响应、高效办理、及时反馈"]⟩
theorem rule_ebf144c54044_16 (x : Record) :
    review check_ebf144c54044_16 x = .missing ↔ gap check_ebf144c54044_16 x :=
  missing_iff check_ebf144c54044_16 x
example : tests check_ebf144c54044_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市智慧蓉城促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245e68197454
原文节选
第十八条（节选）　市和县（市、区）人民政府及有关部门应当制定完善智慧蓉城规划、建设以及成果转化的相关政策措施，健全考核评估工作机制，促进城市全域数字化转型和高质量发展。
并列三项任务
-/
def check_ebf144c54044_18 : Rule := ⟨"市和县（市、区）人民政府及有关部门", "制定完善智慧蓉城规划、建设以及成果转化的相关政策措施", "健全考核评估工作机制", ["促进城市全域数字化转型和高质量发展"]⟩
theorem rule_ebf144c54044_18 (x : Record) :
    review check_ebf144c54044_18 x = .missing ↔ gap check_ebf144c54044_18 x :=
  missing_iff check_ebf144c54044_18 x
example : tests check_ebf144c54044_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56
原文节选
第十六条（节选）　生态环境主管部门应当组织开展入河排污口排查、监测、溯源工作，建立入河排污口名录，明确责任主体；
并列三项任务
-/
def check_709a0cf85ff7_16 : Rule := ⟨"生态环境主管部门", "组织开展入河排污口排查、监测、溯源工作", "建立入河排污口名录", ["明确责任主体"]⟩
theorem rule_709a0cf85ff7_16 (x : Record) :
    review check_709a0cf85ff7_16 x = .missing ↔ gap check_709a0cf85ff7_16 x :=
  missing_iff check_709a0cf85ff7_16 x
example : tests check_709a0cf85ff7_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第二十七条（节选）　市和县（市、区）人民政府应当统筹规划辖区内消防基础设施建设，加强战勤保障与物资储备，强化消防救援力量编配与实战训练，完善火灾应急响应及指挥调度机制，构建响应迅速、处置高效的消防救援体系。
并列五项任务
-/
def check_1fe73089caaf_27 : Rule := ⟨"市和县（市、区）人民政府", "统筹规划辖区内消防基础设施建设", "加强战勤保障与物资储备", ["强化消防救援力量编配与实战训练", "完善火灾应急响应及指挥调度机制", "构建响应迅速、处置高效的消防救援体系"]⟩
theorem rule_1fe73089caaf_27 (x : Record) :
    review check_1fe73089caaf_27 x = .missing ↔ gap check_1fe73089caaf_27 x :=
  missing_iff check_1fe73089caaf_27 x
example : tests check_1fe73089caaf_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第三十四条（节选）　市和县（市、区）人民政府应当加强消防安全监督检查的统筹协调，建立健全消防安全责任落实督促机制。
并列两项任务
-/
def check_1fe73089caaf_34 : Rule := ⟨"市和县（市、区）人民政府", "加强消防安全监督检查的统筹协调", "建立健全消防安全责任落实督促机制", []⟩
theorem rule_1fe73089caaf_34 (x : Record) :
    review check_1fe73089caaf_34 x = .missing ↔ gap check_1fe73089caaf_34 x :=
  missing_iff check_1fe73089caaf_34 x
example : tests check_1fe73089caaf_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市烟花爆竹燃放管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167aa9e63991fe4
原文节选
第九条（节选）　国家机关、人民团体、企业事业单位、社区居民委员会、村民委员会以及其他组织应当开展保护环境、安全燃放烟花爆竹的宣传教育，协助做好烟花爆竹燃放管理工作。
并列两项任务
-/
def check_700df2560ef4_9 : Rule := ⟨"国家机关、人民团体、企业事业单位、社区居民委员会、村民委员会以及其他组织", "开展保护环境、安全燃放烟花爆竹的宣传教育", "协助做好烟花爆竹燃放管理工作", []⟩
theorem rule_700df2560ef4_9 (x : Record) :
    review check_700df2560ef4_9 x = .missing ↔ gap check_700df2560ef4_9 x :=
  missing_iff check_700df2560ef4_9 x
example : tests check_700df2560ef4_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第八十五条（节选）　市住建主管部门应当建立本市统一的物业服务企业和物业服务行业专业人才名册，记录和披露相关信息。
并列两项任务
-/
def check_82d30cd49249_85 : Rule := ⟨"市住建主管部门", "建立本市统一的物业服务企业和物业服务行业专业人才名册", "记录和披露相关信息", []⟩
theorem rule_82d30cd49249_85 (x : Record) :
    review check_82d30cd49249_85 x = .missing ↔ gap check_82d30cd49249_85 x :=
  missing_iff check_82d30cd49249_85 x
example : tests check_82d30cd49249_85 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第九条（节选）　卫生健康、应急管理、红十字会等相关部门、人民团体应当采取多种形式，组织开展社会公众救灾避险、自救互救等急救知识和技能的宣传普及。
并列两项任务
-/
def check_584a32c36a02_9 : Rule := ⟨"卫生健康、应急管理、红十字会等相关部门、人民团体", "采取多种形式", "组织开展社会公众救灾避险、自救互救等急救知识和技能的宣传普及", []⟩
theorem rule_584a32c36a02_9 (x : Record) :
    review check_584a32c36a02_9 x = .missing ↔ gap check_584a32c36a02_9 x :=
  missing_iff check_584a32c36a02_9 x
example : tests check_584a32c36a02_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第十五条（节选）　市卫生健康主管部门应当建立和执行院前急救医生、护士、医疗辅助人员培训制度，制定具体实施办法。
并列两项任务
-/
def check_584a32c36a02_15 : Rule := ⟨"市卫生健康主管部门", "建立和执行院前急救医生、护士、医疗辅助人员培训制度", "制定具体实施办法", []⟩
theorem rule_584a32c36a02_15 (x : Record) :
    review check_584a32c36a02_15 x = .missing ↔ gap check_584a32c36a02_15 x :=
  missing_iff check_584a32c36a02_15 x
example : tests check_584a32c36a02_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第八条（节选）　国家机关和国有企业、事业单位应当支持所在城乡社区的发展治理，支持居（村）民委员会开展工作。
并列两项任务
-/
def check_67152250d4cb_8 : Rule := ⟨"国家机关和国有企业、事业单位", "支持所在城乡社区的发展治理", "支持居（村）民委员会开展工作", []⟩
theorem rule_67152250d4cb_8 (x : Record) :
    review check_67152250d4cb_8 x = .missing ↔ gap check_67152250d4cb_8 x :=
  missing_iff check_67152250d4cb_8 x
example : tests check_67152250d4cb_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第二十一条（节选）　司法行政部门应当指导居（村）民委员会健全社区人民调解组织网络，协助开展社区矫正工作，完善矛盾纠纷调解化解机制，发挥社区法律顾问、人民调解员、社会工作者等专业队伍在社区矛盾纠纷化解、教育帮扶和法律服务等方面的作用。
并列四项任务
-/
def check_67152250d4cb_21 : Rule := ⟨"司法行政部门", "指导居（村）民委员会健全社区人民调解组织网络", "协助开展社区矫正工作", ["完善矛盾纠纷调解化解机制", "发挥社区法律顾问、人民调解员、社会工作者等专业队伍在社区矛盾纠纷化解、教育帮扶和法律服务等方面的作用"]⟩
theorem rule_67152250d4cb_21 (x : Record) :
    review check_67152250d4cb_21 x = .missing ↔ gap check_67152250d4cb_21 x :=
  missing_iff check_67152250d4cb_21 x
example : tests check_67152250d4cb_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第二十四条（节选）　市和区（市）县人民政府应当建立完善集成政务、生活、商业等服务资源的一站式综合管理和服务信息平台，收集、整合社区基础数据，统筹公共管理、公共安全、公共服务等信息资源。
并列三项任务
-/
def check_67152250d4cb_24 : Rule := ⟨"市和区（市）县人民政府", "建立完善集成政务、生活、商业等服务资源的一站式综合管理和服务信息平台", "收集、整合社区基础数据", ["统筹公共管理、公共安全、公共服务等信息资源"]⟩
theorem rule_67152250d4cb_24 (x : Record) :
    review check_67152250d4cb_24 x = .missing ↔ gap check_67152250d4cb_24 x :=
  missing_iff check_67152250d4cb_24 x
example : tests check_67152250d4cb_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第三十一条（节选）　街道办事处和镇人民政府应当完善社区便民利民服务网络和平台，统筹提供政务服务、公用事业服务。
并列两项任务
-/
def check_67152250d4cb_31 : Rule := ⟨"街道办事处和镇人民政府", "完善社区便民利民服务网络和平台", "统筹提供政务服务、公用事业服务", []⟩
theorem rule_67152250d4cb_31 (x : Record) :
    review check_67152250d4cb_31 x = .missing ↔ gap check_67152250d4cb_31 x :=
  missing_iff check_67152250d4cb_31 x
example : tests check_67152250d4cb_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第三十五条（节选）　市市场监管、商务、金融、财政等部门应当建立社会企业扶持发展制度，完善支持措施。
并列两项任务
-/
def check_67152250d4cb_35 : Rule := ⟨"市市场监管、商务、金融、财政等部门", "建立社会企业扶持发展制度", "完善支持措施", []⟩
theorem rule_67152250d4cb_35 (x : Record) :
    review check_67152250d4cb_35 x = .missing ↔ gap check_67152250d4cb_35 x :=
  missing_iff check_67152250d4cb_35 x
example : tests check_67152250d4cb_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文节选
第二十九条（节选）　市和区（市）县人民政府应当加强社区教育经费的监督管理，提高使用效益。
并列两项任务
-/
def check_946588ca726c_29 : Rule := ⟨"市和区（市）县人民政府", "加强社区教育经费的监督管理", "提高使用效益", []⟩
theorem rule_946588ca726c_29 (x : Record) :
    review check_946588ca726c_29 x = .missing ↔ gap check_946588ca726c_29 x :=
  missing_iff check_946588ca726c_29 x
example : tests check_946588ca726c_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第三十四条（节选）　市和区（市）县人民政府应当完善人才引进政策，编制急需紧缺人才目录，建立市场化的人才发现和引进机制，吸引科技创新人才向本市集聚。
并列四项任务
-/
def check_74e310a9e7a9_34 : Rule := ⟨"市和区（市）县人民政府", "完善人才引进政策", "编制急需紧缺人才目录", ["建立市场化的人才发现和引进机制", "吸引科技创新人才向本市集聚"]⟩
theorem rule_74e310a9e7a9_34 (x : Record) :
    review check_74e310a9e7a9_34 x = .missing ↔ gap check_74e310a9e7a9_34 x :=
  missing_iff check_74e310a9e7a9_34 x
example : tests check_74e310a9e7a9_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第四十六条（节选）　市和区（市）县人民政府应当建立知识产权纠纷多元解决、知识产权侵权快速查处和维权援助等工作机制，加大知识产权保护力度。
并列两项任务
-/
def check_74e310a9e7a9_46 : Rule := ⟨"市和区（市）县人民政府", "建立知识产权纠纷多元解决、知识产权侵权快速查处和维权援助等工作机制", "加大知识产权保护力度", []⟩
theorem rule_74e310a9e7a9_46 (x : Record) :
    review check_74e310a9e7a9_46 x = .missing ↔ gap check_74e310a9e7a9_46 x :=
  missing_iff check_74e310a9e7a9_46 x
example : tests check_74e310a9e7a9_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第二十九条（节选）　市和区（市）县人民政府应当建立民用建筑用水、用电、用气、用热等数据共享机制，提升建筑能耗监测能力。
并列两项任务
-/
def check_f0914e60044f_29 : Rule := ⟨"市和区（市）县人民政府", "建立民用建筑用水、用电、用气、用热等数据共享机制", "提升建筑能耗监测能力", []⟩
theorem rule_f0914e60044f_29 (x : Record) :
    review check_f0914e60044f_29 x = .missing ↔ gap check_f0914e60044f_29 x :=
  missing_iff check_f0914e60044f_29 x
example : tests check_f0914e60044f_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市美丽宜居公园城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002
原文节选
第五十四条（节选）　市和区（市）县人民政府有关部门应当统筹城市经营性生态资源运营，推进公益性生态项目市场化运作，促进生态空间与生产场景、生活场景有机融合。
并列三项任务
-/
def check_959632bbfd68_54 : Rule := ⟨"市和区（市）县人民政府有关部门", "统筹城市经营性生态资源运营", "推进公益性生态项目市场化运作", ["促进生态空间与生产场景、生活场景有机融合"]⟩
theorem rule_959632bbfd68_54 (x : Record) :
    review check_959632bbfd68_54 x = .missing ↔ gap check_959632bbfd68_54 x :=
  missing_iff check_959632bbfd68_54 x
example : tests check_959632bbfd68_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第六条（节选）　市和区(市)县人民政府应当统筹城乡职业教育协调发展，促进城乡技术技能人才和实用性人才培养，促进城乡就业，推动城镇化进程。
并列四项任务
-/
def check_76cf1a8fa0d1_6 : Rule := ⟨"市和区(市)县人民政府", "统筹城乡职业教育协调发展", "促进城乡技术技能人才和实用性人才培养", ["促进城乡就业", "推动城镇化进程"]⟩
theorem rule_76cf1a8fa0d1_6 (x : Record) :
    review check_76cf1a8fa0d1_6 x = .missing ↔ gap check_76cf1a8fa0d1_6 x :=
  missing_iff check_76cf1a8fa0d1_6 x
example : tests check_76cf1a8fa0d1_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《成都市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a758a56b30a31
原文节选
第十条（节选）　海关、国家安全、邮政管理等部门应当建立协作机制，完善进出境邮件、快件监督管理机制，加强信息互换共享，推动实现邮件、快件便捷通关。
并列四项任务
-/
def check_a05e978f9e4b_10 : Rule := ⟨"海关、国家安全、邮政管理等部门", "建立协作机制", "完善进出境邮件、快件监督管理机制", ["加强信息互换共享", "推动实现邮件、快件便捷通关"]⟩
theorem rule_a05e978f9e4b_10 (x : Record) :
    review check_a05e978f9e4b_10 x = .missing ↔ gap check_a05e978f9e4b_10 x :=
  missing_iff check_a05e978f9e4b_10 x
example : tests check_a05e978f9e4b_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
