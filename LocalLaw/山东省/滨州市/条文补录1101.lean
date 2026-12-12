import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强本行政区域内优化营商环境工作的组织领导，制定和完善优化营商环境工作目标和政策措施。
并列两项任务
-/
def check_fa8180bf238a_4 : Rule := ⟨"市、县（市、区）人民政府", "加强本行政区域内优化营商环境工作的组织领导", "制定和完善优化营商环境工作目标和政策措施", []⟩
theorem rule_fa8180bf238a_4 (x : Record) :
    review check_fa8180bf238a_4 x = .missing ↔ gap check_fa8180bf238a_4 x :=
  missing_iff check_fa8180bf238a_4 x
example : tests check_fa8180bf238a_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第九条（节选）　人力资源社会保障部门应当建立市场主体灵活用工机制，引导有需求的企业开展共享用工合作。
并列两项任务
-/
def check_fa8180bf238a_9 : Rule := ⟨"人力资源社会保障部门", "建立市场主体灵活用工机制", "引导有需求的企业开展共享用工合作", []⟩
theorem rule_fa8180bf238a_9 (x : Record) :
    review check_fa8180bf238a_9 x = .missing ↔ gap check_fa8180bf238a_9 x :=
  missing_iff check_fa8180bf238a_9 x
example : tests check_fa8180bf238a_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第十条（节选）　市、县（市、区）人民政府应当健全完善政府性融资担保体系、普惠型贷款风险补偿机制和应急转贷机制，支持符合产业政策的中小微企业和科技创新型企业发展。
并列两项任务
-/
def check_fa8180bf238a_10 : Rule := ⟨"市、县（市、区）人民政府", "健全完善政府性融资担保体系、普惠型贷款风险补偿机制和应急转贷机制", "支持符合产业政策的中小微企业和科技创新型企业发展", []⟩
theorem rule_fa8180bf238a_10 (x : Record) :
    review check_fa8180bf238a_10 x = .missing ↔ gap check_fa8180bf238a_10 x :=
  missing_iff check_fa8180bf238a_10 x
example : tests check_fa8180bf238a_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当培育数字经济新产业、新业态和新模式，支持构建工业、交通、城市管理等领域规范化数据开发利用场景，引导数字经济和实体经济深度融合，构建数字经济的生态系统。
并列四项任务
-/
def check_fa8180bf238a_28 : Rule := ⟨"市、县（市、区）人民政府", "培育数字经济新产业、新业态和新模式", "支持构建工业、交通、城市管理等领域规范化数据开发利用场景", ["引导数字经济和实体经济深度融合", "构建数字经济的生态系统"]⟩
theorem rule_fa8180bf238a_28 (x : Record) :
    review check_fa8180bf238a_28 x = .missing ↔ gap check_fa8180bf238a_28 x :=
  missing_iff check_fa8180bf238a_28 x
example : tests check_fa8180bf238a_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当发布产业招商目录，建设重点项目信息库和载体资源库，推进投资招商管理服务智能化、规范化和精准化。
并列三项任务
-/
def check_fa8180bf238a_29 : Rule := ⟨"市、县（市、区）人民政府", "发布产业招商目录", "建设重点项目信息库和载体资源库", ["推进投资招商管理服务智能化、规范化和精准化"]⟩
theorem rule_fa8180bf238a_29 (x : Record) :
    review check_fa8180bf238a_29 x = .missing ↔ gap check_fa8180bf238a_29 x :=
  missing_iff check_fa8180bf238a_29 x
example : tests check_fa8180bf238a_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当建立完善对市场主体创新创业的扶持政策和激励措施，统筹安排各类专项资金，提供创新创业孵化服务。
并列三项任务
-/
def check_fa8180bf238a_34 : Rule := ⟨"市、县（市、区）人民政府", "建立完善对市场主体创新创业的扶持政策和激励措施", "统筹安排各类专项资金", ["提供创新创业孵化服务"]⟩
theorem rule_fa8180bf238a_34 (x : Record) :
    review check_fa8180bf238a_34 x = .missing ↔ gap check_fa8180bf238a_34 x :=
  missing_iff check_fa8180bf238a_34 x
