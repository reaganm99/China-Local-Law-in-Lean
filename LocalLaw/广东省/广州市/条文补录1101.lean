import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第十条（节选）　本市仲裁机构应当推进仲裁秘书职业化和专业化建设，强化业务能力培训和职业操守教育，制定仲裁秘书队伍分类分级管理办法、以能力贡献和职业操守为导向的评价考核办法。
并列三项任务
-/
def check_30f6a0731878_10 : Rule := ⟨"本市仲裁机构", "推进仲裁秘书职业化和专业化建设", "强化业务能力培训和职业操守教育", ["制定仲裁秘书队伍分类分级管理办法、以能力贡献和职业操守为导向的评价考核办法"]⟩
theorem rule_30f6a0731878_10 (x : Record) :
    review check_30f6a0731878_10 x = .missing ↔ gap check_30f6a0731878_10 x :=
  missing_iff check_30f6a0731878_10 x
example : tests check_30f6a0731878_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019304559eba6f6f
原文节选
第三条（节选）　市、区人民政府应当建立中小学生心理健康促进工作联席会议制度，加强中小学生心理健康服务体系建设，保障中小学生心理健康工作经费。
并列三项任务
-/
def check_bdab1d75184a_3 : Rule := ⟨"市、区人民政府", "建立中小学生心理健康促进工作联席会议制度", "加强中小学生心理健康服务体系建设", ["保障中小学生心理健康工作经费"]⟩
theorem rule_bdab1d75184a_3 (x : Record) :
    review check_bdab1d75184a_3 x = .missing ↔ gap check_bdab1d75184a_3 x :=
  missing_iff check_bdab1d75184a_3 x
example : tests check_bdab1d75184a_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市临空经济区条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d1a3d72817
原文节选
第八条（节选）　市人民政府应当加大对临空经济区的财政支持力度，支持临空经济区公共事业发展和基础设施建设。
并列两项任务
-/
def check_4c678874e1e1_8 : Rule := ⟨"市人民政府", "加大对临空经济区的财政支持力度", "支持临空经济区公共事业发展和基础设施建设", []⟩
theorem rule_4c678874e1e1_8 (x : Record) :
    review check_4c678874e1e1_8 x = .missing ↔ gap check_4c678874e1e1_8 x :=
  missing_iff check_4c678874e1e1_8 x
example : tests check_4c678874e1e1_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第十条（节选）　市、区人民政府及其有关部门应当加强优化营商环境的法律、法规、规章和政策措施的宣传，完善法治宣传教育考核体系，支持新闻媒体客观、公正地对营商环境进行舆论监督，建立舆情收集和回应机制。
并列四项任务
-/
def check_0b518ae15e59_10 : Rule := ⟨"市、区人民政府及其有关部门", "加强优化营商环境的法律、法规、规章和政策措施的宣传", "完善法治宣传教育考核体系", ["支持新闻媒体客观、公正地对营商环境进行舆论监督", "建立舆情收集和回应机制"]⟩
theorem rule_0b518ae15e59_10 (x : Record) :
    review check_0b518ae15e59_10 x = .missing ↔ gap check_0b518ae15e59_10 x :=
  missing_iff check_0b518ae15e59_10 x
example : tests check_0b518ae15e59_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第二十六条（节选）　相关部门应当加强政策引导，推动人工智能、可穿戴设备、车联网、物联网、远程医疗、网上新零售等领域数据采集标准化，推动数据要素流通体制机制研究和先行先试，引导培育数据交易市场，建立健全数据资源交易机制和定价机制，保护数据产品所有人、使用人依法获得数据产品的合法权益。
并列六项任务
-/
def check_0b518ae15e59_26 : Rule := ⟨"相关部门", "加强政策引导", "推动人工智能、可穿戴设备、车联网、物联网、远程医疗、网上新零售等领域数据采集标准化", ["推动数据要素流通体制机制研究和先行先试", "引导培育数据交易市场", "建立健全数据资源交易机制和定价机制", "保护数据产品所有人、使用人依法获得数据产品的合法权益"]⟩
theorem rule_0b518ae15e59_26 (x : Record) :
    review check_0b518ae15e59_26 x = .missing ↔ gap check_0b518ae15e59_26 x :=
  missing_iff check_0b518ae15e59_26 x
example : tests check_0b518ae15e59_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第五十条（节选）　市、区人民政府应当强化全球招商推介，加强投资促进服务，建立健全招商引资统筹协调、考核激励、跟踪服务机制。
并列三项任务
-/
def check_0b518ae15e59_50 : Rule := ⟨"市、区人民政府", "强化全球招商推介", "加强投资促进服务", ["建立健全招商引资统筹协调、考核激励、跟踪服务机制"]⟩
theorem rule_0b518ae15e59_50 (x : Record) :
    review check_0b518ae15e59_50 x = .missing ↔ gap check_0b518ae15e59_50 x :=
  missing_iff check_0b518ae15e59_50 x
example : tests check_0b518ae15e59_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第五十七条（节选）　市、区人民政府应当编制和严格执行生态环境保护规划，构建生态文明制度体系，强化生态文明建设监督保障；
并列三项任务
-/
def check_0b518ae15e59_57 : Rule := ⟨"市、区人民政府", "编制和严格执行生态环境保护规划", "构建生态文明制度体系", ["强化生态文明建设监督保障"]⟩
theorem rule_0b518ae15e59_57 (x : Record) :
    review check_0b518ae15e59_57 x = .missing ↔ gap check_0b518ae15e59_57 x :=
  missing_iff check_0b518ae15e59_57 x
example : tests check_0b518ae15e59_57 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第八十二条（节选）　人民法院应当完善执行联动机制，加强与政府相关部门、人民检察院以及企事业单位的协作，健全信息共享机制。
并列三项任务
-/
def check_0b518ae15e59_82 : Rule := ⟨"人民法院", "完善执行联动机制", "加强与政府相关部门、人民检察院以及企事业单位的协作", ["健全信息共享机制"]⟩
theorem rule_0b518ae15e59_82 (x : Record) :
    review check_0b518ae15e59_82 x = .missing ↔ gap check_0b518ae15e59_82 x :=
  missing_iff check_0b518ae15e59_82 x
example : tests check_0b518ae15e59_82 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第八十四条（节选）　市、区人民政府以及人民法院应当建立健全企业破产工作协调机制和破产费用多元化保障机制，统筹推进企业破产过程中的业务协调、费用保障、信息共享、财产处置、信用修复、职工安置、融资支持和风险防范等工作，提高企业破产工作的办理效率和社会效益。
并列三项任务
-/
def check_0b518ae15e59_84 : Rule := ⟨"市、区人民政府以及人民法院", "建立健全企业破产工作协调机制和破产费用多元化保障机制", "统筹推进企业破产过程中的业务协调、费用保障、信息共享、财产处置、信用修复、职工安置、融资支持和风险防范等工作", ["提高企业破产工作的办理效率和社会效益"]⟩
theorem rule_0b518ae15e59_84 (x : Record) :
    review check_0b518ae15e59_84 x = .missing ↔ gap check_0b518ae15e59_84 x :=
  missing_iff check_0b518ae15e59_84 x
example : tests check_0b518ae15e59_84 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第八十五条（节选）　人民法院应当加强对破产管理人、清算组的监督管理，健全对破产管理人的考核机制。
并列两项任务
-/
def check_0b518ae15e59_85 : Rule := ⟨"人民法院", "加强对破产管理人、清算组的监督管理", "健全对破产管理人的考核机制", []⟩
theorem rule_0b518ae15e59_85 (x : Record) :
    review check_0b518ae15e59_85 x = .missing ↔ gap check_0b518ae15e59_85 x :=
  missing_iff check_0b518ae15e59_85 x
example : tests check_0b518ae15e59_85 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第八十六条（节选）　人民法院应当优化破产流程，提高破产案件审判效率，完善执行与破产的信息交流和共享机制，推进执行与破产工作的有序衔接，探索建立重整识别、预重整等破产拯救机制，完善市场主体救治和退出机制。
并列六项任务
-/
def check_0b518ae15e59_86 : Rule := ⟨"人民法院", "优化破产流程", "提高破产案件审判效率", ["完善执行与破产的信息交流和共享机制", "推进执行与破产工作的有序衔接", "探索建立重整识别、预重整等破产拯救机制", "完善市场主体救治和退出机制"]⟩
theorem rule_0b518ae15e59_86 (x : Record) :
    review check_0b518ae15e59_86 x = .missing ↔ gap check_0b518ae15e59_86 x :=
  missing_iff check_0b518ae15e59_86 x
example : tests check_0b518ae15e59_86 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第八十八条（节选）　人民法院、人民检察院应当健全司法公开制度，优化升级司法公开平台。
并列两项任务
-/
def check_0b518ae15e59_88 : Rule := ⟨"人民法院、人民检察院", "健全司法公开制度", "优化升级司法公开平台", []⟩
theorem rule_0b518ae15e59_88 (x : Record) :
    review check_0b518ae15e59_88 x = .missing ↔ gap check_0b518ae15e59_88 x :=
  missing_iff check_0b518ae15e59_88 x
example : tests check_0b518ae15e59_88 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市低空经济发展条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef
原文节选
第十七条（节选）　市、区人民政府应当统筹安排资金支持低空经济产业创新活动，引导政府投资基金、国有资本、社会资本等参与低空经济产业投资。
并列两项任务
-/
def check_565ba11932a5_17 : Rule := ⟨"市、区人民政府", "统筹安排资金支持低空经济产业创新活动", "引导政府投资基金、国有资本、社会资本等参与低空经济产业投资", []⟩
theorem rule_565ba11932a5_17 (x : Record) :
    review check_565ba11932a5_17 x = .missing ↔ gap check_565ba11932a5_17 x :=
  missing_iff check_565ba11932a5_17 x
example : tests check_565ba11932a5_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市低空经济发展条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef
原文节选
第二十条（节选）　市、区人民政府及有关部门应当加强低空经济领域知识产权保护，建立健全企业海外知识产权纠纷应对机制。
并列两项任务
-/
def check_565ba11932a5_20 : Rule := ⟨"市、区人民政府及有关部门", "加强低空经济领域知识产权保护", "建立健全企业海外知识产权纠纷应对机制", []⟩
theorem rule_565ba11932a5_20 (x : Record) :
    review check_565ba11932a5_20 x = .missing ↔ gap check_565ba11932a5_20 x :=
  missing_iff check_565ba11932a5_20 x
example : tests check_565ba11932a5_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市低空经济发展条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef
原文节选
第二十三条（节选）　市交通运输部门应当组织有关部门编制并发布低空经济应用场景清单，加大应用场景推广。
并列两项任务
-/
def check_565ba11932a5_23 : Rule := ⟨"市交通运输部门", "组织有关部门编制并发布低空经济应用场景清单", "加大应用场景推广", []⟩
theorem rule_565ba11932a5_23 (x : Record) :
    review check_565ba11932a5_23 x = .missing ↔ gap check_565ba11932a5_23 x :=
  missing_iff check_565ba11932a5_23 x
example : tests check_565ba11932a5_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第四十七条（节选）　市、区人民政府应当鼓励开展供水和节约用水的科学技术研发，推广应用先进技术、工艺、设备和新型环保材料，提高水质和水的利用率，提高信息化、智能化管理水平，促进节约用水。
并列五项任务
-/
def check_4e2181b9fd90_47 : Rule := ⟨"市、区人民政府", "鼓励开展供水和节约用水的科学技术研发", "推广应用先进技术、工艺、设备和新型环保材料", ["提高水质和水的利用率", "提高信息化、智能化管理水平", "促进节约用水"]⟩
theorem rule_4e2181b9fd90_47 (x : Record) :
    review check_4e2181b9fd90_47 x = .missing ↔ gap check_4e2181b9fd90_47 x :=
  missing_iff check_4e2181b9fd90_47 x
example : tests check_4e2181b9fd90_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第四条（节选）　市、区人民政府应当加强对本行政区域内供用电工作的领导，建立工作协调机制，协调解决供用电工作中的重大问题，鼓励社会资本参与电力供应业务，推动新型电力系统建设，促进能源绿色低碳发展。
并列六项任务
-/
def check_29dd1a75d8ad_4 : Rule := ⟨"市、区人民政府", "加强对本行政区域内供用电工作的领导", "建立工作协调机制", ["协调解决供用电工作中的重大问题", "鼓励社会资本参与电力供应业务", "推动新型电力系统建设", "促进能源绿色低碳发展"]⟩
theorem rule_29dd1a75d8ad_4 (x : Record) :
    review check_29dd1a75d8ad_4 x = .missing ↔ gap check_29dd1a75d8ad_4 x :=
  missing_iff check_29dd1a75d8ad_4 x
example : tests check_29dd1a75d8ad_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第十一条（节选）　市、区人民政府应当统筹规划、建设农村供电设施，加强对特色小镇、新乡村示范带等用电保障，保障乡村发展用电需求。
并列三项任务
-/
def check_29dd1a75d8ad_11 : Rule := ⟨"市、区人民政府", "统筹规划、建设农村供电设施", "加强对特色小镇、新乡村示范带等用电保障", ["保障乡村发展用电需求"]⟩
theorem rule_29dd1a75d8ad_11 (x : Record) :
    review check_29dd1a75d8ad_11 x = .missing ↔ gap check_29dd1a75d8ad_11 x :=
  missing_iff check_29dd1a75d8ad_11 x
