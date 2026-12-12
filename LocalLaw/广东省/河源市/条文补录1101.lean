import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第九条（节选）　市、县（区）人民政府应当定期开展电子信息、水饮料及食品、先进材料、机械与模具、生态旅游、现代农业等产业人才需求调研和预测，制定完善产业人才发展规划。
并列两项任务
-/
def check_f33efc3ecf96_9 : Rule := ⟨"市、县（区）人民政府", "定期开展电子信息、水饮料及食品、先进材料、机械与模具、生态旅游、现代农业等产业人才需求调研和预测", "制定完善产业人才发展规划", []⟩
theorem rule_f33efc3ecf96_9 (x : Record) :
    review check_f33efc3ecf96_9 x = .missing ↔ gap check_f33efc3ecf96_9 x :=
  missing_iff check_f33efc3ecf96_9 x
example : tests check_f33efc3ecf96_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第十一条（节选）　市、县（区）人民政府应当健全科技人才和团队培养机制，加强科技领军人才、核心技术研发人才、青年科技人才和创新团队培养；
并列两项任务
-/
def check_f33efc3ecf96_11 : Rule := ⟨"市、县（区）人民政府", "健全科技人才和团队培养机制", "加强科技领军人才、核心技术研发人才、青年科技人才和创新团队培养", []⟩
theorem rule_f33efc3ecf96_11 (x : Record) :
    review check_f33efc3ecf96_11 x = .missing ↔ gap check_f33efc3ecf96_11 x :=
  missing_iff check_f33efc3ecf96_11 x
example : tests check_f33efc3ecf96_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第十五条（节选）　市、县（区）人民政府应当完善技工、家政、客家菜烹饪等技能人才培养机制，定期组织技能培训、竞赛、交流等活动。
并列两项任务
-/
def check_f33efc3ecf96_15 : Rule := ⟨"市、县（区）人民政府", "完善技工、家政、客家菜烹饪等技能人才培养机制", "定期组织技能培训、竞赛、交流等活动", []⟩
theorem rule_f33efc3ecf96_15 (x : Record) :
    review check_f33efc3ecf96_15 x = .missing ↔ gap check_f33efc3ecf96_15 x :=
  missing_iff check_f33efc3ecf96_15 x
example : tests check_f33efc3ecf96_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第三十条（节选）　市、县（区）人民政府应当建立以创新能力、质量、实效、贡献为导向的人才评价体系，发挥政府、用人单位、行业协会、专业组织等评价主体作用，实行分类评价。
并列三项任务
-/
def check_f33efc3ecf96_30 : Rule := ⟨"市、县（区）人民政府", "建立以创新能力、质量、实效、贡献为导向的人才评价体系", "发挥政府、用人单位、行业协会、专业组织等评价主体作用", ["实行分类评价"]⟩
theorem rule_f33efc3ecf96_30 (x : Record) :
    review check_f33efc3ecf96_30 x = .missing ↔ gap check_f33efc3ecf96_30 x :=
  missing_iff check_f33efc3ecf96_30 x
example : tests check_f33efc3ecf96_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第三十五条（节选）　市、县（区）人民政府应当完善人才综合服务保障体系，建立人才管理服务权力清单和责任清单，明确人才公共管理事项和公共服务的种类、性质、内容、方式。
并列三项任务
-/
def check_f33efc3ecf96_35 : Rule := ⟨"市、县（区）人民政府", "完善人才综合服务保障体系", "建立人才管理服务权力清单和责任清单", ["明确人才公共管理事项和公共服务的种类、性质、内容、方式"]⟩
theorem rule_f33efc3ecf96_35 (x : Record) :
    review check_f33efc3ecf96_35 x = .missing ↔ gap check_f33efc3ecf96_35 x :=
  missing_iff check_f33efc3ecf96_35 x
example : tests check_f33efc3ecf96_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第三十六条（节选）　市、县（区）人才工作综合主管部门应当建立健全领导干部联系服务高层次人才制度，制定年度计划，定期开展联系服务活动。
并列三项任务
-/
def check_f33efc3ecf96_36 : Rule := ⟨"市、县（区）人才工作综合主管部门", "建立健全领导干部联系服务高层次人才制度", "制定年度计划", ["定期开展联系服务活动"]⟩
theorem rule_f33efc3ecf96_36 (x : Record) :
    review check_f33efc3ecf96_36 x = .missing ↔ gap check_f33efc3ecf96_36 x :=
  missing_iff check_f33efc3ecf96_36 x