example : tests check_fa8180bf238a_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市保护传承吕剧文化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e
原文节选
第五条（节选）　市人民政府应当编制吕剧文化保护传承规划，支持有关县（市、区）人民政府建设以吕剧为核心的文化生态保护区，提升保护传承水平。
并列三项任务
-/
def check_a942eebba908_5 : Rule := ⟨"市人民政府", "编制吕剧文化保护传承规划", "支持有关县（市、区）人民政府建设以吕剧为核心的文化生态保护区", ["提升保护传承水平"]⟩
theorem rule_a942eebba908_5 (x : Record) :
    review check_a942eebba908_5 x = .missing ↔ gap check_a942eebba908_5 x :=
  missing_iff check_a942eebba908_5 x
example : tests check_a942eebba908_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市保护传承吕剧文化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e
原文节选
第十条（节选）　市、有关县（市、区）人民政府应当建立吕剧文化资源名录，实行分级分类管理。
并列两项任务
-/
def check_a942eebba908_10 : Rule := ⟨"市、有关县（市、区）人民政府", "建立吕剧文化资源名录", "实行分级分类管理", []⟩
theorem rule_a942eebba908_10 (x : Record) :
    review check_a942eebba908_10 x = .missing ↔ gap check_a942eebba908_10 x :=
  missing_iff check_a942eebba908_10 x
example : tests check_a942eebba908_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市保护传承吕剧文化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e
原文节选
第十五条（节选）　市、有关县（市、区）人民政府应当建立健全吕剧人才培养机制，加强吕剧编剧、导演、舞美、音乐、表演、经营管理等人才培育。
并列两项任务
-/
def check_a942eebba908_15 : Rule := ⟨"市、有关县（市、区）人民政府", "建立健全吕剧人才培养机制", "加强吕剧编剧、导演、舞美、音乐、表演、经营管理等人才培育", []⟩
theorem rule_a942eebba908_15 (x : Record) :
    review check_a942eebba908_15 x = .missing ↔ gap check_a942eebba908_15 x :=
  missing_iff check_a942eebba908_15 x
example : tests check_a942eebba908_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市保护传承吕剧文化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e
原文节选
第十六条（节选）　市、有关县（市、区）人民政府应当制定吕剧人才引进政策，完善吕剧人才引进、管理、使用制度。
并列两项任务
-/
def check_a942eebba908_16 : Rule := ⟨"市、有关县（市、区）人民政府", "制定吕剧人才引进政策", "完善吕剧人才引进、管理、使用制度", []⟩
theorem rule_a942eebba908_16 (x : Record) :
    review check_a942eebba908_16 x = .missing ↔ gap check_a942eebba908_16 x :=
  missing_iff check_a942eebba908_16 x
example : tests check_a942eebba908_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市保护传承吕剧文化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e
原文节选
第十七条（节选）　负有知识产权保护职责的部门应当依法保护吕剧院团和代表性传承人的著作权、专利权等知识产权，加强知识产权保护宣传，引导创作人以版权登记等形式及时进行知识产权保护。
并列三项任务
-/
def check_a942eebba908_17 : Rule := ⟨"负有知识产权保护职责的部门", "依法保护吕剧院团和代表性传承人的著作权、专利权等知识产权", "加强知识产权保护宣传", ["引导创作人以版权登记等形式及时进行知识产权保护"]⟩
theorem rule_a942eebba908_17 (x : Record) :
    review check_a942eebba908_17 x = .missing ↔ gap check_a942eebba908_17 x :=
  missing_iff check_a942eebba908_17 x
example : tests check_a942eebba908_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市保护传承吕剧文化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e
原文节选
第十九条（节选）　市、县（市、区）人民政府及其教育主管部门应当支持学校将吕剧普及教育内容纳入校本课程，加强吕剧教育教学。
并列两项任务
-/
def check_a942eebba908_19 : Rule := ⟨"市、县（市、区）人民政府及其教育主管部门", "支持学校将吕剧普及教育内容纳入校本课程", "加强吕剧教育教学", []⟩
theorem rule_a942eebba908_19 (x : Record) :
    review check_a942eebba908_19 x = .missing ↔ gap check_a942eebba908_19 x :=
  missing_iff check_a942eebba908_19 x