example : tests check_29dd1a75d8ad_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第十二条（节选）　市、区人民政府应当完善政府信息公开制度，拓宽公开渠道，推进决策、执行、管理、服务、结果等公开。
并列三项任务
-/
def check_d6ee9170b8fc_12 : Rule := ⟨"市、区人民政府", "完善政府信息公开制度", "拓宽公开渠道", ["推进决策、执行、管理、服务、结果等公开"]⟩
theorem rule_d6ee9170b8fc_12 (x : Record) :
    review check_d6ee9170b8fc_12 x = .missing ↔ gap check_d6ee9170b8fc_12 x :=
  missing_iff check_d6ee9170b8fc_12 x
example : tests check_d6ee9170b8fc_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第四十五条（节选）　市、区人民政府应当建立行政执法的保障机制，保障行政执法主体履行行政执法职责必需的经费、场所、物资、设备、装备和人员等行政执法资源。
并列两项任务
-/
def check_d6ee9170b8fc_45 : Rule := ⟨"市、区人民政府", "建立行政执法的保障机制", "保障行政执法主体履行行政执法职责必需的经费、场所、物资、设备、装备和人员等行政执法资源", []⟩
theorem rule_d6ee9170b8fc_45 (x : Record) :
    review check_d6ee9170b8fc_45 x = .missing ↔ gap check_d6ee9170b8fc_45 x :=
  missing_iff check_d6ee9170b8fc_45 x
example : tests check_d6ee9170b8fc_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第五十二条（节选）　市、区财政部门应当细化预算编制项目，提高预算编制的合法性、完整性、科学性和规范性。
并列两项任务
-/
def check_d6ee9170b8fc_52 : Rule := ⟨"市、区财政部门", "细化预算编制项目", "提高预算编制的合法性、完整性、科学性和规范性", []⟩
theorem rule_d6ee9170b8fc_52 (x : Record) :
    review check_d6ee9170b8fc_52 x = .missing ↔ gap check_d6ee9170b8fc_52 x :=
  missing_iff check_d6ee9170b8fc_52 x
example : tests check_d6ee9170b8fc_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第五十八条（节选）　市、区人民政府应当完善领导干部任职前法律知识考查和依法行政能力测试制度，实行公务员晋升依法行政考核制度。
并列两项任务
-/
def check_d6ee9170b8fc_58 : Rule := ⟨"市、区人民政府", "完善领导干部任职前法律知识考查和依法行政能力测试制度", "实行公务员晋升依法行政考核制度", []⟩
theorem rule_d6ee9170b8fc_58 (x : Record) :
    review check_d6ee9170b8fc_58 x = .missing ↔ gap check_d6ee9170b8fc_58 x :=
  missing_iff check_d6ee9170b8fc_58 x
example : tests check_d6ee9170b8fc_58 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第六十条（节选）　市、区人民政府应当建立健全政府法律顾问、公职律师制度，完善政府法律顾问、公职律师工作机制。
并列两项任务
-/
def check_d6ee9170b8fc_60 : Rule := ⟨"市、区人民政府", "建立健全政府法律顾问、公职律师制度", "完善政府法律顾问、公职律师工作机制", []⟩
theorem rule_d6ee9170b8fc_60 (x : Record) :
    review check_d6ee9170b8fc_60 x = .missing ↔ gap check_d6ee9170b8fc_60 x :=
  missing_iff check_d6ee9170b8fc_60 x
example : tests check_d6ee9170b8fc_60 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第二十五条（节选）　市、区人民政府应当建立和完善多元化的信息产业投融资机制，鼓励和引导企业、其他经济组织和个人投资信息产业。
并列两项任务
-/
def check_ee33a9bef93f_25 : Rule := ⟨"市、区人民政府", "建立和完善多元化的信息产业投融资机制", "鼓励和引导企业、其他经济组织和个人投资信息产业", []⟩
theorem rule_ee33a9bef93f_25 (x : Record) :
    review check_ee33a9bef93f_25 x = .missing ↔ gap check_ee33a9bef93f_25 x :=
  missing_iff check_ee33a9bef93f_25 x
example : tests check_ee33a9bef93f_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第二十七条（节选）　市、区人民政府应当制定扶持政策，促进信息服务企业的发展。
并列两项任务
-/
def check_ee33a9bef93f_27 : Rule := ⟨"市、区人民政府", "制定扶持政策", "促进信息服务企业的发展", []⟩
theorem rule_ee33a9bef93f_27 (x : Record) :
    review check_ee33a9bef93f_27 x = .missing ↔ gap check_ee33a9bef93f_27 x :=
  missing_iff check_ee33a9bef93f_27 x
example : tests check_ee33a9bef93f_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第三十二条（节选）　市、区人民政府应当扶持本市信息化行业组织的发展，支持信息化行业组织建立健全各项自律性管理制度，指导其制定并组织实施行业职业道德准则。
并列三项任务
-/
def check_ee33a9bef93f_32 : Rule := ⟨"市、区人民政府", "扶持本市信息化行业组织的发展", "支持信息化行业组织建立健全各项自律性管理制度", ["指导其制定并组织实施行业职业道德准则"]⟩
theorem rule_ee33a9bef93f_32 (x : Record) :
    review check_ee33a9bef93f_32 x = .missing ↔ gap check_ee33a9bef93f_32 x :=
  missing_iff check_ee33a9bef93f_32 x
example : tests check_ee33a9bef93f_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第三十三条（节选）　市、区人民政府及相关行政管理部门应当制定具体政策和措施，扶持和引导社区信息化建设，构建社区服务管理信息平台，改善社区服务和管理。
并列四项任务
-/
def check_ee33a9bef93f_33 : Rule := ⟨"市、区人民政府及相关行政管理部门", "制定具体政策和措施", "扶持和引导社区信息化建设", ["构建社区服务管理信息平台", "改善社区服务和管理"]⟩
theorem rule_ee33a9bef93f_33 (x : Record) :
    review check_ee33a9bef93f_33 x = .missing ↔ gap check_ee33a9bef93f_33 x :=
  missing_iff check_ee33a9bef93f_33 x
example : tests check_ee33a9bef93f_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第三十四条（节选）　市、区人民政府及相关行政管理部门应当加强对农村的信息服务和指导，建立农业信息收集和发布制度，推广信息技术在农业生产、农村社会管理、农村文化生活等方面的应用，促进农村经济社会发展。
并列四项任务
-/
def check_ee33a9bef93f_34 : Rule := ⟨"市、区人民政府及相关行政管理部门", "加强对农村的信息服务和指导", "建立农业信息收集和发布制度", ["推广信息技术在农业生产、农村社会管理、农村文化生活等方面的应用", "促进农村经济社会发展"]⟩
theorem rule_ee33a9bef93f_34 (x : Record) :
    review check_ee33a9bef93f_34 x = .missing ↔ gap check_ee33a9bef93f_34 x :=
  missing_iff check_ee33a9bef93f_34 x
example : tests check_ee33a9bef93f_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第三十五条（节选）　市、区人民政府应当推动企业建立和完善信用评价、网上交易、物流系统，促进电子商务的发展。
并列两项任务
-/
def check_ee33a9bef93f_35 : Rule := ⟨"市、区人民政府", "推动企业建立和完善信用评价、网上交易、物流系统", "促进电子商务的发展", []⟩
theorem rule_ee33a9bef93f_35 (x : Record) :
    review check_ee33a9bef93f_35 x = .missing ↔ gap check_ee33a9bef93f_35 x :=
  missing_iff check_ee33a9bef93f_35 x
example : tests check_ee33a9bef93f_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第三十六条（节选）　市、区人民政府应当鼓励和引导企业应用信息技术改造传统产业，促进传统产业的转型升级，推进信息化和工业化的融合。
并列三项任务
-/
def check_ee33a9bef93f_36 : Rule := ⟨"市、区人民政府", "鼓励和引导企业应用信息技术改造传统产业", "促进传统产业的转型升级", ["推进信息化和工业化的融合"]⟩
theorem rule_ee33a9bef93f_36 (x : Record) :
    review check_ee33a9bef93f_36 x = .missing ↔ gap check_ee33a9bef93f_36 x :=
  missing_iff check_ee33a9bef93f_36 x
example : tests check_ee33a9bef93f_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文节选
第二条（节选）　市、区人民政府应当加强停车场工作的组织领导，建立健全综合协调机制，统筹推进停车场规划、建设、管理等工作。
并列三项任务
-/
def check_bf1f06d0e7b9_2 : Rule := ⟨"市、区人民政府", "加强停车场工作的组织领导", "建立健全综合协调机制", ["统筹推进停车场规划、建设、管理等工作"]⟩
theorem rule_bf1f06d0e7b9_2 (x : Record) :
    review check_bf1f06d0e7b9_2 x = .missing ↔ gap check_bf1f06d0e7b9_2 x :=
  missing_iff check_bf1f06d0e7b9_2 x
example : tests check_bf1f06d0e7b9_2 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第八条（节选）　市、区人民政府应当推动公共图书馆建立和运行法人治理机制，建立和完善理事会等法人治理机构。
并列两项任务
-/
def check_c0555304d246_8 : Rule := ⟨"市、区人民政府", "推动公共图书馆建立和运行法人治理机制", "建立和完善理事会等法人治理机构", []⟩
theorem rule_c0555304d246_8 (x : Record) :
    review check_c0555304d246_8 x = .missing ↔ gap check_c0555304d246_8 x :=
  missing_iff check_c0555304d246_8 x
example : tests check_c0555304d246_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第十七条（节选）　市、区人民政府应当建立以企业和机构为主体、社区为纽带、满足老年人服务需求的居家社区养老服务网络，完善居家社区养老服务政策和基本公共服务，推动和支持企业事业单位、社会组织等为城乡老年人提供多样化居家社区养老服务。
并列三项任务
-/
def check_9082bdd79955_17 : Rule := ⟨"市、区人民政府", "建立以企业和机构为主体、社区为纽带、满足老年人服务需求的居家社区养老服务网络", "完善居家社区养老服务政策和基本公共服务", ["推动和支持企业事业单位、社会组织等为城乡老年人提供多样化居家社区养老服务"]⟩
theorem rule_9082bdd79955_17 (x : Record) :
    review check_9082bdd79955_17 x = .missing ↔ gap check_9082bdd79955_17 x :=
  missing_iff check_9082bdd79955_17 x
example : tests check_9082bdd79955_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第四十八条（节选）　市人力资源社会保障、民政部门应当建立养老服务从业人员的职业技能评价体系，完善技能培训制度以及激励机制。
并列两项任务
-/
def check_9082bdd79955_48 : Rule := ⟨"市人力资源社会保障、民政部门", "建立养老服务从业人员的职业技能评价体系", "完善技能培训制度以及激励机制", []⟩
theorem rule_9082bdd79955_48 (x : Record) :
    review check_9082bdd79955_48 x = .missing ↔ gap check_9082bdd79955_48 x :=
  missing_iff check_9082bdd79955_48 x
example : tests check_9082bdd79955_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第五十八条（节选）　区民政部门应当组织做好信息采集和录入工作，引导养老服务组织将有关信息与为老服务综合平台对接。
并列两项任务
-/
def check_9082bdd79955_58 : Rule := ⟨"区民政部门", "组织做好信息采集和录入工作", "引导养老服务组织将有关信息与为老服务综合平台对接", []⟩
theorem rule_9082bdd79955_58 (x : Record) :
    review check_9082bdd79955_58 x = .missing ↔ gap check_9082bdd79955_58 x :=
  missing_iff check_9082bdd79955_58 x
example : tests check_9082bdd79955_58 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市南沙人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b69e3e61752
原文节选
第十五条（节选）　南沙区人民政府、市卫生健康行政管理部门应当完善人才医疗便捷服务，建立健全就诊协调保障机制，推动医疗卫生机构实行跨境医疗保险直接结算服务。
并列三项任务
-/
def check_8a8bb6c8741e_15 : Rule := ⟨"南沙区人民政府、市卫生健康行政管理部门", "完善人才医疗便捷服务", "建立健全就诊协调保障机制", ["推动医疗卫生机构实行跨境医疗保险直接结算服务"]⟩
theorem rule_8a8bb6c8741e_15 (x : Record) :
    review check_8a8bb6c8741e_15 x = .missing ↔ gap check_8a8bb6c8741e_15 x :=
  missing_iff check_8a8bb6c8741e_15 x
example : tests check_8a8bb6c8741e_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第四十九条（节选）　市人民政府应当组织有关部门制定供水、供气等管线入户和空调等户外设施设备安装规范，保障居民生活便利。
并列两项任务
-/
def check_f9130055c8cc_49 : Rule := ⟨"市人民政府", "组织有关部门制定供水、供气等管线入户和空调等户外设施设备安装规范", "保障居民生活便利", []⟩
theorem rule_f9130055c8cc_49 (x : Record) :
    review check_f9130055c8cc_49 x = .missing ↔ gap check_f9130055c8cc_49 x :=
  missing_iff check_f9130055c8cc_49 x