example : tests check_f33efc3ecf96_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第三十九条（节选）　市、县（区）人民政府应当建立人才创新创业项目贷款风险补偿机制，鼓励支持金融机构创新金融产品和服务，加强对人才创新创业的信贷支持、知识产权质押融资支持和保险保障服务等。
并列三项任务
-/
def check_f33efc3ecf96_39 : Rule := ⟨"市、县（区）人民政府", "建立人才创新创业项目贷款风险补偿机制", "鼓励支持金融机构创新金融产品和服务", ["加强对人才创新创业的信贷支持、知识产权质押融资支持和保险保障服务等"]⟩
theorem rule_f33efc3ecf96_39 (x : Record) :
    review check_f33efc3ecf96_39 x = .missing ↔ gap check_f33efc3ecf96_39 x :=
  missing_iff check_f33efc3ecf96_39 x
example : tests check_f33efc3ecf96_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第四十条（节选）　市、县（区）人民政府应当加强知识产权保护，建立健全侵权预防、预警、应对和维权援助机制，编制知识产权侵权风险保护指南，促进人才创新创业过程中的知识产权价值实现。
并列四项任务
-/
def check_f33efc3ecf96_40 : Rule := ⟨"市、县（区）人民政府", "加强知识产权保护", "建立健全侵权预防、预警、应对和维权援助机制", ["编制知识产权侵权风险保护指南", "促进人才创新创业过程中的知识产权价值实现"]⟩
theorem rule_f33efc3ecf96_40 (x : Record) :
    review check_f33efc3ecf96_40 x = .missing ↔ gap check_f33efc3ecf96_40 x :=
  missing_iff check_f33efc3ecf96_40 x
example : tests check_f33efc3ecf96_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第四十一条（节选）　人力资源社会保障主管部门应当引导人力资源服务机构依法承接政府人才服务项目，加强人力资源市场监督管理，规范人力资源市场活动。
并列三项任务
-/
def check_f33efc3ecf96_41 : Rule := ⟨"人力资源社会保障主管部门", "引导人力资源服务机构依法承接政府人才服务项目", "加强人力资源市场监督管理", ["规范人力资源市场活动"]⟩
theorem rule_f33efc3ecf96_41 (x : Record) :
    review check_f33efc3ecf96_41 x = .missing ↔ gap check_f33efc3ecf96_41 x :=
  missing_iff check_f33efc3ecf96_41 x
example : tests check_f33efc3ecf96_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河源市农业气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a77286d002370
原文节选
第十条（节选）　市、县（区）人民政府应当组织气象主管机构和农业农村等主管部门根据有关规划以及本行政区域农业气候资源保护和开发利用需要，加强区域自动气象站、农田小气候站等农业气候资源探测基础设施建设，并运用碳源和碳汇监测、卫星遥感技术等手段，提高农业气候资源探测能力。
并列四项任务
-/
def check_efb98bcf45d6_10 : Rule := ⟨"市、县（区）人民政府", "组织气象主管机构和农业农村等主管部门根据有关规划以及本行政区域农业气候资源保护和开发利用需要", "加强区域自动气象站、农田小气候站等农业气候资源探测基础设施建设", ["并运用碳源和碳汇监测、卫星遥感技术等手段", "提高农业气候资源探测能力"]⟩
theorem rule_efb98bcf45d6_10 (x : Record) :
    review check_efb98bcf45d6_10 x = .missing ↔ gap check_efb98bcf45d6_10 x :=
  missing_iff check_efb98bcf45d6_10 x
example : tests check_efb98bcf45d6_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河源市农业气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a77286d002370
原文节选
第十三条（节选）　市、县（区）人民政府及有关主管部门应当采取优化农业产业布局、水土保持、河湖整治、防灾减灾、节能减排、植树造林、生态修复、生物多样性保护等措施，改善农业气候条件，提升全市农业气候资源环境质量，加强防范气象灾害风险及应对气候变化能力。
并列四项任务
-/
def check_efb98bcf45d6_13 : Rule := ⟨"市、县（区）人民政府及有关主管部门", "采取优化农业产业布局、水土保持、河湖整治、防灾减灾、节能减排、植树造林、生态修复、生物多样性保护等措施", "改善农业气候条件", ["提升全市农业气候资源环境质量", "加强防范气象灾害风险及应对气候变化能力"]⟩
theorem rule_efb98bcf45d6_13 (x : Record) :
    review check_efb98bcf45d6_13 x = .missing ↔ gap check_efb98bcf45d6_13 x :=
  missing_iff check_efb98bcf45d6_13 x