example : tests check_a942eebba908_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市保护传承吕剧文化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e
原文节选
第二十五条（节选）　市、有关县（市、区）人民政府文化和旅游主管部门应当加强对吕剧演出市场的监管，查处各类违法违规演出活动，培育健康良好的吕剧演出市场环境。
并列三项任务
-/
def check_a942eebba908_25 : Rule := ⟨"市、有关县（市、区）人民政府文化和旅游主管部门", "加强对吕剧演出市场的监管", "查处各类违法违规演出活动", ["培育健康良好的吕剧演出市场环境"]⟩
theorem rule_a942eebba908_25 (x : Record) :
    review check_a942eebba908_25 x = .missing ↔ gap check_a942eebba908_25 x :=
  missing_iff check_a942eebba908_25 x
example : tests check_a942eebba908_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第十一条（节选）　市、有关县（市、区）人民政府应当支持发展冬枣设施栽培，加强冬枣设施栽培科技创新，建设集约高效、绿色低碳的冬枣设施栽培产业体系。
并列三项任务
-/
def check_e613b7ffa3e3_11 : Rule := ⟨"市、有关县（市、区）人民政府", "支持发展冬枣设施栽培", "加强冬枣设施栽培科技创新", ["建设集约高效、绿色低碳的冬枣设施栽培产业体系"]⟩
theorem rule_e613b7ffa3e3_11 (x : Record) :
    review check_e613b7ffa3e3_11 x = .missing ↔ gap check_e613b7ffa3e3_11 x :=
  missing_iff check_e613b7ffa3e3_11 x
example : tests check_e613b7ffa3e3_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第十九条（节选）　市、有关县（市、区）人民政府应当支持冬枣生产经营者开展冬枣精深加工产品研发和资源化利用，提升冬枣食品、饮品、工艺品、保健品等生产能力，提高冬枣产业的附加值。
并列三项任务
-/
def check_e613b7ffa3e3_19 : Rule := ⟨"市、有关县（市、区）人民政府", "支持冬枣生产经营者开展冬枣精深加工产品研发和资源化利用", "提升冬枣食品、饮品、工艺品、保健品等生产能力", ["提高冬枣产业的附加值"]⟩
theorem rule_e613b7ffa3e3_19 (x : Record) :
    review check_e613b7ffa3e3_19 x = .missing ↔ gap check_e613b7ffa3e3_19 x :=
  missing_iff check_e613b7ffa3e3_19 x
example : tests check_e613b7ffa3e3_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第二十条（节选）　市、有关县（市、区）人民政府应当支持冬枣产业与历史文化、地域风情、休闲旅游、农事体验、特色餐饮、健康营养、研学教育、体育赛事等产业融合发展，提升冬枣产业整体效益。
并列两项任务
-/
def check_e613b7ffa3e3_20 : Rule := ⟨"市、有关县（市、区）人民政府", "支持冬枣产业与历史文化、地域风情、休闲旅游、农事体验、特色餐饮、健康营养、研学教育、体育赛事等产业融合发展", "提升冬枣产业整体效益", []⟩
theorem rule_e613b7ffa3e3_20 (x : Record) :
    review check_e613b7ffa3e3_20 x = .missing ↔ gap check_e613b7ffa3e3_20 x :=
  missing_iff check_e613b7ffa3e3_20 x
example : tests check_e613b7ffa3e3_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第二十六条（节选）　市、有关县（市、区）人民政府农业农村主管部门应当加强对冬枣种植过程中农药、肥料等农业投入品使用的管理和指导，推广使用生物有机肥、绿色综合防控技术等，保障冬枣质量安全。
并列三项任务
-/
def check_e613b7ffa3e3_26 : Rule := ⟨"市、有关县（市、区）人民政府农业农村主管部门", "加强对冬枣种植过程中农药、肥料等农业投入品使用的管理和指导", "推广使用生物有机肥、绿色综合防控技术等", ["保障冬枣质量安全"]⟩
theorem rule_e613b7ffa3e3_26 (x : Record) :
    review check_e613b7ffa3e3_26 x = .missing ↔ gap check_e613b7ffa3e3_26 x :=
  missing_iff check_e613b7ffa3e3_26 x
example : tests check_e613b7ffa3e3_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第三十三条（节选）　有关县（市、区）人民政府应当鼓励建设机械冷库、气调冷库等贮藏保鲜设施，提高冬枣贮藏保鲜能力。
并列两项任务
-/
def check_e613b7ffa3e3_33 : Rule := ⟨"有关县（市、区）人民政府", "鼓励建设机械冷库、气调冷库等贮藏保鲜设施", "提高冬枣贮藏保鲜能力", []⟩
theorem rule_e613b7ffa3e3_33 (x : Record) :
    review check_e613b7ffa3e3_33 x = .missing ↔ gap check_e613b7ffa3e3_33 x :=
  missing_iff check_e613b7ffa3e3_33 x