example : tests check_f9130055c8cc_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文节选
第四条（节选）　市、区人民政府应当加强本行政区域内反餐饮浪费工作的统筹协调，保障工作经费，建立健全反餐饮浪费综合治理体系和工作机制，推进反餐饮浪费工作。
并列四项任务
-/
def check_dda2d2695802_4 : Rule := ⟨"市、区人民政府", "加强本行政区域内反餐饮浪费工作的统筹协调", "保障工作经费", ["建立健全反餐饮浪费综合治理体系和工作机制", "推进反餐饮浪费工作"]⟩
theorem rule_dda2d2695802_4 (x : Record) :
    review check_dda2d2695802_4 x = .missing ↔ gap check_dda2d2695802_4 x :=
  missing_iff check_dda2d2695802_4 x
example : tests check_dda2d2695802_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文节选
第八条（节选）　消费者委员会应当倡导勤俭节约的餐饮经营服务和消费方式，引导餐饮服务经营者履行社会责任、创新经营方式，引导消费者适量点餐、文明节约用餐、防止餐饮浪费。
并列三项任务
-/
def check_dda2d2695802_8 : Rule := ⟨"消费者委员会", "倡导勤俭节约的餐饮经营服务和消费方式", "引导餐饮服务经营者履行社会责任、创新经营方式", ["引导消费者适量点餐、文明节约用餐、防止餐饮浪费"]⟩
theorem rule_dda2d2695802_8 (x : Record) :
    review check_dda2d2695802_8 x = .missing ↔ gap check_dda2d2695802_8 x :=
  missing_iff check_dda2d2695802_8 x
example : tests check_dda2d2695802_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文节选
第十五条（节选）　国家机关、群团组织、事业单位、企业和其他社会组织等单位应当建立健全本单位反餐饮浪费规章制度，加强宣传教育，强化单位食堂反餐饮浪费管理。
并列三项任务
-/
def check_dda2d2695802_15 : Rule := ⟨"国家机关、群团组织、事业单位、企业和其他社会组织等单位", "建立健全本单位反餐饮浪费规章制度", "加强宣传教育", ["强化单位食堂反餐饮浪费管理"]⟩
theorem rule_dda2d2695802_15 (x : Record) :
    review check_dda2d2695802_15 x = .missing ↔ gap check_dda2d2695802_15 x :=
  missing_iff check_dda2d2695802_15 x
example : tests check_dda2d2695802_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第六十五条（节选）　市、区人民政府应当加强与粤港澳大湾区、广州都市圈其他关联城市的国土空间规划对接，统筹空间资源利用，推进区域一体化高质量发展。
并列三项任务
-/
def check_394abda6a156_65 : Rule := ⟨"市、区人民政府", "加强与粤港澳大湾区、广州都市圈其他关联城市的国土空间规划对接", "统筹空间资源利用", ["推进区域一体化高质量发展"]⟩
theorem rule_394abda6a156_65 (x : Record) :
    review check_394abda6a156_65 x = .missing ↔ gap check_394abda6a156_65 x :=
  missing_iff check_394abda6a156_65 x
example : tests check_394abda6a156_65 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第八条（节选）　市、区人民政府应当制定本行政区域内城中村改造资金平衡方案，统筹区域内改造资金安排。
并列两项任务
-/
def check_b0f3d1000090_8 : Rule := ⟨"市、区人民政府", "制定本行政区域内城中村改造资金平衡方案", "统筹区域内改造资金安排", []⟩
theorem rule_b0f3d1000090_8 (x : Record) :
    review check_b0f3d1000090_8 x = .missing ↔ gap check_b0f3d1000090_8 x :=
  missing_iff check_b0f3d1000090_8 x
example : tests check_b0f3d1000090_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第二十九条（节选）　市、区人民政府应当开展预防和制止家庭暴力的法制宣传教育，做好预防和制止家庭暴力工作。
并列两项任务
-/
def check_9b8b8c0ce158_29 : Rule := ⟨"市、区人民政府", "开展预防和制止家庭暴力的法制宣传教育", "做好预防和制止家庭暴力工作", []⟩
theorem rule_9b8b8c0ce158_29 (x : Record) :
    review check_9b8b8c0ce158_29 x = .missing ↔ gap check_9b8b8c0ce158_29 x :=
  missing_iff check_9b8b8c0ce158_29 x
example : tests check_9b8b8c0ce158_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第二十七条（节选）　学校应当加强食品安全管理，落实学校食品安全校长、园长第一责任人制，建立健全并落实有关食品安全、厨具管理等制度，规范从业人员操作指引，定期组织开展食品安全隐患排查。
并列五项任务
-/
def check_ae4730b3c2da_27 : Rule := ⟨"学校", "加强食品安全管理", "落实学校食品安全校长、园长第一责任人制", ["建立健全并落实有关食品安全、厨具管理等制度", "规范从业人员操作指引", "定期组织开展食品安全隐患排查"]⟩
theorem rule_ae4730b3c2da_27 (x : Record) :
    review check_ae4730b3c2da_27 x = .missing ↔ gap check_ae4730b3c2da_27 x :=
  missing_iff check_ae4730b3c2da_27 x
example : tests check_ae4730b3c2da_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第二十五条（节选）　市、区人民政府应当建立健全打击防范电信网络诈骗协调工作机制，统筹推进本行政区域内打击防范电信网络诈骗工作。
并列两项任务
-/
def check_139a36455d9b_25 : Rule := ⟨"市、区人民政府", "建立健全打击防范电信网络诈骗协调工作机制", "统筹推进本行政区域内打击防范电信网络诈骗工作", []⟩
theorem rule_139a36455d9b_25 (x : Record) :
    review check_139a36455d9b_25 x = .missing ↔ gap check_139a36455d9b_25 x :=
  missing_iff check_139a36455d9b_25 x
example : tests check_139a36455d9b_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第三十七条（节选）　市、区平安建设组织协调机构应当推动建立健全矛盾纠纷多元化解机制，发挥人民调解、行政调解、司法调解、商事调解、行业调解、专业调解、诉讼、仲裁、行政裁决、行政复议等作用，促进社会矛盾纠纷及时有效化解。
并列三项任务
-/
def check_139a36455d9b_37 : Rule := ⟨"市、区平安建设组织协调机构", "推动建立健全矛盾纠纷多元化解机制", "发挥人民调解、行政调解、司法调解、商事调解、行业调解、专业调解、诉讼、仲裁、行政裁决、行政复议等作用", ["促进社会矛盾纠纷及时有效化解"]⟩
theorem rule_139a36455d9b_37 (x : Record) :
    review check_139a36455d9b_37 x = .missing ↔ gap check_139a36455d9b_37 x :=
  missing_iff check_139a36455d9b_37 x
example : tests check_139a36455d9b_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第四十二条（节选）　卫生健康部门、医疗机构应当及时处理医疗纠纷，引导患方通过协商、调解、诉讼等合法途径解决医疗纠纷。
并列两项任务
-/
def check_139a36455d9b_42 : Rule := ⟨"卫生健康部门、医疗机构", "及时处理医疗纠纷", "引导患方通过协商、调解、诉讼等合法途径解决医疗纠纷", []⟩
theorem rule_139a36455d9b_42 (x : Record) :
    review check_139a36455d9b_42 x = .missing ↔ gap check_139a36455d9b_42 x :=
  missing_iff check_139a36455d9b_42 x
example : tests check_139a36455d9b_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第六条（节选）　建筑业、建筑装饰、物业管理、建筑废弃物处置等相关行业协会应当建立行业自律规范，督促会员单位落实建筑废弃物相关法律法规要求、遵守行业规范、加强安全管理等工作；
并列两项任务
-/
def check_a50098e4f01b_6 : Rule := ⟨"建筑业、建筑装饰、物业管理、建筑废弃物处置等相关行业协会", "建立行业自律规范", "督促会员单位落实建筑废弃物相关法律法规要求、遵守行业规范、加强安全管理等工作", []⟩
theorem rule_a50098e4f01b_6 (x : Record) :
    review check_a50098e4f01b_6 x = .missing ↔ gap check_a50098e4f01b_6 x :=
  missing_iff check_a50098e4f01b_6 x
example : tests check_a50098e4f01b_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第十五条（节选）　市、区人民政府应当推动粤港澳大湾区快递业协同发展，支持快递企业开展国际快递业务，培育国际快递骨干企业，加强与港澳企业、其他国家和地区企业的交流合作。
并列四项任务
-/
def check_66dcc5a3f5d9_15 : Rule := ⟨"市、区人民政府", "推动粤港澳大湾区快递业协同发展", "支持快递企业开展国际快递业务", ["培育国际快递骨干企业", "加强与港澳企业、其他国家和地区企业的交流合作"]⟩
theorem rule_66dcc5a3f5d9_15 (x : Record) :
    review check_66dcc5a3f5d9_15 x = .missing ↔ gap check_66dcc5a3f5d9_15 x :=
  missing_iff check_66dcc5a3f5d9_15 x
example : tests check_66dcc5a3f5d9_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第十六条（节选）　市、区人民政府应当建立健全快递业服务乡村振兴的工作机制，完善区、镇、村三级农村配送网络，加强农产品冷链快递物流设施建设，建立覆盖农产品生产、加工、运输、储存、销售等环节的全程冷链快递物流体系。
并列四项任务
-/
def check_66dcc5a3f5d9_16 : Rule := ⟨"市、区人民政府", "建立健全快递业服务乡村振兴的工作机制", "完善区、镇、村三级农村配送网络", ["加强农产品冷链快递物流设施建设", "建立覆盖农产品生产、加工、运输、储存、销售等环节的全程冷链快递物流体系"]⟩
theorem rule_66dcc5a3f5d9_16 (x : Record) :
    review check_66dcc5a3f5d9_16 x = .missing ↔ gap check_66dcc5a3f5d9_16 x :=
  missing_iff check_66dcc5a3f5d9_16 x
example : tests check_66dcc5a3f5d9_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市房屋租赁管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174099f4b89500a
原文节选
第八条（节选）　本市房地产租赁协会、房地产经纪协会应当制定行业自律规范，建立行业服务质量信誉评价机制，协助做好房屋租赁的相关管理工作，接受房屋行政主管部门的指导。
并列四项任务
-/
def check_10f9a8bd0f4f_8 : Rule := ⟨"本市房地产租赁协会、房地产经纪协会", "制定行业自律规范", "建立行业服务质量信誉评价机制", ["协助做好房屋租赁的相关管理工作", "接受房屋行政主管部门的指导"]⟩
theorem rule_10f9a8bd0f4f_8 (x : Record) :
    review check_10f9a8bd0f4f_8 x = .missing ↔ gap check_10f9a8bd0f4f_8 x :=
  missing_iff check_10f9a8bd0f4f_8 x
example : tests check_10f9a8bd0f4f_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第四十一条（节选）　市、区人民政府应当组织编制公共排水、污水处理、内涝抢险、城镇污水处理产生的污泥处理处置应急预案，统筹安排应对突发事件以及内涝抢险所必需的物资。
并列两项任务
-/
def check_a15888d3b283_41 : Rule := ⟨"市、区人民政府", "组织编制公共排水、污水处理、内涝抢险、城镇污水处理产生的污泥处理处置应急预案", "统筹安排应对突发事件以及内涝抢险所必需的物资", []⟩
theorem rule_a15888d3b283_41 (x : Record) :
    review check_a15888d3b283_41 x = .missing ↔ gap check_a15888d3b283_41 x :=
  missing_iff check_a15888d3b283_41 x
example : tests check_a15888d3b283_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第十四条（节选）　教育、科技、人力资源社会保障部门应当推动高等学校、职业院校、科研机构等与民营经济组织的对接合作，开展技术技能人才订单式培养，推广现代学徒制、企业新型学徒制，深化产学研合作、实习实训基地共建等人才培养模式。
并列四项任务
-/
def check_74a02a9f1691_14 : Rule := ⟨"教育、科技、人力资源社会保障部门", "推动高等学校、职业院校、科研机构等与民营经济组织的对接合作", "开展技术技能人才订单式培养", ["推广现代学徒制、企业新型学徒制", "深化产学研合作、实习实训基地共建等人才培养模式"]⟩
theorem rule_74a02a9f1691_14 (x : Record) :
    review check_74a02a9f1691_14 x = .missing ↔ gap check_74a02a9f1691_14 x :=
  missing_iff check_74a02a9f1691_14 x
example : tests check_74a02a9f1691_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第十八条（节选）　市、区人民政府及其有关部门应当建立大型企业与中小民营经济组织协同合作机制，组织大型企业和中小民营经济组织开展项目投资、技术对接、场景开放、供应链协同等活动，提高产业链上下游协同协作水平。
并列三项任务
-/
def check_74a02a9f1691_18 : Rule := ⟨"市、区人民政府及其有关部门", "建立大型企业与中小民营经济组织协同合作机制", "组织大型企业和中小民营经济组织开展项目投资、技术对接、场景开放、供应链协同等活动", ["提高产业链上下游协同协作水平"]⟩
theorem rule_74a02a9f1691_18 (x : Record) :
    review check_74a02a9f1691_18 x = .missing ↔ gap check_74a02a9f1691_18 x :=
  missing_iff check_74a02a9f1691_18 x
example : tests check_74a02a9f1691_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第三十一条（节选）　市、区人民政府及其有关部门应当培育和发展各类行业协会、商会等社会组织，发挥行业协会和商会资源对接、服务引领和专业协调的功能。
并列两项任务
-/
def check_74a02a9f1691_31 : Rule := ⟨"市、区人民政府及其有关部门", "培育和发展各类行业协会、商会等社会组织", "发挥行业协会和商会资源对接、服务引领和专业协调的功能", []⟩
theorem rule_74a02a9f1691_31 (x : Record) :
    review check_74a02a9f1691_31 x = .missing ↔ gap check_74a02a9f1691_31 x :=
  missing_iff check_74a02a9f1691_31 x