example : tests check_efb98bcf45d6_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河源市农业气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a77286d002370
原文节选
第十八条（节选）　市、县（区）人民政府应当加强人工影响天气作业基础设施、技术装备和业务能力建设，提高评估、利用和调控能力，促进云水资源开发利用。
并列三项任务
-/
def check_efb98bcf45d6_18 : Rule := ⟨"市、县（区）人民政府", "加强人工影响天气作业基础设施、技术装备和业务能力建设", "提高评估、利用和调控能力", ["促进云水资源开发利用"]⟩
theorem rule_efb98bcf45d6_18 (x : Record) :
    review check_efb98bcf45d6_18 x = .missing ↔ gap check_efb98bcf45d6_18 x :=
  missing_iff check_efb98bcf45d6_18 x
example : tests check_efb98bcf45d6_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河源市农业气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a77286d002370
原文节选
第十九条（节选）　市、县（区）人民政府应当加强雨水调蓄、排灌和涵养设施建设，组织开展雨水收集和利用工作，促进降水资源更好地服务农业生产，提高对极端天气的应对能力。
并列四项任务
-/
def check_efb98bcf45d6_19 : Rule := ⟨"市、县（区）人民政府", "加强雨水调蓄、排灌和涵养设施建设", "组织开展雨水收集和利用工作", ["促进降水资源更好地服务农业生产", "提高对极端天气的应对能力"]⟩
theorem rule_efb98bcf45d6_19 (x : Record) :
    review check_efb98bcf45d6_19 x = .missing ↔ gap check_efb98bcf45d6_19 x :=
  missing_iff check_efb98bcf45d6_19 x
example : tests check_efb98bcf45d6_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河源市农业气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a77286d002370
原文节选
第二十三条（节选）　市、县（区）人民政府应当支持建立健全农产品气候品质评价结果使用机制，鼓励金融机构将农产品气候品质评价结果作为信贷评估和优惠政策的重要参考依据。
并列两项任务
-/
def check_efb98bcf45d6_23 : Rule := ⟨"市、县（区）人民政府", "支持建立健全农产品气候品质评价结果使用机制", "鼓励金融机构将农产品气候品质评价结果作为信贷评估和优惠政策的重要参考依据", []⟩
theorem rule_efb98bcf45d6_23 (x : Record) :
    review check_efb98bcf45d6_23 x = .missing ↔ gap check_efb98bcf45d6_23 x :=
  missing_iff check_efb98bcf45d6_23 x
example : tests check_efb98bcf45d6_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文节选
第三十一条（节选）　市、县（区）人民政府应当加大恐龙地质遗迹保护利用的人才保障力度，加强科学研究、保护修复、陈列展览、宣传教育、文化创意等专业人才的培养和引进。
并列两项任务
-/
def check_ba3344b437b2_31 : Rule := ⟨"市、县（区）人民政府", "加大恐龙地质遗迹保护利用的人才保障力度", "加强科学研究、保护修复、陈列展览、宣传教育、文化创意等专业人才的培养和引进", []⟩
theorem rule_ba3344b437b2_31 (x : Record) :
    review check_ba3344b437b2_31 x = .missing ↔ gap check_ba3344b437b2_31 x :=
  missing_iff check_ba3344b437b2_31 x
example : tests check_ba3344b437b2_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第十二条（节选）　市、相关县（区）人民政府及有关主管部门应当建立健全信息共享机制，推动建立完善水安全智慧管理系统，加强大数据、云计算、人工智能等信息技术应用，完善新丰江水库水信息立体监测体系和水安全智慧调控体系。
并列四项任务
-/
def check_55b6f8f85cc9_12 : Rule := ⟨"市、相关县（区）人民政府及有关主管部门", "建立健全信息共享机制", "推动建立完善水安全智慧管理系统", ["加强大数据、云计算、人工智能等信息技术应用", "完善新丰江水库水信息立体监测体系和水安全智慧调控体系"]⟩
theorem rule_55b6f8f85cc9_12 (x : Record) :
    review check_55b6f8f85cc9_12 x = .missing ↔ gap check_55b6f8f85cc9_12 x :=
  missing_iff check_55b6f8f85cc9_12 x