example : tests check_e613b7ffa3e3_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第三十六条（节选）　市、有关县（市、区）人民政府商务部门应当鼓励和支持冬枣生产经营者创新经营模式，采取电子商务、直播带货、社区营销等方式，推动品牌营销，拓宽销售渠道。
并列四项任务
-/
def check_e613b7ffa3e3_36 : Rule := ⟨"市、有关县（市、区）人民政府商务部门", "鼓励和支持冬枣生产经营者创新经营模式", "采取电子商务、直播带货、社区营销等方式", ["推动品牌营销", "拓宽销售渠道"]⟩
theorem rule_e613b7ffa3e3_36 (x : Record) :
    review check_e613b7ffa3e3_36 x = .missing ↔ gap check_e613b7ffa3e3_36 x :=
  missing_iff check_e613b7ffa3e3_36 x
example : tests check_e613b7ffa3e3_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第三十条（节选）　市、县（市、区）人民政府交通运输部门应当制定互联网租赁自行车、电动自行车、小微型客车与城市公共交通融合发展的政策，保障公众出行需求；
并列两项任务
-/
def check_2db1b8a357d7_30 : Rule := ⟨"市、县（市、区）人民政府交通运输部门", "制定互联网租赁自行车、电动自行车、小微型客车与城市公共交通融合发展的政策", "保障公众出行需求", []⟩
theorem rule_2db1b8a357d7_30 (x : Record) :
    review check_2db1b8a357d7_30 x = .missing ↔ gap check_2db1b8a357d7_30 x :=
  missing_iff check_2db1b8a357d7_30 x
example : tests check_2db1b8a357d7_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第三十一条（节选）　教育行政部门和教育机构应当推进文明校园建设，建立校园文明行为规范，编写文明礼仪教育读本，定期开展文明礼仪教育活动，引导校园文明行为；
并列五项任务
-/
def check_381d90849260_31 : Rule := ⟨"教育行政部门和教育机构", "推进文明校园建设", "建立校园文明行为规范", ["编写文明礼仪教育读本", "定期开展文明礼仪教育活动", "引导校园文明行为"]⟩
theorem rule_381d90849260_31 (x : Record) :
    review check_381d90849260_31 x = .missing ↔ gap check_381d90849260_31 x :=
  missing_iff check_381d90849260_31 x
example : tests check_381d90849260_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第二十七条（节选）　市、县（区）人民政府应当完善海上溢油、有毒有害物质及危险化学品泄漏污染事故应急处置机制，加强应急物资储备和应急处理能力建设。
并列两项任务
-/
def check_f21cdff5701b_27 : Rule := ⟨"市、县（区）人民政府", "完善海上溢油、有毒有害物质及危险化学品泄漏污染事故应急处置机制", "加强应急物资储备和应急处理能力建设", []⟩
theorem rule_f21cdff5701b_27 (x : Record) :
    review check_f21cdff5701b_27 x = .missing ↔ gap check_f21cdff5701b_27 x :=
  missing_iff check_f21cdff5701b_27 x
example : tests check_f21cdff5701b_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e0754dd6d0280
原文节选
第十一条（节选）　市、沿海县（区）人民政府应当鼓励捕捞渔民转捕为养，落实好捕捞渔船减船转产政策，开展新型渔民技能培训。
并列三项任务
-/
def check_32e6baa2528e_11 : Rule := ⟨"市、沿海县（区）人民政府", "鼓励捕捞渔民转捕为养", "落实好捕捞渔船减船转产政策", ["开展新型渔民技能培训"]⟩
theorem rule_32e6baa2528e_11 (x : Record) :
    review check_32e6baa2528e_11 x = .missing ↔ gap check_32e6baa2528e_11 x :=
  missing_iff check_32e6baa2528e_11 x