example : tests check_74a02a9f1691_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa9fb883a70
原文节选
第二条（节选）　市、区人民政府应当建立健全政务服务工作机制，制定完善政务服务重大政策措施，研究解决政务服务工作中的重大问题。
并列三项任务
-/
def check_8965c6c24b5d_2 : Rule := ⟨"市、区人民政府", "建立健全政务服务工作机制", "制定完善政务服务重大政策措施", ["研究解决政务服务工作中的重大问题"]⟩
theorem rule_8965c6c24b5d_2 (x : Record) :
    review check_8965c6c24b5d_2 x = .missing ↔ gap check_8965c6c24b5d_2 x :=
  missing_iff check_8965c6c24b5d_2 x
example : tests check_8965c6c24b5d_2 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa9fb883a70
原文节选
第二十条（节选）　市、区人民代表大会常务委员会应当采取执法检查、专题询问、组织代表视察等方式，督促同级人民政府落实政务服务工作要求。
并列两项任务
-/
def check_8965c6c24b5d_20 : Rule := ⟨"市、区人民代表大会常务委员会", "采取执法检查、专题询问、组织代表视察等方式", "督促同级人民政府落实政务服务工作要求", []⟩
theorem rule_8965c6c24b5d_20 (x : Record) :
    review check_8965c6c24b5d_20 x = .missing ↔ gap check_8965c6c24b5d_20 x :=
  missing_iff check_8965c6c24b5d_20 x
example : tests check_8965c6c24b5d_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第五条（节选）　市、区人民政府应当加强数字经济促进工作，建立领导统筹协调机制，建立数字经济专家咨询委员会，制定和实施促进数字经济发展的政策和工作措施，协调解决发展中的重大问题。
并列五项任务
-/
def check_7fd2a85a6232_5 : Rule := ⟨"市、区人民政府", "加强数字经济促进工作", "建立领导统筹协调机制", ["建立数字经济专家咨询委员会", "制定和实施促进数字经济发展的政策和工作措施", "协调解决发展中的重大问题"]⟩
theorem rule_7fd2a85a6232_5 (x : Record) :
    review check_7fd2a85a6232_5 x = .missing ↔ gap check_7fd2a85a6232_5 x :=
  missing_iff check_7fd2a85a6232_5 x
example : tests check_7fd2a85a6232_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第十三条（节选）　市、区人民政府及市场监管部门应当支持发展数字技术相关检验检测认证机构和标准试验验证平台，完善数字技术和设备的检测验证、标准制定、技术培训及咨询服务等功能。
并列两项任务
-/
def check_7fd2a85a6232_13 : Rule := ⟨"市、区人民政府及市场监管部门", "支持发展数字技术相关检验检测认证机构和标准试验验证平台", "完善数字技术和设备的检测验证、标准制定、技术培训及咨询服务等功能", []⟩
theorem rule_7fd2a85a6232_13 (x : Record) :
    review check_7fd2a85a6232_13 x = .missing ↔ gap check_7fd2a85a6232_13 x :=
  missing_iff check_7fd2a85a6232_13 x
example : tests check_7fd2a85a6232_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第十四条（节选）　市、区人民政府及科技、工业和信息化、发展改革等部门和产业园区管理机构应当统筹推动人工智能产业创新发展，推进人工智能在经济、社会和城市治理等领域的应用，构建数据、算法、算力协同发展的人工智能产业链。
并列三项任务
-/
def check_7fd2a85a6232_14 : Rule := ⟨"市、区人民政府及科技、工业和信息化、发展改革等部门和产业园区管理机构", "统筹推动人工智能产业创新发展", "推进人工智能在经济、社会和城市治理等领域的应用", ["构建数据、算法、算力协同发展的人工智能产业链"]⟩
theorem rule_7fd2a85a6232_14 (x : Record) :
    review check_7fd2a85a6232_14 x = .missing ↔ gap check_7fd2a85a6232_14 x :=
  missing_iff check_7fd2a85a6232_14 x
example : tests check_7fd2a85a6232_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第十五条（节选）　市、区人民政府及发展改革、工业和信息化、科技等部门和产业园区管理机构应当统筹推动半导体和集成电路产业创新发展，培育壮大芯片设计、制造、封测、装备、应用等产业链，推进新一代半导体及智能传感器等电子元器件产业发展，支持建设半导体和集成电路的优质项目和产业集聚区。
并列四项任务
-/
def check_7fd2a85a6232_15 : Rule := ⟨"市、区人民政府及发展改革、工业和信息化、科技等部门和产业园区管理机构", "统筹推动半导体和集成电路产业创新发展", "培育壮大芯片设计、制造、封测、装备、应用等产业链", ["推进新一代半导体及智能传感器等电子元器件产业发展", "支持建设半导体和集成电路的优质项目和产业集聚区"]⟩
theorem rule_7fd2a85a6232_15 (x : Record) :
    review check_7fd2a85a6232_15 x = .missing ↔ gap check_7fd2a85a6232_15 x :=
  missing_iff check_7fd2a85a6232_15 x
example : tests check_7fd2a85a6232_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第十六条（节选）　市、区人民政府及工业和信息化、科技等部门应当统筹推动智能装备与机器人产业创新发展，支持高端数控机床、增材制造装备、机器人、精密仪器、智能车载设备、可穿戴智能设备、智能医疗设备、金融电子设备、智能照明等产业发展，推动制造装备、生产线、车间、工厂等的智能化改造，培育壮大海洋工程、航空航天、智能无人飞行器、超级工厂系统等新型智能装备产业。
并列四项任务
-/
def check_7fd2a85a6232_16 : Rule := ⟨"市、区人民政府及工业和信息化、科技等部门", "统筹推动智能装备与机器人产业创新发展", "支持高端数控机床、增材制造装备、机器人、精密仪器、智能车载设备、可穿戴智能设备、智能医疗设备、金融电子设备、智能照明等产业发展", ["推动制造装备、生产线、车间、工厂等的智能化改造", "培育壮大海洋工程、航空航天、智能无人飞行器、超级工厂系统等新型智能装备产业"]⟩
theorem rule_7fd2a85a6232_16 (x : Record) :
    review check_7fd2a85a6232_16 x = .missing ↔ gap check_7fd2a85a6232_16 x :=
  missing_iff check_7fd2a85a6232_16 x
example : tests check_7fd2a85a6232_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第十七条（节选）　市、区人民政府及工业和信息化、科技等部门应当统筹推动超高清视频及新型显示产业创新发展，培育壮大前端采集、内容制作、编码解码、传输存储、终端呈现、行业应用全产业链，发挥国家新型显示技术创新中心作用，建设产业发展集聚区。
并列四项任务
-/
def check_7fd2a85a6232_17 : Rule := ⟨"市、区人民政府及工业和信息化、科技等部门", "统筹推动超高清视频及新型显示产业创新发展", "培育壮大前端采集、内容制作、编码解码、传输存储、终端呈现、行业应用全产业链", ["发挥国家新型显示技术创新中心作用", "建设产业发展集聚区"]⟩
theorem rule_7fd2a85a6232_17 (x : Record) :
    review check_7fd2a85a6232_17 x = .missing ↔ gap check_7fd2a85a6232_17 x :=
  missing_iff check_7fd2a85a6232_17 x
example : tests check_7fd2a85a6232_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第十八条（节选）　市、区人民政府及工业和信息化、科技等部门应当统筹推动软件与信息服务业创新发展，培育壮大基础软件、工业软件、新兴平台软件、行业应用软件、互联网服务、地理遥感信息及测绘地理信息服务、数据安全服务等产业链，推进软件与信息服务产品迭代和开源，支持建设高水平软件特色园区，构建自主创新的基础软硬件产业生态。
并列五项任务
-/
def check_7fd2a85a6232_18 : Rule := ⟨"市、区人民政府及工业和信息化、科技等部门", "统筹推动软件与信息服务业创新发展", "培育壮大基础软件、工业软件、新兴平台软件、行业应用软件、互联网服务、地理遥感信息及测绘地理信息服务、数据安全服务等产业链", ["推进软件与信息服务产品迭代和开源", "支持建设高水平软件特色园区", "构建自主创新的基础软硬件产业生态"]⟩
theorem rule_7fd2a85a6232_18 (x : Record) :
    review check_7fd2a85a6232_18 x = .missing ↔ gap check_7fd2a85a6232_18 x :=
  missing_iff check_7fd2a85a6232_18 x
example : tests check_7fd2a85a6232_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第十九条（节选）　市、区人民政府及工业和信息化等部门应当统筹推动新一代通信产业创新发展，加强通信芯片、基站、天线、终端、关键器件、制造工艺、关键材料等研发及产业化，支持企业拓展新一代通信技术在经济社会领域的创新应用，培育量子信息产业。
并列四项任务
-/
def check_7fd2a85a6232_19 : Rule := ⟨"市、区人民政府及工业和信息化等部门", "统筹推动新一代通信产业创新发展", "加强通信芯片、基站、天线、终端、关键器件、制造工艺、关键材料等研发及产业化", ["支持企业拓展新一代通信技术在经济社会领域的创新应用", "培育量子信息产业"]⟩
theorem rule_7fd2a85a6232_19 (x : Record) :
    review check_7fd2a85a6232_19 x = .missing ↔ gap check_7fd2a85a6232_19 x :=
  missing_iff check_7fd2a85a6232_19 x
example : tests check_7fd2a85a6232_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第二十三条（节选）　市、区人民政府及工业和信息化主管部门应当推动建设工业互联网基础设施，改造升级工业互联网内外网络，推进建设标识解析国家顶级节点（广州）和国家工业互联网大数据广东分中心；
并列三项任务
-/
def check_7fd2a85a6232_23 : Rule := ⟨"市、区人民政府及工业和信息化主管部门", "推动建设工业互联网基础设施", "改造升级工业互联网内外网络", ["推进建设标识解析国家顶级节点（广州）和国家工业互联网大数据广东分中心"]⟩
theorem rule_7fd2a85a6232_23 (x : Record) :
    review check_7fd2a85a6232_23 x = .missing ↔ gap check_7fd2a85a6232_23 x :=
  missing_iff check_7fd2a85a6232_23 x
example : tests check_7fd2a85a6232_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第二十四条（节选）　市、区人民政府及科技、工业和信息化等部门应当鼓励智能制造技术创新，支持设计仿真、离线编程、混合建模、智能感知、高性能控制、人机协作、精益管控等关键核心共性技术攻关，推进增材制造、超精密加工、绿色制造等先进工艺技术开发，加快制造载体、产业供应链、制造全过程等层级的系统集成技术突破，推动关键核心数字技术在设计、生产、物流、销售、管理、服务等制造全生命周期的应用。
并列五项任务
-/
def check_7fd2a85a6232_24 : Rule := ⟨"市、区人民政府及科技、工业和信息化等部门", "鼓励智能制造技术创新", "支持设计仿真、离线编程、混合建模、智能感知、高性能控制、人机协作、精益管控等关键核心共性技术攻关", ["推进增材制造、超精密加工、绿色制造等先进工艺技术开发", "加快制造载体、产业供应链、制造全过程等层级的系统集成技术突破", "推动关键核心数字技术在设计、生产、物流、销售、管理、服务等制造全生命周期的应用"]⟩
theorem rule_7fd2a85a6232_24 (x : Record) :
    review check_7fd2a85a6232_24 x = .missing ↔ gap check_7fd2a85a6232_24 x :=
  missing_iff check_7fd2a85a6232_24 x
example : tests check_7fd2a85a6232_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第二十五条（节选）　市、区人民政府及工业和信息化主管部门应当推动工业互联网普及应用，推进工业企业实施数字化、网络化、智能化、绿色化技术改造，支持工业设备和业务系统应用云计算和平台资源。
并列三项任务
-/
def check_7fd2a85a6232_25 : Rule := ⟨"市、区人民政府及工业和信息化主管部门", "推动工业互联网普及应用", "推进工业企业实施数字化、网络化、智能化、绿色化技术改造", ["支持工业设备和业务系统应用云计算和平台资源"]⟩
theorem rule_7fd2a85a6232_25 (x : Record) :
    review check_7fd2a85a6232_25 x = .missing ↔ gap check_7fd2a85a6232_25 x :=
  missing_iff check_7fd2a85a6232_25 x
example : tests check_7fd2a85a6232_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第二十八条（节选）　市、区人民政府及有关部门应当统筹推进智慧园区数字基础设施建设和数据共享，提升园区公共服务、产业集聚、人才服务、创新协同等智慧化服务水平；
并列两项任务
-/
def check_7fd2a85a6232_28 : Rule := ⟨"市、区人民政府及有关部门", "统筹推进智慧园区数字基础设施建设和数据共享", "提升园区公共服务、产业集聚、人才服务、创新协同等智慧化服务水平", []⟩
theorem rule_7fd2a85a6232_28 (x : Record) :
    review check_7fd2a85a6232_28 x = .missing ↔ gap check_7fd2a85a6232_28 x :=
  missing_iff check_7fd2a85a6232_28 x