example : tests check_55b6f8f85cc9_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第十八条（节选）　农业农村、林业等主管部门应当加强对农业投入品及固体废物的监督管理，指导生产经营主体按照国家有关规定科学合理安全使用肥料、农药、农用薄膜等农业投入品，鼓励使用生物肥料、有机肥料和生物农药。
并列三项任务
-/
def check_55b6f8f85cc9_18 : Rule := ⟨"农业农村、林业等主管部门", "加强对农业投入品及固体废物的监督管理", "指导生产经营主体按照国家有关规定科学合理安全使用肥料、农药、农用薄膜等农业投入品", ["鼓励使用生物肥料、有机肥料和生物农药"]⟩
theorem rule_55b6f8f85cc9_18 (x : Record) :
    review check_55b6f8f85cc9_18 x = .missing ↔ gap check_55b6f8f85cc9_18 x :=
  missing_iff check_55b6f8f85cc9_18 x
example : tests check_55b6f8f85cc9_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第十九条（节选）　市、相关县（区）人民政府应当逐步完善新丰江水库集水区域生活污水收集管网和处理设施，保障和监督其正常运行。
并列两项任务
-/
def check_55b6f8f85cc9_19 : Rule := ⟨"市、相关县（区）人民政府", "逐步完善新丰江水库集水区域生活污水收集管网和处理设施", "保障和监督其正常运行", []⟩
theorem rule_55b6f8f85cc9_19 (x : Record) :
    review check_55b6f8f85cc9_19 x = .missing ↔ gap check_55b6f8f85cc9_19 x :=
  missing_iff check_55b6f8f85cc9_19 x
example : tests check_55b6f8f85cc9_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第二十五条（节选）　市、相关县（区）人民政府应当促进电子信息、机械、新材料绿色低碳制造业和食品饮料等水经济产业发展，持续推进清洁生产，发展循环经济。
并列三项任务
-/
def check_55b6f8f85cc9_25 : Rule := ⟨"市、相关县（区）人民政府", "促进电子信息、机械、新材料绿色低碳制造业和食品饮料等水经济产业发展", "持续推进清洁生产", ["发展循环经济"]⟩
theorem rule_55b6f8f85cc9_25 (x : Record) :
    review check_55b6f8f85cc9_25 x = .missing ↔ gap check_55b6f8f85cc9_25 x :=
  missing_iff check_55b6f8f85cc9_25 x
example : tests check_55b6f8f85cc9_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第二十八条（节选）　市、相关县（区）人民政府应当推进以万绿湖风景区生态旅游为特色的全域旅游高质量发展，促进文化创意、会议会展、康体养生等绿色高附加值服务业的发展，培育人工智能、大数据、云计算等数字经济产业，推进生态旅游品质化、智慧化、融合化发展。
并列四项任务
-/
def check_55b6f8f85cc9_28 : Rule := ⟨"市、相关县（区）人民政府", "推进以万绿湖风景区生态旅游为特色的全域旅游高质量发展", "促进文化创意、会议会展、康体养生等绿色高附加值服务业的发展", ["培育人工智能、大数据、云计算等数字经济产业", "推进生态旅游品质化、智慧化、融合化发展"]⟩
theorem rule_55b6f8f85cc9_28 (x : Record) :
    review check_55b6f8f85cc9_28 x = .missing ↔ gap check_55b6f8f85cc9_28 x :=
  missing_iff check_55b6f8f85cc9_28 x
example : tests check_55b6f8f85cc9_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河源市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
原文节选
第二十八条（节选）　各级人民政府及其有关部门应当建立健全应急通信保障体系，完善应急通信系统；
并列两项任务
-/
def check_6d983bd94006_28 : Rule := ⟨"各级人民政府及其有关部门", "建立健全应急通信保障体系", "完善应急通信系统", []⟩
theorem rule_6d983bd94006_28 (x : Record) :
    review check_6d983bd94006_28 x = .missing ↔ gap check_6d983bd94006_28 x :=
  missing_iff check_6d983bd94006_28 x
example : tests check_6d983bd94006_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第九条（节选）　市、县（区）人民政府应当加强革命旧址保护资金保障，统筹利用好上级补助的资金、本级财政预算安排的资金、社会捐赠的资金和其他依法筹集的资金。
并列两项任务
-/
def check_3639ae57cd04_9 : Rule := ⟨"市、县（区）人民政府", "加强革命旧址保护资金保障", "统筹利用好上级补助的资金、本级财政预算安排的资金、社会捐赠的资金和其他依法筹集的资金", []⟩
theorem rule_3639ae57cd04_9 (x : Record) :
    review check_3639ae57cd04_9 x = .missing ↔ gap check_3639ae57cd04_9 x :=
  missing_iff check_3639ae57cd04_9 x
example : tests check_3639ae57cd04_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