example : tests check_32e6baa2528e_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
原文节选
第六条（节选）　市、县（区）人民政府应当加强对革命遗址遗迹保护管理工作的组织领导，建立健全由文化（文物）部门牵头组织，发展改革、教育、公安、民政、财政、国土资源、住房和城乡建设、交通运输、旅游、规划以及党史研究机构等单位参加的工作协调机制，研究和协调解决革命遗址遗迹保护管理中的重大问题。
并列四项任务
-/
def check_c429629f25af_6 : Rule := ⟨"市、县（区）人民政府", "加强对革命遗址遗迹保护管理工作的组织领导", "建立健全由文化（文物）部门牵头组织", ["发展改革、教育、公安、民政、财政、国土资源、住房和城乡建设、交通运输、旅游、规划以及党史研究机构等单位参加的工作协调机制", "研究和协调解决革命遗址遗迹保护管理中的重大问题"]⟩
theorem rule_c429629f25af_6 (x : Record) :
    review check_c429629f25af_6 x = .missing ↔ gap check_c429629f25af_6 x :=
  missing_iff check_c429629f25af_6 x
example : tests check_c429629f25af_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市社会心理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f366c250c9b
原文节选
第六条（节选）　市、县（市、区）人民政府应当采取多种形式开展经常性的社会心理健康知识宣传教育活动，提升公众对社会心理健康的认知水平。
并列两项任务
-/
def check_c22166a9042d_6 : Rule := ⟨"市、县（市、区）人民政府", "采取多种形式开展经常性的社会心理健康知识宣传教育活动", "提升公众对社会心理健康的认知水平", []⟩
theorem rule_c22166a9042d_6 (x : Record) :
    review check_c22166a9042d_6 x = .missing ↔ gap check_c22166a9042d_6 x :=
  missing_iff check_c22166a9042d_6 x
example : tests check_c22166a9042d_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市社会心理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f366c250c9b
原文节选
第十条（节选）　市、县（市、区）人民政府应当加强精神卫生医疗机构建设，鼓励和引导二级以上综合医院设立心理门诊，开展心理咨询、疏导和诊疗等服务，支持乡镇卫生院、社区卫生服务中心（社区医院）开展心理健康服务。
并列四项任务
-/
def check_c22166a9042d_10 : Rule := ⟨"市、县（市、区）人民政府", "加强精神卫生医疗机构建设", "鼓励和引导二级以上综合医院设立心理门诊", ["开展心理咨询、疏导和诊疗等服务", "支持乡镇卫生院、社区卫生服务中心（社区医院）开展心理健康服务"]⟩
theorem rule_c22166a9042d_10 (x : Record) :
    review check_c22166a9042d_10 x = .missing ↔ gap check_c22166a9042d_10 x :=
  missing_iff check_c22166a9042d_10 x
example : tests check_c22166a9042d_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市社会心理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f366c250c9b
原文节选
第十二条（节选）　社会心理服务行业组织应当加强行业自律，建立健全行业规范，组织开展业务培训，引导行业健康发展。
并列四项任务
-/
def check_c22166a9042d_12 : Rule := ⟨"社会心理服务行业组织", "加强行业自律", "建立健全行业规范", ["组织开展业务培训", "引导行业健康发展"]⟩
theorem rule_c22166a9042d_12 (x : Record) :
    review check_c22166a9042d_12 x = .missing ↔ gap check_c22166a9042d_12 x :=
  missing_iff check_c22166a9042d_12 x
example : tests check_c22166a9042d_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市社会心理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f366c250c9b
原文节选
第十四条（节选）　市、县（市、区）人民政府应当健全重大决策社会稳定风险评估机制，加强对社会心态的监测和预警，提升社会风险管控能力；
并列三项任务
-/
def check_c22166a9042d_14 : Rule := ⟨"市、县（市、区）人民政府", "健全重大决策社会稳定风险评估机制", "加强对社会心态的监测和预警", ["提升社会风险管控能力"]⟩
theorem rule_c22166a9042d_14 (x : Record) :
    review check_c22166a9042d_14 x = .missing ↔ gap check_c22166a9042d_14 x :=
  missing_iff check_c22166a9042d_14 x
example : tests check_c22166a9042d_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《滨州市社会心理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f366c250c9b
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当支持社会心理服务产业的健康发展，推动学术研究、技术创新的成果转化和应用。
并列两项任务
-/
def check_c22166a9042d_23 : Rule := ⟨"市、县（市、区）人民政府", "支持社会心理服务产业的健康发展", "推动学术研究、技术创新的成果转化和应用", []⟩
theorem rule_c22166a9042d_23 (x : Record) :
    review check_c22166a9042d_23 x = .missing ↔ gap check_c22166a9042d_23 x :=
  missing_iff check_c22166a9042d_23 x
example : tests check_c22166a9042d_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