example : tests check_7fd2a85a6232_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第二十九条（节选）　市、区人民政府及住房城乡建设、科技、工业和信息化、交通运输、水务、林业园林等部门应当鼓励数字建筑科技创新，支持建筑智能设备、建筑机器人、建筑物联网、集成建造平台等创新与应用，推动建筑部品部件工艺制造、新型传感感知、工程质量检测监测等核心技术的研发应用。
并列三项任务
-/
def check_7fd2a85a6232_29 : Rule := ⟨"市、区人民政府及住房城乡建设、科技、工业和信息化、交通运输、水务、林业园林等部门", "鼓励数字建筑科技创新", "支持建筑智能设备、建筑机器人、建筑物联网、集成建造平台等创新与应用", ["推动建筑部品部件工艺制造、新型传感感知、工程质量检测监测等核心技术的研发应用"]⟩
theorem rule_7fd2a85a6232_29 (x : Record) :
    review check_7fd2a85a6232_29 x = .missing ↔ gap check_7fd2a85a6232_29 x :=
  missing_iff check_7fd2a85a6232_29 x
example : tests check_7fd2a85a6232_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第三十条（节选）　住房城乡建设、工业和信息化、交通运输、水务、市场监管、林业园林等部门应当促进智能建造与建筑工业化协同发展，推进建筑信息模型等数字技术在建筑勘察、设计、施工、运维、管理等建筑全过程的集成应用；
并列两项任务
-/
def check_7fd2a85a6232_30 : Rule := ⟨"住房城乡建设、工业和信息化、交通运输、水务、市场监管、林业园林等部门", "促进智能建造与建筑工业化协同发展", "推进建筑信息模型等数字技术在建筑勘察、设计、施工、运维、管理等建筑全过程的集成应用", []⟩
theorem rule_7fd2a85a6232_30 (x : Record) :
    review check_7fd2a85a6232_30 x = .missing ↔ gap check_7fd2a85a6232_30 x :=
  missing_iff check_7fd2a85a6232_30 x
example : tests check_7fd2a85a6232_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第三十三条（节选）　住房城乡建设、规划和自然资源等部门应当推动实施建筑工程审批监管体系的数字化改造，建立基于建筑信息模型技术的报建审批、施工图设计审查、竣工验收备案、工程档案管理等工作机制。
并列两项任务
-/
def check_7fd2a85a6232_33 : Rule := ⟨"住房城乡建设、规划和自然资源等部门", "推动实施建筑工程审批监管体系的数字化改造", "建立基于建筑信息模型技术的报建审批、施工图设计审查、竣工验收备案、工程档案管理等工作机制", []⟩
theorem rule_7fd2a85a6232_33 (x : Record) :
    review check_7fd2a85a6232_33 x = .missing ↔ gap check_7fd2a85a6232_33 x :=
  missing_iff check_7fd2a85a6232_33 x
example : tests check_7fd2a85a6232_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第三十八条（节选）　市、区人民政府及地方金融监管部门应当推动金融业数字化转型升级，推进数字金融科技创新平台建设，建设金融科技产业聚集区；
并列三项任务
-/
def check_7fd2a85a6232_38 : Rule := ⟨"市、区人民政府及地方金融监管部门", "推动金融业数字化转型升级", "推进数字金融科技创新平台建设", ["建设金融科技产业聚集区"]⟩
theorem rule_7fd2a85a6232_38 (x : Record) :
    review check_7fd2a85a6232_38 x = .missing ↔ gap check_7fd2a85a6232_38 x :=
  missing_iff check_7fd2a85a6232_38 x
example : tests check_7fd2a85a6232_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第三十九条（节选）　市、区人民政府及发展改革、交通运输、商务、邮政管理、港务、空港委等单位应当促进城乡物流体系数字化改造，推进货物、车船、飞机、场站等物流要素数字化；
并列两项任务
-/
def check_7fd2a85a6232_39 : Rule := ⟨"市、区人民政府及发展改革、交通运输、商务、邮政管理、港务、空港委等单位", "促进城乡物流体系数字化改造", "推进货物、车船、飞机、场站等物流要素数字化", []⟩
theorem rule_7fd2a85a6232_39 (x : Record) :
    review check_7fd2a85a6232_39 x = .missing ↔ gap check_7fd2a85a6232_39 x :=
  missing_iff check_7fd2a85a6232_39 x
example : tests check_7fd2a85a6232_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第四十一条（节选）　市、区人民政府及卫生健康、医疗保障、市场监管等部门应当支持医疗卫生机构数字化改造，促进智慧医疗便民服务；
并列两项任务
-/
def check_7fd2a85a6232_41 : Rule := ⟨"市、区人民政府及卫生健康、医疗保障、市场监管等部门", "支持医疗卫生机构数字化改造", "促进智慧医疗便民服务", []⟩
theorem rule_7fd2a85a6232_41 (x : Record) :
    review check_7fd2a85a6232_41 x = .missing ↔ gap check_7fd2a85a6232_41 x :=
  missing_iff check_7fd2a85a6232_41 x
example : tests check_7fd2a85a6232_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第四十三条（节选）　交通运输、卫生健康、民政等部门应当强化应急突发事件响应状态下老年人、残疾人的信息服务保障，提供线上线下相结合的应急救援措施。
并列两项任务
-/
def check_7fd2a85a6232_43 : Rule := ⟨"交通运输、卫生健康、民政等部门", "强化应急突发事件响应状态下老年人、残疾人的信息服务保障", "提供线上线下相结合的应急救援措施", []⟩
theorem rule_7fd2a85a6232_43 (x : Record) :
    review check_7fd2a85a6232_43 x = .missing ↔ gap check_7fd2a85a6232_43 x :=
  missing_iff check_7fd2a85a6232_43 x
example : tests check_7fd2a85a6232_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第四十四条（节选）　商务、市场监管、工业和信息化等部门应当推进数字技术在餐饮业的创新应用，促进数字餐饮发展；
并列两项任务
-/
def check_7fd2a85a6232_44 : Rule := ⟨"商务、市场监管、工业和信息化等部门", "推进数字技术在餐饮业的创新应用", "促进数字餐饮发展", []⟩
theorem rule_7fd2a85a6232_44 (x : Record) :
    review check_7fd2a85a6232_44 x = .missing ↔ gap check_7fd2a85a6232_44 x :=
  missing_iff check_7fd2a85a6232_44 x
example : tests check_7fd2a85a6232_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第四十五条（节选）　市、区人民政府及有关部门应当支持法律服务、会计、审计、人力资源、咨询、评估、科技服务、检验检测认证等服务业数字化转型，鼓励专业服务业企业与数字技术创新平台、大数据中心等机构的对接，培育新型服务模式，推动专业服务业与智能制造、智能建造、数字农业等领域融合发展。
并列四项任务
-/
def check_7fd2a85a6232_45 : Rule := ⟨"市、区人民政府及有关部门", "支持法律服务、会计、审计、人力资源、咨询、评估、科技服务、检验检测认证等服务业数字化转型", "鼓励专业服务业企业与数字技术创新平台、大数据中心等机构的对接", ["培育新型服务模式", "推动专业服务业与智能制造、智能建造、数字农业等领域融合发展"]⟩
theorem rule_7fd2a85a6232_45 (x : Record) :
    review check_7fd2a85a6232_45 x = .missing ↔ gap check_7fd2a85a6232_45 x :=
  missing_iff check_7fd2a85a6232_45 x
example : tests check_7fd2a85a6232_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第四十六条（节选）　市、区人民政府及农业农村、科技等部门应当鼓励数字农业技术创新，支持农业信息智能分析决策、遥感监测、地理信息、农机自动化作业、农产品质量安全快速分析检测和冷链物流等技术攻关和成果转化；
并列两项任务
-/
def check_7fd2a85a6232_46 : Rule := ⟨"市、区人民政府及农业农村、科技等部门", "鼓励数字农业技术创新", "支持农业信息智能分析决策、遥感监测、地理信息、农机自动化作业、农产品质量安全快速分析检测和冷链物流等技术攻关和成果转化", []⟩
theorem rule_7fd2a85a6232_46 (x : Record) :
    review check_7fd2a85a6232_46 x = .missing ↔ gap check_7fd2a85a6232_46 x :=
  missing_iff check_7fd2a85a6232_46 x
example : tests check_7fd2a85a6232_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第四十九条（节选）　市、区人民政府及农业农村部门应当促进禽畜、水产等本地特色优势养殖业的数字化转型，加快育种管理、环境控制、精准投喂、疫病防控、远程诊断、废弃物处理、质量追溯等数字化技术和设备的研发应用，构建数字化养殖生产、销售、管理和服务系统。
并列三项任务
-/
def check_7fd2a85a6232_49 : Rule := ⟨"市、区人民政府及农业农村部门", "促进禽畜、水产等本地特色优势养殖业的数字化转型", "加快育种管理、环境控制、精准投喂、疫病防控、远程诊断、废弃物处理、质量追溯等数字化技术和设备的研发应用", ["构建数字化养殖生产、销售、管理和服务系统"]⟩
theorem rule_7fd2a85a6232_49 (x : Record) :
    review check_7fd2a85a6232_49 x = .missing ↔ gap check_7fd2a85a6232_49 x :=
  missing_iff check_7fd2a85a6232_49 x
example : tests check_7fd2a85a6232_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第五十条（节选）　农业农村、商务、市场监管等部门应当支持农产品加工与流通领域配套设施的数字化改造，推广农业物联网应用；
并列两项任务
-/
def check_7fd2a85a6232_50 : Rule := ⟨"农业农村、商务、市场监管等部门", "支持农产品加工与流通领域配套设施的数字化改造", "推广农业物联网应用", []⟩
theorem rule_7fd2a85a6232_50 (x : Record) :
    review check_7fd2a85a6232_50 x = .missing ↔ gap check_7fd2a85a6232_50 x :=
  missing_iff check_7fd2a85a6232_50 x
example : tests check_7fd2a85a6232_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第五十一条（节选）　市、区人民政府及农业农村等部门应当培育和促进数字农业企业及第三方服务商发展，探索数字农业技术集成应用和产业化模式，推广数字农业技术标准规范应用，推进现代农业产业园建设。
并列四项任务
-/
def check_7fd2a85a6232_51 : Rule := ⟨"市、区人民政府及农业农村等部门", "培育和促进数字农业企业及第三方服务商发展", "探索数字农业技术集成应用和产业化模式", ["推广数字农业技术标准规范应用", "推进现代农业产业园建设"]⟩
theorem rule_7fd2a85a6232_51 (x : Record) :
    review check_7fd2a85a6232_51 x = .missing ↔ gap check_7fd2a85a6232_51 x :=
  missing_iff check_7fd2a85a6232_51 x
example : tests check_7fd2a85a6232_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第五十四条（节选）　市、区人民政府及有关部门应当推进物联网体系建设，统筹规划和管理城市各类感知终端，推动基础设施、城市治理、交通物流、生产制造、营销服务、生活服务等领域建设应用智能感知系统，推动水、电、气、热等表具智能数字化改造，推动各类感知系统互联互通和数据共享。
并列五项任务
-/
def check_7fd2a85a6232_54 : Rule := ⟨"市、区人民政府及有关部门", "推进物联网体系建设", "统筹规划和管理城市各类感知终端", ["推动基础设施、城市治理、交通物流、生产制造、营销服务、生活服务等领域建设应用智能感知系统", "推动水、电、气、热等表具智能数字化改造", "推动各类感知系统互联互通和数据共享"]⟩
theorem rule_7fd2a85a6232_54 (x : Record) :
    review check_7fd2a85a6232_54 x = .missing ↔ gap check_7fd2a85a6232_54 x :=
  missing_iff check_7fd2a85a6232_54 x
example : tests check_7fd2a85a6232_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第五十五条（节选）　科技、工业和信息化、政务服务数据管理、发展改革等部门应当建立跨行业技术基础设施多规合一体制机制，统筹推进互联网、人工智能、大数据、云计算、物联网、区块链等新技术基础设施建设，支持建设底层技术平台等基础平台，建立通用技术能力支撑体系；
并列四项任务
-/
def check_7fd2a85a6232_55 : Rule := ⟨"科技、工业和信息化、政务服务数据管理、发展改革等部门", "建立跨行业技术基础设施多规合一体制机制", "统筹推进互联网、人工智能、大数据、云计算、物联网、区块链等新技术基础设施建设", ["支持建设底层技术平台等基础平台", "建立通用技术能力支撑体系"]⟩
theorem rule_7fd2a85a6232_55 (x : Record) :
    review check_7fd2a85a6232_55 x = .missing ↔ gap check_7fd2a85a6232_55 x :=
  missing_iff check_7fd2a85a6232_55 x
example : tests check_7fd2a85a6232_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第五十七条（节选）　市、区人民政府及交通运输、公安机关等部门应当统筹推进智能交通体系建设，促进智能交通基础设施与运输服务、能源及通信网络融合发展，构建交通信息基础设施和综合交通信息枢纽，推动城市道路交通体系的全要素数字化。
并列四项任务
-/
def check_7fd2a85a6232_57 : Rule := ⟨"市、区人民政府及交通运输、公安机关等部门", "统筹推进智能交通体系建设", "促进智能交通基础设施与运输服务、能源及通信网络融合发展", ["构建交通信息基础设施和综合交通信息枢纽", "推动城市道路交通体系的全要素数字化"]⟩
theorem rule_7fd2a85a6232_57 (x : Record) :
    review check_7fd2a85a6232_57 x = .missing ↔ gap check_7fd2a85a6232_57 x :=
  missing_iff check_7fd2a85a6232_57 x
example : tests check_7fd2a85a6232_57 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第六十一条（节选）　林业园林部门应当推动绿色基础设施的数字化改造，建设森林、绿地、湿地、绿道的数据采集、更新和共享体系，提升动态监测和管控能力；
并列三项任务
-/
def check_7fd2a85a6232_61 : Rule := ⟨"林业园林部门", "推动绿色基础设施的数字化改造", "建设森林、绿地、湿地、绿道的数据采集、更新和共享体系", ["提升动态监测和管控能力"]⟩
theorem rule_7fd2a85a6232_61 (x : Record) :
    review check_7fd2a85a6232_61 x = .missing ↔ gap check_7fd2a85a6232_61 x :=
  missing_iff check_7fd2a85a6232_61 x
example : tests check_7fd2a85a6232_61 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第六十二条（节选）　市、区人民政府及水务等部门应当推进智慧水务建设，完善水资源开发利用、城乡供水、节水等信息管理系统，加快供水设施数字化建设和改造；
并列三项任务
-/
def check_7fd2a85a6232_62 : Rule := ⟨"市、区人民政府及水务等部门", "推进智慧水务建设", "完善水资源开发利用、城乡供水、节水等信息管理系统", ["加快供水设施数字化建设和改造"]⟩
theorem rule_7fd2a85a6232_62 (x : Record) :
    review check_7fd2a85a6232_62 x = .missing ↔ gap check_7fd2a85a6232_62 x :=
  missing_iff check_7fd2a85a6232_62 x
example : tests check_7fd2a85a6232_62 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第六十三条（节选）　市、区人民政府及政务服务数据管理等部门应当加强对数据管理工作的整体规划和统筹协调，建立健全部门协同、市区联动、政企合作的数据治理体制机制，探索推行首席数据官等数据管理创新制度。
并列三项任务
-/
def check_7fd2a85a6232_63 : Rule := ⟨"市、区人民政府及政务服务数据管理等部门", "加强对数据管理工作的整体规划和统筹协调", "建立健全部门协同、市区联动、政企合作的数据治理体制机制", ["探索推行首席数据官等数据管理创新制度"]⟩
theorem rule_7fd2a85a6232_63 (x : Record) :
    review check_7fd2a85a6232_63 x = .missing ↔ gap check_7fd2a85a6232_63 x :=
  missing_iff check_7fd2a85a6232_63 x
example : tests check_7fd2a85a6232_63 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第六十六条（节选）　市人民政府及有关部门应当推进数据要素市场化配置改革，健全数据要素生产、流通、应用机制，构建数据要素资源流通运营服务体系；
并列三项任务
-/
def check_7fd2a85a6232_66 : Rule := ⟨"市人民政府及有关部门", "推进数据要素市场化配置改革", "健全数据要素生产、流通、应用机制", ["构建数据要素资源流通运营服务体系"]⟩
theorem rule_7fd2a85a6232_66 (x : Record) :
    review check_7fd2a85a6232_66 x = .missing ↔ gap check_7fd2a85a6232_66 x :=
  missing_iff check_7fd2a85a6232_66 x
example : tests check_7fd2a85a6232_66 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第六十九条（节选）　市政务服务数据管理部门应当统筹建设城市运行管理中枢，制定相关标准规范，完善数字基础设施、数据汇集、资源集成、应用场景等功能，推动城市运行数字体征系统建设。
并列四项任务
-/
def check_7fd2a85a6232_69 : Rule := ⟨"市政务服务数据管理部门", "统筹建设城市运行管理中枢", "制定相关标准规范", ["完善数字基础设施、数据汇集、资源集成、应用场景等功能", "推动城市运行数字体征系统建设"]⟩
theorem rule_7fd2a85a6232_69 (x : Record) :
    review check_7fd2a85a6232_69 x = .missing ↔ gap check_7fd2a85a6232_69 x :=
  missing_iff check_7fd2a85a6232_69 x
example : tests check_7fd2a85a6232_69 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第七十七条（节选）　市、区人民政府应当统筹推进智慧社区数字基础设施、系统平台和应用终端建设，推进政务、商务、服务、家务等社区功能数字化，加强社区网格化治理平台与智慧社区各系统的协同，鼓励居民、业委会、居委会以及服务提供商等多元主体参与智慧社区建设和管理。
并列四项任务
-/
def check_7fd2a85a6232_77 : Rule := ⟨"市、区人民政府", "统筹推进智慧社区数字基础设施、系统平台和应用终端建设", "推进政务、商务、服务、家务等社区功能数字化", ["加强社区网格化治理平台与智慧社区各系统的协同", "鼓励居民、业委会、居委会以及服务提供商等多元主体参与智慧社区建设和管理"]⟩
theorem rule_7fd2a85a6232_77 (x : Record) :
    review check_7fd2a85a6232_77 x = .missing ↔ gap check_7fd2a85a6232_77 x :=
  missing_iff check_7fd2a85a6232_77 x
example : tests check_7fd2a85a6232_77 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第七十八条（节选）　市、区人民政府应当推动数字经济产业用地市场化配置，健全先租后让、租让结合、弹性年期出让等用地市场供应体系；
并列两项任务
-/
def check_7fd2a85a6232_78 : Rule := ⟨"市、区人民政府", "推动数字经济产业用地市场化配置", "健全先租后让、租让结合、弹性年期出让等用地市场供应体系", []⟩
theorem rule_7fd2a85a6232_78 (x : Record) :
    review check_7fd2a85a6232_78 x = .missing ↔ gap check_7fd2a85a6232_78 x :=
  missing_iff check_7fd2a85a6232_78 x
example : tests check_7fd2a85a6232_78 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第七十九条（节选）　人力资源社会保障部门应当推进人才管理和人力资源服务业数字化转型，支持开展人才数据资源开发利用，探索人才资源规划、招聘引进、使用开发、培养考核等产业链数字化。
并列三项任务
-/
def check_7fd2a85a6232_79 : Rule := ⟨"人力资源社会保障部门", "推进人才管理和人力资源服务业数字化转型", "支持开展人才数据资源开发利用", ["探索人才资源规划、招聘引进、使用开发、培养考核等产业链数字化"]⟩
theorem rule_7fd2a85a6232_79 (x : Record) :
    review check_7fd2a85a6232_79 x = .missing ↔ gap check_7fd2a85a6232_79 x :=
  missing_iff check_7fd2a85a6232_79 x
example : tests check_7fd2a85a6232_79 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第八十条（节选）　市、区人民政府及人力资源社会保障部门应当推动构建适应新业态新模式特点的从业人员权益保护机制，探索建立适应跨平台、多雇主间灵活就业的社会保障制度。
并列两项任务
-/
def check_7fd2a85a6232_80 : Rule := ⟨"市、区人民政府及人力资源社会保障部门", "推动构建适应新业态新模式特点的从业人员权益保护机制", "探索建立适应跨平台、多雇主间灵活就业的社会保障制度", []⟩
theorem rule_7fd2a85a6232_80 (x : Record) :
    review check_7fd2a85a6232_80 x = .missing ↔ gap check_7fd2a85a6232_80 x :=
  missing_iff check_7fd2a85a6232_80 x
example : tests check_7fd2a85a6232_80 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第八十一条（节选）　知识产权管理、司法行政、人民法院等单位应当支持培育和发展数字经济相关知识产权交易市场，加强对技术专利、数字著作权、软件著作权、数字商标、商业秘密、算法及数字内容等的保护，建立完善数字知识产权保护规则、征信和快速维权及多元纠纷解决体系。
并列三项任务
-/
def check_7fd2a85a6232_81 : Rule := ⟨"知识产权管理、司法行政、人民法院等单位", "支持培育和发展数字经济相关知识产权交易市场", "加强对技术专利、数字著作权、软件著作权、数字商标、商业秘密、算法及数字内容等的保护", ["建立完善数字知识产权保护规则、征信和快速维权及多元纠纷解决体系"]⟩
theorem rule_7fd2a85a6232_81 (x : Record) :
    review check_7fd2a85a6232_81 x = .missing ↔ gap check_7fd2a85a6232_81 x :=
  missing_iff check_7fd2a85a6232_81 x
example : tests check_7fd2a85a6232_81 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第八十二条（节选）　市、区人民政府及有关部门应当鼓励学校、科研机构开展数字经济知识普及教育，支持社会团体、企事业单位加强员工数字经济知识和技能培训，提高全民数字素养。
并列三项任务
-/
def check_7fd2a85a6232_82 : Rule := ⟨"市、区人民政府及有关部门", "鼓励学校、科研机构开展数字经济知识普及教育", "支持社会团体、企事业单位加强员工数字经济知识和技能培训", ["提高全民数字素养"]⟩
theorem rule_7fd2a85a6232_82 (x : Record) :
    review check_7fd2a85a6232_82 x = .missing ↔ gap check_7fd2a85a6232_82 x :=
  missing_iff check_7fd2a85a6232_82 x
example : tests check_7fd2a85a6232_82 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第八十四条（节选）　市、区人民政府及有关部门应当推动制定诉讼平台技术和数据安全标准，促进政府机构与司法机关数据互融互通，推动法院之间、法院与其他机构之间的资源共享、协同。
并列三项任务
-/
def check_7fd2a85a6232_84 : Rule := ⟨"市、区人民政府及有关部门", "推动制定诉讼平台技术和数据安全标准", "促进政府机构与司法机关数据互融互通", ["推动法院之间、法院与其他机构之间的资源共享、协同"]⟩
theorem rule_7fd2a85a6232_84 (x : Record) :
    review check_7fd2a85a6232_84 x = .missing ↔ gap check_7fd2a85a6232_84 x :=
  missing_iff check_7fd2a85a6232_84 x
example : tests check_7fd2a85a6232_84 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数据条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de326f21619f
原文节选
第二十六条（节选）　市、区人民政府及其有关部门应当培育和规范数据公证、数据集成、数据经纪、合规认证、安全审计、数据保险、数据托管、资产评估、争议解决、风险评估、人才培训等第三方专业服务机构，提升数据流通和交易全流程服务能力。
并列两项任务
-/
def check_97846c2bffa8_26 : Rule := ⟨"市、区人民政府及其有关部门", "培育和规范数据公证、数据集成、数据经纪、合规认证、安全审计、数据保险、数据托管、资产评估、争议解决、风险评估、人才培训等第三方专业服务机构", "提升数据流通和交易全流程服务能力", []⟩
theorem rule_97846c2bffa8_26 (x : Record) :
    review check_97846c2bffa8_26 x = .missing ↔ gap check_97846c2bffa8_26 x :=
  missing_iff check_97846c2bffa8_26 x
example : tests check_97846c2bffa8_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数据条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de326f21619f
原文节选
第二十八条（节选）　市、区人民政府及工业和信息化、科技、数据等部门应当推动数据处理、数据安全等领域的数据技术研究和创新，培育数据安全技术产品和服务。
并列两项任务
-/
def check_97846c2bffa8_28 : Rule := ⟨"市、区人民政府及工业和信息化、科技、数据等部门", "推动数据处理、数据安全等领域的数据技术研究和创新", "培育数据安全技术产品和服务", []⟩
theorem rule_97846c2bffa8_28 (x : Record) :
    review check_97846c2bffa8_28 x = .missing ↔ gap check_97846c2bffa8_28 x :=
  missing_iff check_97846c2bffa8_28 x
example : tests check_97846c2bffa8_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市数据条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de326f21619f
原文节选
第三十七条（节选）　网信、公安、数据等有关部门应当开展数据安全风险评估、报告、信息共享、监测预警、风险认定工作，加强对数据安全风险信息的获取、分析、研判、预警。
并列两项任务
-/
def check_97846c2bffa8_37 : Rule := ⟨"网信、公安、数据等有关部门", "开展数据安全风险评估、报告、信息共享、监测预警、风险认定工作", "加强对数据安全风险信息的获取、分析、研判、预警", []⟩
theorem rule_97846c2bffa8_37 (x : Record) :
    review check_97846c2bffa8_37 x = .missing ↔ gap check_97846c2bffa8_37 x :=
  missing_iff check_97846c2bffa8_37 x
example : tests check_97846c2bffa8_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第十二条（节选）　市文物行政主管部门应当制定文物保护的科学技术研究规划，采取有效措施，促进文物保护科学技术成果的推广和应用，提高文物保护的科学技术水平。
并列四项任务
-/
def check_e055e87aa3da_12 : Rule := ⟨"市文物行政主管部门", "制定文物保护的科学技术研究规划", "采取有效措施", ["促进文物保护科学技术成果的推广和应用", "提高文物保护的科学技术水平"]⟩
theorem rule_e055e87aa3da_12 (x : Record) :
    review check_e055e87aa3da_12 x = .missing ↔ gap check_e055e87aa3da_12 x :=
  missing_iff check_e055e87aa3da_12 x
example : tests check_e055e87aa3da_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第十八条（节选）　旅游行政主管部门和商务、文化等相关行政管理部门应当采取措施，促进具有本市地方特色的旅游纪念品（工艺品）、旅游用品、土特产品等旅游商品的研制、开发、生产、销售。
并列两项任务
-/
def check_f7b9a5611aae_18 : Rule := ⟨"旅游行政主管部门和商务、文化等相关行政管理部门", "采取措施", "促进具有本市地方特色的旅游纪念品（工艺品）、旅游用品、土特产品等旅游商品的研制、开发、生产、销售", []⟩
theorem rule_f7b9a5611aae_18 (x : Record) :
    review check_f7b9a5611aae_18 x = .missing ↔ gap check_f7b9a5611aae_18 x :=
  missing_iff check_f7b9a5611aae_18 x
example : tests check_f7b9a5611aae_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文节选
第九条（节选）　市、区人民政府应当加强智能网联汽车领域知识产权保护，支持企业开展品牌建设、知识产权快速维权等活动，建立健全企业出海知识产权侵权风险防范机制。
并列三项任务
-/
def check_892ede9c75cb_9 : Rule := ⟨"市、区人民政府", "加强智能网联汽车领域知识产权保护", "支持企业开展品牌建设、知识产权快速维权等活动", ["建立健全企业出海知识产权侵权风险防范机制"]⟩
theorem rule_892ede9c75cb_9 (x : Record) :
    review check_892ede9c75cb_9 x = .missing ↔ gap check_892ede9c75cb_9 x :=
  missing_iff check_892ede9c75cb_9 x
example : tests check_892ede9c75cb_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文节选
第十一条（节选）　市、区人民政府有关部门应当支持符合相关资质条件的智能网联汽车整车及零部件产品质量检验检测机构建设，完善智能网联汽车测试评价体系。
并列两项任务
-/
def check_892ede9c75cb_11 : Rule := ⟨"市、区人民政府有关部门", "支持符合相关资质条件的智能网联汽车整车及零部件产品质量检验检测机构建设", "完善智能网联汽车测试评价体系", []⟩
theorem rule_892ede9c75cb_11 (x : Record) :
    review check_892ede9c75cb_11 x = .missing ↔ gap check_892ede9c75cb_11 x :=
  missing_iff check_892ede9c75cb_11 x
example : tests check_892ede9c75cb_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文节选
第十七条（节选）　市、区人民政府应当推动通信运营企业优化升级通信网络，发展适应智能网联汽车需求的低时延、高可靠、大容量的通信网络。
并列两项任务
-/
def check_892ede9c75cb_17 : Rule := ⟨"市、区人民政府", "推动通信运营企业优化升级通信网络", "发展适应智能网联汽车需求的低时延、高可靠、大容量的通信网络", []⟩
theorem rule_892ede9c75cb_17 (x : Record) :
    review check_892ede9c75cb_17 x = .missing ↔ gap check_892ede9c75cb_17 x :=
  missing_iff check_892ede9c75cb_17 x
example : tests check_892ede9c75cb_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第二十条（节选）　救助保护机构应当加强同已返乡未成年人所在地的政府及相关部门的交流与合作，协助落实返乡未成年人的教育管理和后续安置。
并列两项任务
-/
def check_d166b0c88325_20 : Rule := ⟨"救助保护机构", "加强同已返乡未成年人所在地的政府及相关部门的交流与合作", "协助落实返乡未成年人的教育管理和后续安置", []⟩
theorem rule_d166b0c88325_20 (x : Record) :
    review check_d166b0c88325_20 x = .missing ↔ gap check_d166b0c88325_20 x :=
  missing_iff check_d166b0c88325_20 x
example : tests check_d166b0c88325_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第二十二条（节选）　市、区人民政府应当采取措施，鼓励和支持社会组织和个人开设非营利性未成年人活动场所。
并列两项任务
-/
def check_d166b0c88325_22 : Rule := ⟨"市、区人民政府", "采取措施", "鼓励和支持社会组织和个人开设非营利性未成年人活动场所", []⟩
theorem rule_d166b0c88325_22 (x : Record) :
    review check_d166b0c88325_22 x = .missing ↔ gap check_d166b0c88325_22 x :=
  missing_iff check_d166b0c88325_22 x
example : tests check_d166b0c88325_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第二十三条（节选）　市、区人民政府应当采取措施，鼓励、支持社会组织和社工群体为未成年人提供专业的社工服务、组织未成年人开展有益身心的文体活动和社会实践。
并列两项任务
-/
def check_d166b0c88325_23 : Rule := ⟨"市、区人民政府", "采取措施", "鼓励、支持社会组织和社工群体为未成年人提供专业的社工服务、组织未成年人开展有益身心的文体活动和社会实践", []⟩
theorem rule_d166b0c88325_23 (x : Record) :
    review check_d166b0c88325_23 x = .missing ↔ gap check_d166b0c88325_23 x :=
  missing_iff check_d166b0c88325_23 x
example : tests check_d166b0c88325_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第二十八条（节选）　教育行政管理部门应当制定学生健康档案管理规定，规范学生健康档案的建立、使用和管理。
并列两项任务
-/
def check_d166b0c88325_28 : Rule := ⟨"教育行政管理部门", "制定学生健康档案管理规定", "规范学生健康档案的建立、使用和管理", []⟩
theorem rule_d166b0c88325_28 (x : Record) :
    review check_d166b0c88325_28 x = .missing ↔ gap check_d166b0c88325_28 x :=
  missing_iff check_d166b0c88325_28 x
example : tests check_d166b0c88325_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第三十条（节选）　政府应当设立工疗机构，安排残疾人就业。
并列两项任务
-/
def check_44d37c6babfb_30 : Rule := ⟨"政府", "设立工疗机构", "安排残疾人就业", []⟩
theorem rule_44d37c6babfb_30 (x : Record) :
    review check_44d37c6babfb_30 x = .missing ↔ gap check_44d37c6babfb_30 x :=
  missing_iff check_44d37c6babfb_30 x
example : tests check_44d37c6babfb_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文节选
第十二条（节选）　责任人应当制定责任区保洁制度，落实水域市容环境卫生具体负责人并书面报送划定水域市容环境卫生责任区的行政主管部门。
并列两项任务
-/
def check_d3b001ac09d2_12 : Rule := ⟨"责任人", "制定责任区保洁制度", "落实水域市容环境卫生具体负责人并书面报送划定水域市容环境卫生责任区的行政主管部门", []⟩
theorem rule_d3b001ac09d2_12 (x : Record) :
    review check_d3b001ac09d2_12 x = .missing ↔ gap check_d3b001ac09d2_12 x :=
  missing_iff check_d3b001ac09d2_12 x
example : tests check_d3b001ac09d2_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第十八条（节选）　水务行政主管部门应当加强对河道岸线开发利用活动的指导和管理，保障防洪安全、供水安全和生态环境安全。
并列两项任务
-/
def check_d74ff28c1361_18 : Rule := ⟨"水务行政主管部门", "加强对河道岸线开发利用活动的指导和管理", "保障防洪安全、供水安全和生态环境安全", []⟩
theorem rule_d74ff28c1361_18 (x : Record) :
    review check_d74ff28c1361_18 x = .missing ↔ gap check_d74ff28c1361_18 x :=
  missing_iff check_d74ff28c1361_18 x
example : tests check_d74ff28c1361_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第四十八条（节选）　水务、农业农村、工业和信息化等行政管理部门应当推广节约用水新技术、新工艺，发展节水型工业、农业和服务业，提高用水效率。
并列三项任务
-/
def check_d74ff28c1361_48 : Rule := ⟨"水务、农业农村、工业和信息化等行政管理部门", "推广节约用水新技术、新工艺", "发展节水型工业、农业和服务业", ["提高用水效率"]⟩
theorem rule_d74ff28c1361_48 (x : Record) :
    review check_d74ff28c1361_48 x = .missing ↔ gap check_d74ff28c1361_48 x :=
  missing_iff check_d74ff28c1361_48 x
example : tests check_d74ff28c1361_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第十一条（节选）　市、区人民政府应当推广使用消防远程监控系统、智慧安全用电用气监测管理系统等技防、物防措施，推动智慧消防建设。
并列两项任务
-/
def check_6ed59a425910_11 : Rule := ⟨"市、区人民政府", "推广使用消防远程监控系统、智慧安全用电用气监测管理系统等技防、物防措施", "推动智慧消防建设", []⟩
theorem rule_6ed59a425910_11 (x : Record) :
    review check_6ed59a425910_11 x = .missing ↔ gap check_6ed59a425910_11 x :=
  missing_iff check_6ed59a425910_11 x
example : tests check_6ed59a425910_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第二十一条（节选）　市、区人民政府应当建立适用于既有建筑改造利用的规划、建设和消防审批管理机制，推动规划和自然资源、住房城乡建设、消防救援等部门和机构实现相关审批受理要件、办理流程、适用标准的衔接和统一。
并列两项任务
-/
def check_6ed59a425910_21 : Rule := ⟨"市、区人民政府", "建立适用于既有建筑改造利用的规划、建设和消防审批管理机制", "推动规划和自然资源、住房城乡建设、消防救援等部门和机构实现相关审批受理要件、办理流程、适用标准的衔接和统一", []⟩
theorem rule_6ed59a425910_21 (x : Record) :
    review check_6ed59a425910_21 x = .missing ↔ gap check_6ed59a425910_21 x :=
  missing_iff check_6ed59a425910_21 x
example : tests check_6ed59a425910_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第二十五条（节选）　供电企业应当建立完善灭火救援现场室内外快速断电保障机制，协助消防救援机构做好灾害事故处置工作。
并列两项任务
-/
def check_6ed59a425910_25 : Rule := ⟨"供电企业", "建立完善灭火救援现场室内外快速断电保障机制", "协助消防救援机构做好灾害事故处置工作", []⟩
theorem rule_6ed59a425910_25 (x : Record) :
    review check_6ed59a425910_25 x = .missing ↔ gap check_6ed59a425910_25 x :=
  missing_iff check_6ed59a425910_25 x
example : tests check_6ed59a425910_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第二十六条（节选）　市、区人民政府应当建立健全国家综合性消防救援队伍与其他多种形式应急救援队伍共训共练、救援合作等机制，构建多元化应急救援力量体系。
并列两项任务
-/
def check_6ed59a425910_26 : Rule := ⟨"市、区人民政府", "建立健全国家综合性消防救援队伍与其他多种形式应急救援队伍共训共练、救援合作等机制", "构建多元化应急救援力量体系", []⟩
theorem rule_6ed59a425910_26 (x : Record) :
    review check_6ed59a425910_26 x = .missing ↔ gap check_6ed59a425910_26 x :=
  missing_iff check_6ed59a425910_26 x
example : tests check_6ed59a425910_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第二十七条（节选）　林业、水务、海洋、农业、文化等部门应当采取措施，保护湿地内的基堑、基塘农业耕作文化遗产等基塘农业文化资源，保护和传承龙船文化、蚝壳屋等湿地文化遗产。
并列三项任务
-/
def check_67d15eb20b3b_27 : Rule := ⟨"林业、水务、海洋、农业、文化等部门", "采取措施", "保护湿地内的基堑、基塘农业耕作文化遗产等基塘农业文化资源", ["保护和传承龙船文化、蚝壳屋等湿地文化遗产"]⟩
theorem rule_67d15eb20b3b_27 (x : Record) :
    review check_67d15eb20b3b_27 x = .missing ↔ gap check_67d15eb20b3b_27 x :=
  missing_iff check_67d15eb20b3b_27 x
example : tests check_67d15eb20b3b_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474
原文节选
第十五条（节选）　燃气管理部门应当督促管道燃气经营者落实年度计划，指导管道燃气经营者公示瓶装燃气改用管道燃气的流程指引、收费标准等信息。
并列两项任务
-/
def check_bec106dd19b2_15 : Rule := ⟨"燃气管理部门", "督促管道燃气经营者落实年度计划", "指导管道燃气经营者公示瓶装燃气改用管道燃气的流程指引、收费标准等信息", []⟩
theorem rule_bec106dd19b2_15 (x : Record) :
    review check_bec106dd19b2_15 x = .missing ↔ gap check_bec106dd19b2_15 x :=
  missing_iff check_bec106dd19b2_15 x
example : tests check_bec106dd19b2_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市物业小区电动汽车充电设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d0971010781
原文节选
第三条（节选）　市、区人民政府应当加强对本行政区域内物业小区充电设施建设和管理工作的领导，研究制定促进政策，协调解决充电设施建设和管理工作中的重大问题。
并列三项任务
-/
def check_1fe36ad3fe2d_3 : Rule := ⟨"市、区人民政府", "加强对本行政区域内物业小区充电设施建设和管理工作的领导", "研究制定促进政策", ["协调解决充电设施建设和管理工作中的重大问题"]⟩
theorem rule_1fe36ad3fe2d_3 (x : Record) :
    review check_1fe36ad3fe2d_3 x = .missing ↔ gap check_1fe36ad3fe2d_3 x :=
  missing_iff check_1fe36ad3fe2d_3 x
example : tests check_1fe36ad3fe2d_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第七条（节选）　居民委员会应当建立业主、业主委员会和物业服务人协调机制，协助镇人民政府、街道办事处指导和监督社区内物业管理活动。
并列两项任务
-/
def check_0297df22a88d_7 : Rule := ⟨"居民委员会", "建立业主、业主委员会和物业服务人协调机制", "协助镇人民政府、街道办事处指导和监督社区内物业管理活动", []⟩
theorem rule_0297df22a88d_7 (x : Record) :
    review check_0297df22a88d_7 x = .missing ↔ gap check_0297df22a88d_7 x :=
  missing_iff check_0297df22a88d_7 x
example : tests check_0297df22a88d_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第九条（节选）　房屋行政主管部门、镇人民政府、街道办事处、居民委员会、行业协会等有关单位应当完善物业管理纠纷处理机制，鼓励通过和解、调解、仲裁、诉讼等途径解决物业管理纠纷，促进和谐社区建设。
并列三项任务
-/
def check_0297df22a88d_9 : Rule := ⟨"房屋行政主管部门、镇人民政府、街道办事处、居民委员会、行业协会等有关单位", "完善物业管理纠纷处理机制", "鼓励通过和解、调解、仲裁、诉讼等途径解决物业管理纠纷", ["促进和谐社区建设"]⟩
theorem rule_0297df22a88d_9 (x : Record) :
    review check_0297df22a88d_9 x = .missing ↔ gap check_0297df22a88d_9 x :=
  missing_iff check_0297df22a88d_9 x
example : tests check_0297df22a88d_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第十六条（节选）　市、区人民政府及其相关部门应当指导本行政区域内企业事业单位和其他生产经营者加强碳排放控制和管理，推动建设碳普惠体系，建立商业激励、政策鼓励及市场交易相结合的低碳行为引导机制，鼓励单位和个人践行绿色低碳生产生活和消费方式。
并列四项任务
-/
def check_369481497de3_16 : Rule := ⟨"市、区人民政府及其相关部门", "指导本行政区域内企业事业单位和其他生产经营者加强碳排放控制和管理", "推动建设碳普惠体系", ["建立商业激励、政策鼓励及市场交易相结合的低碳行为引导机制", "鼓励单位和个人践行绿色低碳生产生活和消费方式"]⟩
theorem rule_369481497de3_16 (x : Record) :
    review check_369481497de3_16 x = .missing ↔ gap check_369481497de3_16 x :=
  missing_iff check_369481497de3_16 x
example : tests check_369481497de3_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第十七条（节选）　市、区人民政府应当采取措施，加强对具有重要生态服务功能和生态价值的生态系统的保护。
并列两项任务
-/
def check_369481497de3_17 : Rule := ⟨"市、区人民政府", "采取措施", "加强对具有重要生态服务功能和生态价值的生态系统的保护", []⟩
theorem rule_369481497de3_17 (x : Record) :
    review check_369481497de3_17 x = .missing ↔ gap check_369481497de3_17 x :=
  missing_iff check_369481497de3_17 x
example : tests check_369481497de3_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第二十二条（节选）　市、区人民政府应当建立多元化的生态环境保护投融资机制，建立市场化运营的生态环境保护相关基金，支持、鼓励和引导社会资金参与生态环境保护和相关产业。
并列三项任务
-/
def check_369481497de3_22 : Rule := ⟨"市、区人民政府", "建立多元化的生态环境保护投融资机制", "建立市场化运营的生态环境保护相关基金", ["支持、鼓励和引导社会资金参与生态环境保护和相关产业"]⟩
theorem rule_369481497de3_22 (x : Record) :
    review check_369481497de3_22 x = .missing ↔ gap check_369481497de3_22 x :=
  missing_iff check_369481497de3_22 x
example : tests check_369481497de3_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第二十七条（节选）　市、区人民政府应当采取措施，推广使用无磷洗涤用品。
并列两项任务
-/
def check_369481497de3_27 : Rule := ⟨"市、区人民政府", "采取措施", "推广使用无磷洗涤用品", []⟩
theorem rule_369481497de3_27 (x : Record) :
    review check_369481497de3_27 x = .missing ↔ gap check_369481497de3_27 x :=
  missing_iff check_369481497de3_27 x
example : tests check_369481497de3_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第四十条（节选）　生态环境、水务、工业和信息化等有关部门应当加强工业园区污染物排放监管，检查园区生态环境保护措施落实情况。
并列两项任务
-/
def check_369481497de3_40 : Rule := ⟨"生态环境、水务、工业和信息化等有关部门", "加强工业园区污染物排放监管", "检查园区生态环境保护措施落实情况", []⟩
theorem rule_369481497de3_40 (x : Record) :
    review check_369481497de3_40 x = .missing ↔ gap check_369481497de3_40 x :=
  missing_iff check_369481497de3_40 x
example : tests check_369481497de3_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第四十二条（节选）　市人民政府应当采取措施，鼓励和支持本市珠江河段的旅游观光、交通运输船舶在非营运时间使用岸电。
并列两项任务
-/
def check_369481497de3_42 : Rule := ⟨"市人民政府", "采取措施", "鼓励和支持本市珠江河段的旅游观光、交通运输船舶在非营运时间使用岸电", []⟩
theorem rule_369481497de3_42 (x : Record) :
    review check_369481497de3_42 x = .missing ↔ gap check_369481497de3_42 x :=
  missing_iff check_369481497de3_42 x
example : tests check_369481497de3_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第五条（节选）　市、区人民政府应当加强生活垃圾源头减量和分类工作，建立生活垃圾分类管理联席会议制度，协调解决生活垃圾分类管理工作中的重大事项。
并列三项任务
-/
def check_b0306e9adc9d_5 : Rule := ⟨"市、区人民政府", "加强生活垃圾源头减量和分类工作", "建立生活垃圾分类管理联席会议制度", ["协调解决生活垃圾分类管理工作中的重大事项"]⟩
theorem rule_b0306e9adc9d_5 (x : Record) :
    review check_b0306e9adc9d_5 x = .missing ↔ gap check_b0306e9adc9d_5 x :=
  missing_iff check_b0306e9adc9d_5 x
example : tests check_b0306e9adc9d_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第八条（节选）　工会、共产主义青年团、妇女联合会、科学技术协会等组织应当发挥各自优势，组织开展生活垃圾源头减量和分类的宣传动员，推动全社会共同参与生活垃圾源头减量和分类活动。
并列三项任务
-/
def check_b0306e9adc9d_8 : Rule := ⟨"工会、共产主义青年团、妇女联合会、科学技术协会等组织", "发挥各自优势", "组织开展生活垃圾源头减量和分类的宣传动员", ["推动全社会共同参与生活垃圾源头减量和分类活动"]⟩
theorem rule_b0306e9adc9d_8 (x : Record) :
    review check_b0306e9adc9d_8 x = .missing ↔ gap check_b0306e9adc9d_8 x :=
  missing_iff check_b0306e9adc9d_8 x
example : tests check_b0306e9adc9d_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第四十六条（节选）　区城市管理行政主管部门应当建立居民生活垃圾分类投放示范点，引导和督促居民开展生活垃圾分类投放。
并列两项任务
-/
def check_b0306e9adc9d_46 : Rule := ⟨"区城市管理行政主管部门", "建立居民生活垃圾分类投放示范点", "引导和督促居民开展生活垃圾分类投放", []⟩
theorem rule_b0306e9adc9d_46 (x : Record) :
    review check_b0306e9adc9d_46 x = .missing ↔ gap check_b0306e9adc9d_46 x :=
  missing_iff check_b0306e9adc9d_46 x
example : tests check_b0306e9adc9d_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第五十一条（节选）　市、区城市管理行政主管部门应当制定本行政区域生活垃圾收集、运输、处置应急预案，建立应急机制。
并列两项任务
-/
def check_b0306e9adc9d_51 : Rule := ⟨"市、区城市管理行政主管部门", "制定本行政区域生活垃圾收集、运输、处置应急预案", "建立应急机制", []⟩
theorem rule_b0306e9adc9d_51 (x : Record) :
    review check_b0306e9adc9d_51 x = .missing ↔ gap check_b0306e9adc9d_51 x :=
  missing_iff check_b0306e9adc9d_51 x
example : tests check_b0306e9adc9d_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第二条（节选）　市、区人民政府应当建立健全电动自行车管理协同共治机制，督促有关部门依法履行监管职责，保障经费投入。
并列三项任务
-/
def check_4d4de3aad202_2 : Rule := ⟨"市、区人民政府", "建立健全电动自行车管理协同共治机制", "督促有关部门依法履行监管职责", ["保障经费投入"]⟩
theorem rule_4d4de3aad202_2 (x : Record) :
    review check_4d4de3aad202_2 x = .missing ↔ gap check_4d4de3aad202_2 x :=
  missing_iff check_4d4de3aad202_2 x
example : tests check_4d4de3aad202_2 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第四条（节选）　单位应当建立健全电动自行车内部管理制度，做好规范停放、安全充电等管理工作。
并列两项任务
-/
def check_4d4de3aad202_4 : Rule := ⟨"单位", "建立健全电动自行车内部管理制度", "做好规范停放、安全充电等管理工作", []⟩
theorem rule_4d4de3aad202_4 (x : Record) :
    review check_4d4de3aad202_4 x = .missing ↔ gap check_4d4de3aad202_4 x :=
  missing_iff check_4d4de3aad202_4 x
example : tests check_4d4de3aad202_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第六条（节选）　人民法院应当依法履行审判职责，健全诉讼与非诉讼相衔接的矛盾纠纷解决机制，加强与行政机关、仲裁机构、公证机构和调解组织的协调配合，推动在程序安排、效力确认、生效法律文书执行等方面的衔接。
并列四项任务
-/
def check_ebb6bed89426_6 : Rule := ⟨"人民法院", "依法履行审判职责", "健全诉讼与非诉讼相衔接的矛盾纠纷解决机制", ["加强与行政机关、仲裁机构、公证机构和调解组织的协调配合", "推动在程序安排、效力确认、生效法律文书执行等方面的衔接"]⟩
theorem rule_ebb6bed89426_6 (x : Record) :
    review check_ebb6bed89426_6 x = .missing ↔ gap check_ebb6bed89426_6 x :=
  missing_iff check_ebb6bed89426_6 x
example : tests check_ebb6bed89426_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第五条（节选）　市、区人民政府应当扩大社会保险经办机构服务网点的覆盖面，建立功能完善、运行高效、安全可靠的社会医疗保险信息系统。
并列两项任务
-/
def check_c44b958f285e_5 : Rule := ⟨"市、区人民政府", "扩大社会保险经办机构服务网点的覆盖面", "建立功能完善、运行高效、安全可靠的社会医疗保险信息系统", []⟩
theorem rule_c44b958f285e_5 (x : Record) :
    review check_c44b958f285e_5 x = .missing ↔ gap check_c44b958f285e_5 x :=
  missing_iff check_c44b958f285e_5 x
example : tests check_c44b958f285e_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第四条（节选）　市、区人民政府应当建立科普工作协调制度，统筹解决科普工作中的有关问题。
并列两项任务
-/
def check_4b067e99f7ea_4 : Rule := ⟨"市、区人民政府", "建立科普工作协调制度", "统筹解决科普工作中的有关问题", []⟩
theorem rule_4b067e99f7ea_4 (x : Record) :
    review check_4b067e99f7ea_4 x = .missing ↔ gap check_4b067e99f7ea_4 x :=
  missing_iff check_4b067e99f7ea_4 x
example : tests check_4b067e99f7ea_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第十二条（节选）　村民委员会应当配合有关行政管理部门开展科普工作，发挥农村专业技术协会的作用，引导村民学习和掌握科学生产、文明生活等科学知识和技能。
并列三项任务
-/
def check_4b067e99f7ea_12 : Rule := ⟨"村民委员会", "配合有关行政管理部门开展科普工作", "发挥农村专业技术协会的作用", ["引导村民学习和掌握科学生产、文明生活等科学知识和技能"]⟩
theorem rule_4b067e99f7ea_12 (x : Record) :
    review check_4b067e99f7ea_12 x = .missing ↔ gap check_4b067e99f7ea_12 x :=
  missing_iff check_4b067e99f7ea_12 x
example : tests check_4b067e99f7ea_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第十五条（节选）　市、区人民政府应当建立健全重大突发公共事件应急科普工作机制和应急科普服务支撑体系，组织开展经常性应急科普活动，普及应急科学知识，提高公众对重大突发公共事件的应急处理能力。
并列四项任务
-/
def check_4b067e99f7ea_15 : Rule := ⟨"市、区人民政府", "建立健全重大突发公共事件应急科普工作机制和应急科普服务支撑体系", "组织开展经常性应急科普活动", ["普及应急科学知识", "提高公众对重大突发公共事件的应急处理能力"]⟩
theorem rule_4b067e99f7ea_15 (x : Record) :
    review check_4b067e99f7ea_15 x = .missing ↔ gap check_4b067e99f7ea_15 x :=
  missing_iff check_4b067e99f7ea_15 x
example : tests check_4b067e99f7ea_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第六条（节选）　市、区人民政府和相关单位应当加强与中央单位科技资源对接，建立健全沟通协调机制，支持中央单位科技成果在本市落地转化和产业化。
并列三项任务
-/
def check_ff3556877d73_6 : Rule := ⟨"市、区人民政府和相关单位", "加强与中央单位科技资源对接", "建立健全沟通协调机制", ["支持中央单位科技成果在本市落地转化和产业化"]⟩
theorem rule_ff3556877d73_6 (x : Record) :
    review check_ff3556877d73_6 x = .missing ↔ gap check_ff3556877d73_6 x :=
  missing_iff check_ff3556877d73_6 x
example : tests check_ff3556877d73_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
