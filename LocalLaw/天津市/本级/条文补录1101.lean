import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第十九条（节选）　市知识产权部门应当健全完善专利开放许可信息发布机制，拓展供需对接渠道，规范流程管理，推动专利开放许可的高效、安全实施。
并列四项任务
-/
def check_2e1a026705c4_19 : Rule := ⟨"市知识产权部门", "健全完善专利开放许可信息发布机制", "拓展供需对接渠道", ["规范流程管理", "推动专利开放许可的高效、安全实施"]⟩
theorem rule_2e1a026705c4_19 (x : Record) :
    review check_2e1a026705c4_19 x = .missing ↔ gap check_2e1a026705c4_19 x :=
  missing_iff check_2e1a026705c4_19 x
example : tests check_2e1a026705c4_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第二十六条（节选）　市和区人民政府及其有关部门应当加强专利人才队伍建设，做好专利人才分类培养、科学评价、高效使用、合理流动、激励成长等工作。
并列两项任务
-/
def check_2e1a026705c4_26 : Rule := ⟨"市和区人民政府及其有关部门", "加强专利人才队伍建设", "做好专利人才分类培养、科学评价、高效使用、合理流动、激励成长等工作", []⟩
theorem rule_2e1a026705c4_26 (x : Record) :
    review check_2e1a026705c4_26 x = .missing ↔ gap check_2e1a026705c4_26 x :=
  missing_iff check_2e1a026705c4_26 x
example : tests check_2e1a026705c4_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第三十一条（节选）　市和区知识产权部门应当培育和支持专利服务机构发展，加强对专利服务机构的指导和监督。
并列两项任务
-/
def check_2e1a026705c4_31 : Rule := ⟨"市和区知识产权部门", "培育和支持专利服务机构发展", "加强对专利服务机构的指导和监督", []⟩
theorem rule_2e1a026705c4_31 (x : Record) :
    review check_2e1a026705c4_31 x = .missing ↔ gap check_2e1a026705c4_31 x :=
  missing_iff check_2e1a026705c4_31 x
example : tests check_2e1a026705c4_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第三十四条（节选）　市知识产权部门应当建立海外专利纠纷应对指导和维权援助机制，指导企业、行业协会制定海外重大突发专利纠纷案件应对预案，支持行业协会、知识产权中介机构为企业提供海外专利纠纷、争端和突发事件的应急援助。
并列三项任务
-/
def check_2e1a026705c4_34 : Rule := ⟨"市知识产权部门", "建立海外专利纠纷应对指导和维权援助机制", "指导企业、行业协会制定海外重大突发专利纠纷案件应对预案", ["支持行业协会、知识产权中介机构为企业提供海外专利纠纷、争端和突发事件的应急援助"]⟩
theorem rule_2e1a026705c4_34 (x : Record) :
    review check_2e1a026705c4_34 x = .missing ↔ gap check_2e1a026705c4_34 x :=
  missing_iff check_2e1a026705c4_34 x
example : tests check_2e1a026705c4_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第五条（节选）　市和区人民政府应当建立健全中医药工作协调机制，研究促进中医药事业发展的政策，指导、督促有关政策措施的落实，协调解决中医药事业发展中的重大问题。
并列四项任务
-/
def check_fe8bfe3d2452_5 : Rule := ⟨"市和区人民政府", "建立健全中医药工作协调机制", "研究促进中医药事业发展的政策", ["指导、督促有关政策措施的落实", "协调解决中医药事业发展中的重大问题"]⟩
theorem rule_fe8bfe3d2452_5 (x : Record) :
    review check_fe8bfe3d2452_5 x = .missing ↔ gap check_fe8bfe3d2452_5 x :=
  missing_iff check_fe8bfe3d2452_5 x
example : tests check_fe8bfe3d2452_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第七条（节选）　中医药行业组织应当加强行业自律，组织开展行业诚信建设和服务，维护行业信誉和合法权益。
并列三项任务
-/
def check_fe8bfe3d2452_7 : Rule := ⟨"中医药行业组织", "加强行业自律", "组织开展行业诚信建设和服务", ["维护行业信誉和合法权益"]⟩
theorem rule_fe8bfe3d2452_7 (x : Record) :
    review check_fe8bfe3d2452_7 x = .missing ↔ gap check_fe8bfe3d2452_7 x :=
  missing_iff check_fe8bfe3d2452_7 x
example : tests check_fe8bfe3d2452_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第二十五条（节选）　市和区人民政府应当支持本行政区域内的特色中药材品种选育和产地保护，扶持产业示范基地建设。
并列两项任务
-/
def check_fe8bfe3d2452_25 : Rule := ⟨"市和区人民政府", "支持本行政区域内的特色中药材品种选育和产地保护", "扶持产业示范基地建设", []⟩
theorem rule_fe8bfe3d2452_25 (x : Record) :
    review check_fe8bfe3d2452_25 x = .missing ↔ gap check_fe8bfe3d2452_25 x :=
  missing_iff check_fe8bfe3d2452_25 x
example : tests check_fe8bfe3d2452_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第三十三条（节选）　市人民政府及其教育部门应当推动与中医药事业发展需求相适应的中医药院校教育体系建设，加强国际化中医药人才的培养，支持建设中医药世界一流学科。
并列三项任务
-/
def check_fe8bfe3d2452_33 : Rule := ⟨"市人民政府及其教育部门", "推动与中医药事业发展需求相适应的中医药院校教育体系建设", "加强国际化中医药人才的培养", ["支持建设中医药世界一流学科"]⟩
theorem rule_fe8bfe3d2452_33 (x : Record) :
    review check_fe8bfe3d2452_33 x = .missing ↔ gap check_fe8bfe3d2452_33 x :=
  missing_iff check_fe8bfe3d2452_33 x
example : tests check_fe8bfe3d2452_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第三十七条（节选）　市和区人力资源社会保障部门、中医药主管部门应当建立健全名中医评选制度，发挥名中医在学术传承、人才培养中的引领作用。
并列两项任务
-/
def check_fe8bfe3d2452_37 : Rule := ⟨"市和区人力资源社会保障部门、中医药主管部门", "建立健全名中医评选制度", "发挥名中医在学术传承、人才培养中的引领作用", []⟩
theorem rule_fe8bfe3d2452_37 (x : Record) :
    review check_fe8bfe3d2452_37 x = .missing ↔ gap check_fe8bfe3d2452_37 x :=
  missing_iff check_fe8bfe3d2452_37 x
example : tests check_fe8bfe3d2452_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第四十三条（节选）　市和区中医药主管部门应当组织开展继承名老中医药专家学术思想和临床诊疗经验的工作，支持对传统制药、鉴定、炮制技术和老药工经验的继承应用。
并列两项任务
-/
def check_fe8bfe3d2452_43 : Rule := ⟨"市和区中医药主管部门", "组织开展继承名老中医药专家学术思想和临床诊疗经验的工作", "支持对传统制药、鉴定、炮制技术和老药工经验的继承应用", []⟩
theorem rule_fe8bfe3d2452_43 (x : Record) :
    review check_fe8bfe3d2452_43 x = .missing ↔ gap check_fe8bfe3d2452_43 x :=
  missing_iff check_fe8bfe3d2452_43 x
example : tests check_fe8bfe3d2452_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第四十五条（节选）　中医药行业组织、科研机构应当发挥专业优势，普及中医药防病治病、养生保健知识，加强中医药文化研究。
并列三项任务
-/
def check_fe8bfe3d2452_45 : Rule := ⟨"中医药行业组织、科研机构", "发挥专业优势", "普及中医药防病治病、养生保健知识", ["加强中医药文化研究"]⟩
theorem rule_fe8bfe3d2452_45 (x : Record) :
    review check_fe8bfe3d2452_45 x = .missing ↔ gap check_fe8bfe3d2452_45 x :=
  missing_iff check_fe8bfe3d2452_45 x
example : tests check_fe8bfe3d2452_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第四十八条（节选）　市和区人民政府应当支持中医药学术交流，推进中医药医疗服务、技术合作、科技成果转让、科研课题合作研究等活动。
并列两项任务
-/
def check_fe8bfe3d2452_48 : Rule := ⟨"市和区人民政府", "支持中医药学术交流", "推进中医药医疗服务、技术合作、科技成果转让、科研课题合作研究等活动", []⟩
theorem rule_fe8bfe3d2452_48 (x : Record) :
    review check_fe8bfe3d2452_48 x = .missing ↔ gap check_fe8bfe3d2452_48 x :=
  missing_iff check_fe8bfe3d2452_48 x
example : tests check_fe8bfe3d2452_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第十条（节选）　各级人民政府应当发展壮大新型农业经营主体，培育家庭农场，鼓励发展农民专业合作社联合社，支持农业产业化龙头企业建立健全现代企业制度，提升发展规模，实行全产业链经营。
并列六项任务
-/
def check_a8975c7c9aa4_10 : Rule := ⟨"各级人民政府", "发展壮大新型农业经营主体", "培育家庭农场", ["鼓励发展农民专业合作社联合社", "支持农业产业化龙头企业建立健全现代企业制度", "提升发展规模", "实行全产业链经营"]⟩
theorem rule_a8975c7c9aa4_10 (x : Record) :
    review check_a8975c7c9aa4_10 x = .missing ↔ gap check_a8975c7c9aa4_10 x :=
  missing_iff check_a8975c7c9aa4_10 x
example : tests check_a8975c7c9aa4_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第十一条（节选）　市和区人民政府应当保障粮食和蔬菜、肉类、禽蛋、牛奶、水产品等重要农产品有效供给和质量安全，落实各项扶持政策，加强粮食储备和重要农产品贮藏保鲜、冷链运输等基础设施建设，提高粮食和重要农产品供给和保障能力。
并列四项任务
-/
def check_a8975c7c9aa4_11 : Rule := ⟨"市和区人民政府", "保障粮食和蔬菜、肉类、禽蛋、牛奶、水产品等重要农产品有效供给和质量安全", "落实各项扶持政策", ["加强粮食储备和重要农产品贮藏保鲜、冷链运输等基础设施建设", "提高粮食和重要农产品供给和保障能力"]⟩
theorem rule_a8975c7c9aa4_11 (x : Record) :
    review check_a8975c7c9aa4_11 x = .missing ↔ gap check_a8975c7c9aa4_11 x :=
  missing_iff check_a8975c7c9aa4_11 x
example : tests check_a8975c7c9aa4_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第十六条（节选）　农业农村部门应当完善农产品质量和食品安全标准体系，加强农产品及农业投入品质量安全追溯体系建设，提高农产品质量安全监管能力；
并列三项任务
-/
def check_a8975c7c9aa4_16 : Rule := ⟨"农业农村部门", "完善农产品质量和食品安全标准体系", "加强农产品及农业投入品质量安全追溯体系建设", ["提高农产品质量安全监管能力"]⟩
theorem rule_a8975c7c9aa4_16 (x : Record) :
    review check_a8975c7c9aa4_16 x = .missing ↔ gap check_a8975c7c9aa4_16 x :=
  missing_iff check_a8975c7c9aa4_16 x
example : tests check_a8975c7c9aa4_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第十七条（节选）　相关区人民政府应当加强农业科技园区、现代农业产业园建设，引进国际国内领先的农业高新技术企业、科研机构，建立区域性技术创新中心和成果孵化转化基地。
并列三项任务
-/
def check_a8975c7c9aa4_17 : Rule := ⟨"相关区人民政府", "加强农业科技园区、现代农业产业园建设", "引进国际国内领先的农业高新技术企业、科研机构", ["建立区域性技术创新中心和成果孵化转化基地"]⟩
theorem rule_a8975c7c9aa4_17 (x : Record) :
    review check_a8975c7c9aa4_17 x = .missing ↔ gap check_a8975c7c9aa4_17 x :=
  missing_iff check_a8975c7c9aa4_17 x
example : tests check_a8975c7c9aa4_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第二十二条（节选）　市和区人民政府应当实施乡村人才振兴计划，完善人才培养、引进、使用、激励措施，促进农业农村人才队伍建设。
并列三项任务
-/
def check_a8975c7c9aa4_22 : Rule := ⟨"市和区人民政府", "实施乡村人才振兴计划", "完善人才培养、引进、使用、激励措施", ["促进农业农村人才队伍建设"]⟩
theorem rule_a8975c7c9aa4_22 (x : Record) :
    review check_a8975c7c9aa4_22 x = .missing ↔ gap check_a8975c7c9aa4_22 x :=
  missing_iff check_a8975c7c9aa4_22 x
example : tests check_a8975c7c9aa4_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第二十三条（节选）　教育部门应当加强乡村教师队伍建设，统筹配置城乡师资，强化乡村幼儿师资队伍建设，创新对乡村教师的教育培训模式，加大高质量乡村教师培养力度，保障和改善乡村教师待遇。
并列六项任务
-/
def check_a8975c7c9aa4_23 : Rule := ⟨"教育部门", "加强乡村教师队伍建设", "统筹配置城乡师资", ["强化乡村幼儿师资队伍建设", "创新对乡村教师的教育培训模式", "加大高质量乡村教师培养力度", "保障和改善乡村教师待遇"]⟩
theorem rule_a8975c7c9aa4_23 (x : Record) :
    review check_a8975c7c9aa4_23 x = .missing ↔ gap check_a8975c7c9aa4_23 x :=
  missing_iff check_a8975c7c9aa4_23 x
example : tests check_a8975c7c9aa4_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第二十四条（节选）　农业农村、教育、人力资源社会保障等部门应当加强农业技能培训，培育新型职业农民，加快培养农村创新创业带头人、农村电商人才、乡村工匠等。
并列三项任务
-/
def check_a8975c7c9aa4_24 : Rule := ⟨"农业农村、教育、人力资源社会保障等部门", "加强农业技能培训", "培育新型职业农民", ["加快培养农村创新创业带头人、农村电商人才、乡村工匠等"]⟩
theorem rule_a8975c7c9aa4_24 (x : Record) :
    review check_a8975c7c9aa4_24 x = .missing ↔ gap check_a8975c7c9aa4_24 x :=
  missing_iff check_a8975c7c9aa4_24 x
example : tests check_a8975c7c9aa4_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第二十五条（节选）　教育部门应当指导、支持高等学校、职业学校设置涉农相关专业，加大高职、中职人才培养力度；
并列两项任务
-/
def check_a8975c7c9aa4_25 : Rule := ⟨"教育部门", "指导、支持高等学校、职业学校设置涉农相关专业", "加大高职、中职人才培养力度", []⟩
theorem rule_a8975c7c9aa4_25 (x : Record) :
    review check_a8975c7c9aa4_25 x = .missing ↔ gap check_a8975c7c9aa4_25 x :=
  missing_iff check_a8975c7c9aa4_25 x
example : tests check_a8975c7c9aa4_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第三十四条（节选）　市和相关区人民政府应当实施国土综合整治和生态修复，加强森林、湿地、河湖、海洋等保护修复，加强水土流失综合治理、渤海近岸海域综合治理等工作，改善乡村生态环境。
并列四项任务
-/
def check_a8975c7c9aa4_34 : Rule := ⟨"市和相关区人民政府", "实施国土综合整治和生态修复", "加强森林、湿地、河湖、海洋等保护修复", ["加强水土流失综合治理、渤海近岸海域综合治理等工作", "改善乡村生态环境"]⟩
theorem rule_a8975c7c9aa4_34 (x : Record) :
    review check_a8975c7c9aa4_34 x = .missing ↔ gap check_a8975c7c9aa4_34 x :=
  missing_iff check_a8975c7c9aa4_34 x
example : tests check_a8975c7c9aa4_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第三十七条（节选）　农业农村部门应当推进农业清洁生产，加强农业投入品规范化管理，健全农药、兽药、饲料添加剂等投入品追溯系统和安全评价系统，推进废旧地膜和包装废弃物等回收处理。
并列四项任务
-/
def check_a8975c7c9aa4_37 : Rule := ⟨"农业农村部门", "推进农业清洁生产", "加强农业投入品规范化管理", ["健全农药、兽药、饲料添加剂等投入品追溯系统和安全评价系统", "推进废旧地膜和包装废弃物等回收处理"]⟩
theorem rule_a8975c7c9aa4_37 (x : Record) :
    review check_a8975c7c9aa4_37 x = .missing ↔ gap check_a8975c7c9aa4_37 x :=
  missing_iff check_a8975c7c9aa4_37 x
example : tests check_a8975c7c9aa4_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第三十九条（节选）　市农业农村部门应当加强对农村人居环境整治的组织推动力度，巩固人居环境整治成效。
并列两项任务
-/
def check_a8975c7c9aa4_39 : Rule := ⟨"市农业农村部门", "加强对农村人居环境整治的组织推动力度", "巩固人居环境整治成效", []⟩
theorem rule_a8975c7c9aa4_39 (x : Record) :
    review check_a8975c7c9aa4_39 x = .missing ↔ gap check_a8975c7c9aa4_39 x :=
  missing_iff check_a8975c7c9aa4_39 x
example : tests check_a8975c7c9aa4_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第四十七条（节选）　市和相关区人民政府应当采取措施加强基层群团组织建设，支持、规范和引导农村社会组织发展，发挥基层群团组织、农村社会组织团结群众、联系群众、服务群众等方面的作用。
并列三项任务
-/
def check_a8975c7c9aa4_47 : Rule := ⟨"市和相关区人民政府", "采取措施加强基层群团组织建设", "支持、规范和引导农村社会组织发展", ["发挥基层群团组织、农村社会组织团结群众、联系群众、服务群众等方面的作用"]⟩
theorem rule_a8975c7c9aa4_47 (x : Record) :
    review check_a8975c7c9aa4_47 x = .missing ↔ gap check_a8975c7c9aa4_47 x :=
  missing_iff check_a8975c7c9aa4_47 x
example : tests check_a8975c7c9aa4_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第五十一条（节选）　相关区人民政府应当落实乡村振兴示范村建设责任，引导各类资源向乡村聚集。
并列两项任务
-/
def check_a8975c7c9aa4_51 : Rule := ⟨"相关区人民政府", "落实乡村振兴示范村建设责任", "引导各类资源向乡村聚集", []⟩
theorem rule_a8975c7c9aa4_51 (x : Record) :
    review check_a8975c7c9aa4_51 x = .missing ↔ gap check_a8975c7c9aa4_51 x :=
  missing_iff check_a8975c7c9aa4_51 x
example : tests check_a8975c7c9aa4_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第五十七条（节选）　市和相关区人民政府应当优化乡村营商环境，鼓励创新投融资方式，引导社会资本投向乡村。
并列三项任务
-/
def check_a8975c7c9aa4_57 : Rule := ⟨"市和相关区人民政府", "优化乡村营商环境", "鼓励创新投融资方式", ["引导社会资本投向乡村"]⟩
theorem rule_a8975c7c9aa4_57 (x : Record) :
    review check_a8975c7c9aa4_57 x = .missing ↔ gap check_a8975c7c9aa4_57 x :=
  missing_iff check_a8975c7c9aa4_57 x
example : tests check_a8975c7c9aa4_57 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第五十九条（节选）　市和区人民政府应当采取保费补贴等措施，支持保险机构适当增加保险品种，扩大农业保险覆盖面，促进农业保险高质量发展。
并列四项任务
-/
def check_a8975c7c9aa4_59 : Rule := ⟨"市和区人民政府", "采取保费补贴等措施", "支持保险机构适当增加保险品种", ["扩大农业保险覆盖面", "促进农业保险高质量发展"]⟩
theorem rule_a8975c7c9aa4_59 (x : Record) :
    review check_a8975c7c9aa4_59 x = .missing ↔ gap check_a8975c7c9aa4_59 x :=
  missing_iff check_a8975c7c9aa4_59 x
example : tests check_a8975c7c9aa4_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第十二条（节选）　机关、社会团体、企业事业组织应当落实对实行计划生育职工的奖励规定，接受驻地街道办事处和乡、镇人民政府计划生育工作机构的指导和监督。
并列两项任务
-/
def check_a0fc0b3c2f55_12 : Rule := ⟨"机关、社会团体、企业事业组织", "落实对实行计划生育职工的奖励规定", "接受驻地街道办事处和乡、镇人民政府计划生育工作机构的指导和监督", []⟩
theorem rule_a0fc0b3c2f55_12 (x : Record) :
    review check_a0fc0b3c2f55_12 x = .missing ↔ gap check_a0fc0b3c2f55_12 x :=
  missing_iff check_a0fc0b3c2f55_12 x
example : tests check_a0fc0b3c2f55_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第二十条（节选）　区人民政府应当制定本行政区域内的托育服务工作实施方案，建立工作机制，推进托育服务健康发展。
并列三项任务
-/
def check_a0fc0b3c2f55_20 : Rule := ⟨"区人民政府", "制定本行政区域内的托育服务工作实施方案", "建立工作机制", ["推进托育服务健康发展"]⟩
theorem rule_a0fc0b3c2f55_20 (x : Record) :
    review check_a0fc0b3c2f55_20 x = .missing ↔ gap check_a0fc0b3c2f55_20 x :=
  missing_iff check_a0fc0b3c2f55_20 x
example : tests check_a0fc0b3c2f55_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第二十八条（节选）　市和区人民政府应当采取措施，建立健全基本养老保险、基本医疗保险、生育保险和社会福利等社会保障制度，促进人口与计划生育事业的发展。
并列三项任务
-/
def check_a0fc0b3c2f55_28 : Rule := ⟨"市和区人民政府", "采取措施", "建立健全基本养老保险、基本医疗保险、生育保险和社会福利等社会保障制度", ["促进人口与计划生育事业的发展"]⟩
theorem rule_a0fc0b3c2f55_28 (x : Record) :
    review check_a0fc0b3c2f55_28 x = .missing ↔ gap check_a0fc0b3c2f55_28 x :=
  missing_iff check_a0fc0b3c2f55_28 x
example : tests check_a0fc0b3c2f55_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f
原文节选
第八条（节选）　市和有农业的区人民政府应当组织专家对人工影响天气作业的效果进行科学评估，评估结果作为评价人工影响天气工作的重要依据。
并列两项任务
-/
def check_f6cb13ad1e55_8 : Rule := ⟨"市和有农业的区人民政府", "组织专家对人工影响天气作业的效果进行科学评估", "评估结果作为评价人工影响天气工作的重要依据", []⟩
theorem rule_f6cb13ad1e55_8 (x : Record) :
    review check_f6cb13ad1e55_8 x = .missing ↔ gap check_f6cb13ad1e55_8 x :=
  missing_iff check_f6cb13ad1e55_8 x
example : tests check_f6cb13ad1e55_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第十八条（节选）　市和区人民政府应当加快青年人才的培养开发，吸引、集聚、支持青年人才。
并列两项任务
-/
def check_78f151ec4977_18 : Rule := ⟨"市和区人民政府", "加快青年人才的培养开发", "吸引、集聚、支持青年人才", []⟩
theorem rule_78f151ec4977_18 (x : Record) :
    review check_78f151ec4977_18 x = .missing ↔ gap check_78f151ec4977_18 x :=
  missing_iff check_78f151ec4977_18 x
example : tests check_78f151ec4977_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第二十条（节选）　市人力资源和社会保障部门应当健全专业技术人才继续教育工作机制，完善政策措施，支持专业技术人才更新知识、提升能力。
并列三项任务
-/
def check_78f151ec4977_20 : Rule := ⟨"市人力资源和社会保障部门", "健全专业技术人才继续教育工作机制", "完善政策措施", ["支持专业技术人才更新知识、提升能力"]⟩
theorem rule_78f151ec4977_20 (x : Record) :
    review check_78f151ec4977_20 x = .missing ↔ gap check_78f151ec4977_20 x :=
  missing_iff check_78f151ec4977_20 x
example : tests check_78f151ec4977_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第三十二条（节选）　市和区人民政府应当提高艰苦岗位和农村等基层一线人才保障水平，实施助力乡村教师专业发展、选派科技特派员和特聘农技员等各类人才服务基层项目，鼓励引导人才向艰苦岗位和农村等基层一线流动。
并列三项任务
-/
def check_78f151ec4977_32 : Rule := ⟨"市和区人民政府", "提高艰苦岗位和农村等基层一线人才保障水平", "实施助力乡村教师专业发展、选派科技特派员和特聘农技员等各类人才服务基层项目", ["鼓励引导人才向艰苦岗位和农村等基层一线流动"]⟩
theorem rule_78f151ec4977_32 (x : Record) :
    review check_78f151ec4977_32 x = .missing ↔ gap check_78f151ec4977_32 x :=
  missing_iff check_78f151ec4977_32 x
example : tests check_78f151ec4977_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第三十八条（节选）　国家机关、企业事业单位、社会组织应当建立健全公开、公平、竞争、择优的人才选拔任用制度，发挥人才创造性作用。
并列两项任务
-/
def check_78f151ec4977_38 : Rule := ⟨"国家机关、企业事业单位、社会组织", "建立健全公开、公平、竞争、择优的人才选拔任用制度", "发挥人才创造性作用", []⟩
theorem rule_78f151ec4977_38 (x : Record) :
    review check_78f151ec4977_38 x = .missing ↔ gap check_78f151ec4977_38 x :=
  missing_iff check_78f151ec4977_38 x
example : tests check_78f151ec4977_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第四十五条（节选）　市和区人民政府应当优化人才发展环境，推动建立政府、市场、社会和用人单位共同配合的人才综合服务保障体系。
并列两项任务
-/
def check_78f151ec4977_45 : Rule := ⟨"市和区人民政府", "优化人才发展环境", "推动建立政府、市场、社会和用人单位共同配合的人才综合服务保障体系", []⟩
theorem rule_78f151ec4977_45 (x : Record) :
    review check_78f151ec4977_45 x = .missing ↔ gap check_78f151ec4977_45 x :=
  missing_iff check_78f151ec4977_45 x
example : tests check_78f151ec4977_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第五十一条（节选）　市和区人民政府应当加强知识产权运营服务体系建设，健全完善知识产权交易评估评价、质押融资风险补偿扶持等制度，促进知识产权转移转化。
并列三项任务
-/
def check_78f151ec4977_51 : Rule := ⟨"市和区人民政府", "加强知识产权运营服务体系建设", "健全完善知识产权交易评估评价、质押融资风险补偿扶持等制度", ["促进知识产权转移转化"]⟩
theorem rule_78f151ec4977_51 (x : Record) :
    review check_78f151ec4977_51 x = .missing ↔ gap check_78f151ec4977_51 x :=
  missing_iff check_78f151ec4977_51 x
example : tests check_78f151ec4977_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e351aca
原文节选
第三条（节选）　有关机关、组织应当依法履行职责，做好代表议案的有关工作。
并列两项任务
-/
def check_8b7fb74b7800_3 : Rule := ⟨"有关机关、组织", "依法履行职责", "做好代表议案的有关工作", []⟩
theorem rule_8b7fb74b7800_3 (x : Record) :
    review check_8b7fb74b7800_3 x = .missing ↔ gap check_8b7fb74b7800_3 x :=
  missing_iff check_8b7fb74b7800_3 x
example : tests check_8b7fb74b7800_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第六条（节选）　市和区人大常委会应当加强对规范性文件备案审查工作的组织领导，加强备案审查制度和能力建设，加强备案审查信息化建设，推动健全备案审查统筹协调、衔接联动等工作机制。
并列四项任务
-/
def check_0c36f6d1d318_6 : Rule := ⟨"市和区人大常委会", "加强对规范性文件备案审查工作的组织领导", "加强备案审查制度和能力建设", ["加强备案审查信息化建设", "推动健全备案审查统筹协调、衔接联动等工作机制"]⟩
theorem rule_0c36f6d1d318_6 (x : Record) :
    review check_0c36f6d1d318_6 x = .missing ↔ gap check_0c36f6d1d318_6 x :=
  missing_iff check_0c36f6d1d318_6 x
example : tests check_0c36f6d1d318_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第五十三条（节选）　市和区人大常委会应当加强对本级人民政府、监察委员会、人民法院、人民检察院开展本系统规范性文件备案审查工作的监督，推动有关方面提高规范性文件的制定水平和质量。
并列两项任务
-/
def check_0c36f6d1d318_53 : Rule := ⟨"市和区人大常委会", "加强对本级人民政府、监察委员会、人民法院、人民检察院开展本系统规范性文件备案审查工作的监督", "推动有关方面提高规范性文件的制定水平和质量", []⟩
theorem rule_0c36f6d1d318_53 (x : Record) :
    review check_0c36f6d1d318_53 x = .missing ↔ gap check_0c36f6d1d318_53 x :=
  missing_iff check_0c36f6d1d318_53 x
example : tests check_0c36f6d1d318_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市人民代表大会常务委员会联系市人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7d936420fbd
原文节选
第六条（节选）　常务委员会应当建立健全代表参与地方立法工作制度，扩大代表对地方立法工作的参与，充分发挥代表在地方立法工作中的作用。
并列三项任务
-/
def check_a6680a482672_6 : Rule := ⟨"常务委员会", "建立健全代表参与地方立法工作制度", "扩大代表对地方立法工作的参与", ["充分发挥代表在地方立法工作中的作用"]⟩
theorem rule_a6680a482672_6 (x : Record) :
    review check_a6680a482672_6 x = .missing ↔ gap check_a6680a482672_6 x :=
  missing_iff check_a6680a482672_6 x
example : tests check_a6680a482672_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市人民代表大会常务委员会联系市人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7d936420fbd
原文节选
第七条（节选）　常务委员会应当建立健全代表参与监督工作制度，扩大代表对监督工作的参与，充分发挥代表在监督工作中的作用。
并列三项任务
-/
def check_a6680a482672_7 : Rule := ⟨"常务委员会", "建立健全代表参与监督工作制度", "扩大代表对监督工作的参与", ["充分发挥代表在监督工作中的作用"]⟩
theorem rule_a6680a482672_7 (x : Record) :
    review check_a6680a482672_7 x = .missing ↔ gap check_a6680a482672_7 x :=
  missing_iff check_a6680a482672_7 x
example : tests check_a6680a482672_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第三十一条（节选）　市和区人民政府及其有关部门应当引导创新要素向企业聚集，完善产业技术创新链，健全科技成果转化市场机制和转化体系，提高企业创新活力和核心技术开发能力。
并列四项任务
-/
def check_f1fa9058ea0b_31 : Rule := ⟨"市和区人民政府及其有关部门", "引导创新要素向企业聚集", "完善产业技术创新链", ["健全科技成果转化市场机制和转化体系", "提高企业创新活力和核心技术开发能力"]⟩
theorem rule_f1fa9058ea0b_31 (x : Record) :
    review check_f1fa9058ea0b_31 x = .missing ↔ gap check_f1fa9058ea0b_31 x :=
  missing_iff check_f1fa9058ea0b_31 x
example : tests check_f1fa9058ea0b_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第五十八条（节选）　市和区人民政府应当完善交通基础设施布局，推动区域交通一体化，健全立体式综合交通网络，优化城市交通出行结构，推动绿色交通发展，提升交通运输质量、效率、安全度、便捷度。
并列六项任务
-/
def check_f1fa9058ea0b_58 : Rule := ⟨"市和区人民政府", "完善交通基础设施布局", "推动区域交通一体化", ["健全立体式综合交通网络", "优化城市交通出行结构", "推动绿色交通发展", "提升交通运输质量、效率、安全度、便捷度"]⟩
theorem rule_f1fa9058ea0b_58 (x : Record) :
    review check_f1fa9058ea0b_58 x = .missing ↔ gap check_f1fa9058ea0b_58 x :=
  missing_iff check_f1fa9058ea0b_58 x
example : tests check_f1fa9058ea0b_58 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第九条（节选）　市和区县人民政府应当采取措施，鼓励创办科技型、资源综合利用型、节能环保型等中小企业，支持中小企业发展高新技术产业、战略性新兴产业和现代服务业。
并列三项任务
-/
def check_fd08311c2ccb_9 : Rule := ⟨"市和区县人民政府", "采取措施", "鼓励创办科技型、资源综合利用型、节能环保型等中小企业", ["支持中小企业发展高新技术产业、战略性新兴产业和现代服务业"]⟩
theorem rule_fd08311c2ccb_9 (x : Record) :
    review check_fd08311c2ccb_9 x = .missing ↔ gap check_fd08311c2ccb_9 x :=
  missing_iff check_fd08311c2ccb_9 x
example : tests check_fd08311c2ccb_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第十条（节选）　教育行政管理部门应当鼓励和支持高等学校、职业教育学校开展创业教育，设置创新创业辅导课程，设置模拟创业平台。
并列三项任务
-/
def check_fd08311c2ccb_10 : Rule := ⟨"教育行政管理部门", "鼓励和支持高等学校、职业教育学校开展创业教育", "设置创新创业辅导课程", ["设置模拟创业平台"]⟩
theorem rule_fd08311c2ccb_10 (x : Record) :
    review check_fd08311c2ccb_10 x = .missing ↔ gap check_fd08311c2ccb_10 x :=
  missing_iff check_fd08311c2ccb_10 x
example : tests check_fd08311c2ccb_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第十八条（节选）　市和区县人民政府应当加强对支持企业发展其他专项资金的统筹，支持中小企业发展。
并列两项任务
-/
def check_fd08311c2ccb_18 : Rule := ⟨"市和区县人民政府", "加强对支持企业发展其他专项资金的统筹", "支持中小企业发展", []⟩
theorem rule_fd08311c2ccb_18 (x : Record) :
    review check_fd08311c2ccb_18 x = .missing ↔ gap check_fd08311c2ccb_18 x :=
  missing_iff check_fd08311c2ccb_18 x
example : tests check_fd08311c2ccb_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第三十三条（节选）　市和区县人民政府应当指导和支持各类产业集聚区改造升级公共设施和服务平台，创新管理机制，提升吸纳和承载中小企业的能力。
并列三项任务
-/
def check_fd08311c2ccb_33 : Rule := ⟨"市和区县人民政府", "指导和支持各类产业集聚区改造升级公共设施和服务平台", "创新管理机制", ["提升吸纳和承载中小企业的能力"]⟩
theorem rule_fd08311c2ccb_33 (x : Record) :
    review check_fd08311c2ccb_33 x = .missing ↔ gap check_fd08311c2ccb_33 x :=
  missing_iff check_fd08311c2ccb_33 x
example : tests check_fd08311c2ccb_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192797037a11097
原文节选
第六条（节选）　会展行业组织应当加强行业自律和信用建设，引导会员规范经营，维护会员合法权益，推动行业公平竞争和有序发展。
并列四项任务
-/
def check_cadd6af4b158_6 : Rule := ⟨"会展行业组织", "加强行业自律和信用建设", "引导会员规范经营", ["维护会员合法权益", "推动行业公平竞争和有序发展"]⟩
theorem rule_cadd6af4b158_6 (x : Record) :
    review check_cadd6af4b158_6 x = .missing ↔ gap check_cadd6af4b158_6 x :=
  missing_iff check_cadd6af4b158_6 x
example : tests check_cadd6af4b158_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第十七条（节选）　市和区县人民政府及其有关部门应当加强电子商务产业集聚区建设，建立电子商务公共服务平台，完善基础网络、数据中心、技术研发等信息化基础设施。
并列三项任务
-/
def check_40171d116b14_17 : Rule := ⟨"市和区县人民政府及其有关部门", "加强电子商务产业集聚区建设", "建立电子商务公共服务平台", ["完善基础网络、数据中心、技术研发等信息化基础设施"]⟩
theorem rule_40171d116b14_17 (x : Record) :
    review check_40171d116b14_17 x = .missing ↔ gap check_40171d116b14_17 x :=
  missing_iff check_40171d116b14_17 x
example : tests check_40171d116b14_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第二十二条（节选）　市人民政府应当整合各种会展资源，统筹本市会展场馆建设，完善各类配套设施，提供有效公共服务。
并列四项任务
-/
def check_40171d116b14_22 : Rule := ⟨"市人民政府", "整合各种会展资源", "统筹本市会展场馆建设", ["完善各类配套设施", "提供有效公共服务"]⟩
theorem rule_40171d116b14_22 (x : Record) :
    review check_40171d116b14_22 x = .missing ↔ gap check_40171d116b14_22 x :=
  missing_iff check_40171d116b14_22 x
example : tests check_40171d116b14_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第四十三条（节选）　市电力部门应当采取有效措施，组织、推动供电企业为大数据企业提供用电保障。
并列两项任务
-/
def check_2523c83fab3b_43 : Rule := ⟨"市电力部门", "采取有效措施", "组织、推动供电企业为大数据企业提供用电保障", []⟩
theorem rule_2523c83fab3b_43 (x : Record) :
    review check_2523c83fab3b_43 x = .missing ↔ gap check_2523c83fab3b_43 x :=
  missing_iff check_2523c83fab3b_43 x
example : tests check_2523c83fab3b_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第五十条（节选）　数据采集、存储、清洗、开发、应用、交易、发布、服务单位应当建立数据安全防护管理制度，制定数据安全应急预案，并定期开展安全评测、风险评估和应急演练；
并列三项任务
-/
def check_2523c83fab3b_50 : Rule := ⟨"数据采集、存储、清洗、开发、应用、交易、发布、服务单位", "建立数据安全防护管理制度", "制定数据安全应急预案", ["并定期开展安全评测、风险评估和应急演练"]⟩
theorem rule_2523c83fab3b_50 (x : Record) :
    review check_2523c83fab3b_50 x = .missing ↔ gap check_2523c83fab3b_50 x :=
  missing_iff check_2523c83fab3b_50 x
example : tests check_2523c83fab3b_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第六条（节选）　市人民政府应当加强对天开高教科创园建设和发展的组织领导，建立健全协调机制，统筹协调天开高教科创园建设和发展中的重大问题；
并列三项任务
-/
def check_02801c824f6b_6 : Rule := ⟨"市人民政府", "加强对天开高教科创园建设和发展的组织领导", "建立健全协调机制", ["统筹协调天开高教科创园建设和发展中的重大问题"]⟩
theorem rule_02801c824f6b_6 (x : Record) :
    review check_02801c824f6b_6 x = .missing ↔ gap check_02801c824f6b_6 x :=
  missing_iff check_02801c824f6b_6 x
example : tests check_02801c824f6b_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第七条（节选）　市教育部门应当推动高等学校学科专业调整与产业发展联动，支持高等学校科技成果转化及师生在天开高教科创园创新创业。
并列两项任务
-/
def check_02801c824f6b_7 : Rule := ⟨"市教育部门", "推动高等学校学科专业调整与产业发展联动", "支持高等学校科技成果转化及师生在天开高教科创园创新创业", []⟩
theorem rule_02801c824f6b_7 (x : Record) :
    review check_02801c824f6b_7 x = .missing ↔ gap check_02801c824f6b_7 x :=
  missing_iff check_02801c824f6b_7 x
example : tests check_02801c824f6b_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第十四条（节选）　市人民政府及有关部门应当支持天开高教科创园各类创新主体围绕重要国际科学前沿和国家战略需求，开展跨学科、面向未来的科学研究，提升原始创新能力。
并列三项任务
-/
def check_02801c824f6b_14 : Rule := ⟨"市人民政府及有关部门", "支持天开高教科创园各类创新主体围绕重要国际科学前沿和国家战略需求", "开展跨学科、面向未来的科学研究", ["提升原始创新能力"]⟩
theorem rule_02801c824f6b_14 (x : Record) :
    review check_02801c824f6b_14 x = .missing ↔ gap check_02801c824f6b_14 x :=
  missing_iff check_02801c824f6b_14 x
example : tests check_02801c824f6b_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第三十一条（节选）　市和区人民政府及有关部门应当加大科技成果转化应用场景建设和开放力度，加强应用场景和企业关键核心技术供需衔接匹配，促进天开高教科创园科技成果场景验证和产业化应用。
并列三项任务
-/
def check_02801c824f6b_31 : Rule := ⟨"市和区人民政府及有关部门", "加大科技成果转化应用场景建设和开放力度", "加强应用场景和企业关键核心技术供需衔接匹配", ["促进天开高教科创园科技成果场景验证和产业化应用"]⟩
theorem rule_02801c824f6b_31 (x : Record) :
    review check_02801c824f6b_31 x = .missing ↔ gap check_02801c824f6b_31 x :=
  missing_iff check_02801c824f6b_31 x
example : tests check_02801c824f6b_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第四十七条（节选）　市国有资产监督管理等部门应当创新国有资本参与创业投资的方式，鼓励国有创投基金投资天开高教科创园企业。
并列两项任务
-/
def check_02801c824f6b_47 : Rule := ⟨"市国有资产监督管理等部门", "创新国有资本参与创业投资的方式", "鼓励国有创投基金投资天开高教科创园企业", []⟩
theorem rule_02801c824f6b_47 (x : Record) :
    review check_02801c824f6b_47 x = .missing ↔ gap check_02801c824f6b_47 x :=
  missing_iff check_02801c824f6b_47 x
example : tests check_02801c824f6b_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第四十九条（节选）　市知识产权等部门应当支持天开高教科创园打造知识产权服务高地，建设贯穿知识产权创造、运用、保护、管理、服务全链条的知识产权公共服务平台。
并列两项任务
-/
def check_02801c824f6b_49 : Rule := ⟨"市知识产权等部门", "支持天开高教科创园打造知识产权服务高地", "建设贯穿知识产权创造、运用、保护、管理、服务全链条的知识产权公共服务平台", []⟩
theorem rule_02801c824f6b_49 (x : Record) :
    review check_02801c824f6b_49 x = .missing ↔ gap check_02801c824f6b_49 x :=
  missing_iff check_02801c824f6b_49 x
example : tests check_02801c824f6b_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第十条（节选）　市和区人民政府及有关部门应当采取措施，构建智能制造科技创新体系，推动跨学科、跨领域融合创新，加强关键核心技术攻关，推动系统集成技术加速突破，提升智能制造创新效能。
并列六项任务
-/
def check_e318fffd971c_10 : Rule := ⟨"市和区人民政府及有关部门", "采取措施", "构建智能制造科技创新体系", ["推动跨学科、跨领域融合创新", "加强关键核心技术攻关", "推动系统集成技术加速突破", "提升智能制造创新效能"]⟩
theorem rule_e318fffd971c_10 (x : Record) :
    review check_e318fffd971c_10 x = .missing ↔ gap check_e318fffd971c_10 x :=
  missing_iff check_e318fffd971c_10 x
example : tests check_e318fffd971c_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第十四条（节选）　市和区人民政府及有关部门应当支持工业知识软件化和架构开源化，推动工业软件云化部署，支持重大项目和骨干企业开展安全可控工业软件应用示范。
并列三项任务
-/
def check_e318fffd971c_14 : Rule := ⟨"市和区人民政府及有关部门", "支持工业知识软件化和架构开源化", "推动工业软件云化部署", ["支持重大项目和骨干企业开展安全可控工业软件应用示范"]⟩
theorem rule_e318fffd971c_14 (x : Record) :
    review check_e318fffd971c_14 x = .missing ↔ gap check_e318fffd971c_14 x :=
  missing_iff check_e318fffd971c_14 x
example : tests check_e318fffd971c_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第十七条（节选）　市和区人民政府及有关部门应当采取措施，鼓励企业加大技术改造投入力度，推进新兴技术与制造全过程、全要素深度融合。
并列三项任务
-/
def check_e318fffd971c_17 : Rule := ⟨"市和区人民政府及有关部门", "采取措施", "鼓励企业加大技术改造投入力度", ["推进新兴技术与制造全过程、全要素深度融合"]⟩
theorem rule_e318fffd971c_17 (x : Record) :
    review check_e318fffd971c_17 x = .missing ↔ gap check_e318fffd971c_17 x :=
  missing_iff check_e318fffd971c_17 x
example : tests check_e318fffd971c_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第二十二条（节选）　工业和信息化等有关部门应当加强智能制造标准的宣传、培训和推广，指导和支持企业应用智能制造标准。
并列两项任务
-/
def check_e318fffd971c_22 : Rule := ⟨"工业和信息化等有关部门", "加强智能制造标准的宣传、培训和推广", "指导和支持企业应用智能制造标准", []⟩
theorem rule_e318fffd971c_22 (x : Record) :
    review check_e318fffd971c_22 x = .missing ↔ gap check_e318fffd971c_22 x :=
  missing_iff check_e318fffd971c_22 x
example : tests check_e318fffd971c_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第二十三条（节选）　市和区人民政府及有关部门应当采取措施，推进工业互联网、物联网、新一代移动通信网络等新型网络基础设施建设，加强工业数据中心、智能计算中心等算力基础设施建设。
并列三项任务
-/
def check_e318fffd971c_23 : Rule := ⟨"市和区人民政府及有关部门", "采取措施", "推进工业互联网、物联网、新一代移动通信网络等新型网络基础设施建设", ["加强工业数据中心、智能计算中心等算力基础设施建设"]⟩
theorem rule_e318fffd971c_23 (x : Record) :
    review check_e318fffd971c_23 x = .missing ↔ gap check_e318fffd971c_23 x :=
  missing_iff check_e318fffd971c_23 x
example : tests check_e318fffd971c_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第二十五条（节选）　市和区人民政府及有关部门应当提升智能制造安全保障能力，加快构建工业信息安全防护体系，强化数据信息保护，实施网络安全分级分类管理，完善工控信息安全监测预警网络，健全工业互联网安全技术监测服务体系。
并列六项任务
-/
def check_e318fffd971c_25 : Rule := ⟨"市和区人民政府及有关部门", "提升智能制造安全保障能力", "加快构建工业信息安全防护体系", ["强化数据信息保护", "实施网络安全分级分类管理", "完善工控信息安全监测预警网络", "健全工业互联网安全技术监测服务体系"]⟩
theorem rule_e318fffd971c_25 (x : Record) :
    review check_e318fffd971c_25 x = .missing ↔ gap check_e318fffd971c_25 x :=
  missing_iff check_e318fffd971c_25 x
example : tests check_e318fffd971c_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第二十七条（节选）　市和区人民政府及有关部门应当引导和支持行业协会、产业联盟等开展智能制造相关技术推广、组织职业技能培训、提供咨询服务，鼓励开展创业孵化、投资融资、法律服务、产权交易等服务。
并列两项任务
-/
def check_e318fffd971c_27 : Rule := ⟨"市和区人民政府及有关部门", "引导和支持行业协会、产业联盟等开展智能制造相关技术推广、组织职业技能培训、提供咨询服务", "鼓励开展创业孵化、投资融资、法律服务、产权交易等服务", []⟩
theorem rule_e318fffd971c_27 (x : Record) :
    review check_e318fffd971c_27 x = .missing ↔ gap check_e318fffd971c_27 x :=
  missing_iff check_e318fffd971c_27 x
example : tests check_e318fffd971c_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第十一条（节选）　市和区人民政府应当加强智能网联汽车相关知识产权保护，支持企业开展品牌建设、知识产权快速维权等活动，维护知识产权权利人和相关权利人的合法权益。
并列三项任务
-/
def check_2deb94a4c7e5_11 : Rule := ⟨"市和区人民政府", "加强智能网联汽车相关知识产权保护", "支持企业开展品牌建设、知识产权快速维权等活动", ["维护知识产权权利人和相关权利人的合法权益"]⟩
theorem rule_2deb94a4c7e5_11 (x : Record) :
    review check_2deb94a4c7e5_11 x = .missing ↔ gap check_2deb94a4c7e5_11 x :=
  missing_iff check_2deb94a4c7e5_11 x
example : tests check_2deb94a4c7e5_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进海水淡化产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e6c008bee6910
原文节选
第六条（节选）　市和相关区人民政府、有关单位应当开展海水淡化利用的宣传教育和科学普及活动，提升公众对海水淡化水的认知度和接受度。
并列两项任务
-/
def check_7dd19bbaff8f_6 : Rule := ⟨"市和相关区人民政府、有关单位", "开展海水淡化利用的宣传教育和科学普及活动", "提升公众对海水淡化水的认知度和接受度", []⟩
theorem rule_7dd19bbaff8f_6 (x : Record) :
    review check_7dd19bbaff8f_6 x = .missing ↔ gap check_7dd19bbaff8f_6 x :=
  missing_iff check_7dd19bbaff8f_6 x
example : tests check_7dd19bbaff8f_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进海水淡化产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e6c008bee6910
原文节选
第九条（节选）　市和相关区人民政府及有关部门应当强化海水淡化关键核心材料、部件和成套装备的首台（套）推广应用的支持力度，推动突破关键核心装备制造瓶颈。
并列两项任务
-/
def check_7dd19bbaff8f_9 : Rule := ⟨"市和相关区人民政府及有关部门", "强化海水淡化关键核心材料、部件和成套装备的首台（套）推广应用的支持力度", "推动突破关键核心装备制造瓶颈", []⟩
theorem rule_7dd19bbaff8f_9 (x : Record) :
    review check_7dd19bbaff8f_9 x = .missing ↔ gap check_7dd19bbaff8f_9 x :=
  missing_iff check_7dd19bbaff8f_9 x
example : tests check_7dd19bbaff8f_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第十二条（节选）　市知识产权部门应当完善专利信息服务平台，开展专利信息数据检索、加工和分析，推动专利运用。
并列三项任务
-/
def check_6fa23c517bf7_12 : Rule := ⟨"市知识产权部门", "完善专利信息服务平台", "开展专利信息数据检索、加工和分析", ["推动专利运用"]⟩
theorem rule_6fa23c517bf7_12 (x : Record) :
    review check_6fa23c517bf7_12 x = .missing ↔ gap check_6fa23c517bf7_12 x :=
  missing_iff check_6fa23c517bf7_12 x
example : tests check_6fa23c517bf7_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第十条（节选）　发展改革、市场监管、人民银行等部门应当加强社会信用体系建设，建立完善全市统一的信用信息系统，健全守信联合激励和失信联合惩戒机制，提高全社会诚信意识和信用水平。
并列四项任务
-/
def check_11b3d906f18f_10 : Rule := ⟨"发展改革、市场监管、人民银行等部门", "加强社会信用体系建设", "建立完善全市统一的信用信息系统", ["健全守信联合激励和失信联合惩戒机制", "提高全社会诚信意识和信用水平"]⟩
theorem rule_11b3d906f18f_10 (x : Record) :
    review check_11b3d906f18f_10 x = .missing ↔ gap check_11b3d906f18f_10 x :=
  missing_iff check_11b3d906f18f_10 x
example : tests check_11b3d906f18f_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第十二条（节选）　科技部门应当制定科普工作的总体规划和工作计划，普及科学知识、弘扬科学精神、传播科学思想、倡导科学方法。
并列两项任务
-/
def check_11b3d906f18f_12 : Rule := ⟨"科技部门", "制定科普工作的总体规划和工作计划", "普及科学知识、弘扬科学精神、传播科学思想、倡导科学方法", []⟩
theorem rule_11b3d906f18f_12 (x : Record) :
    review check_11b3d906f18f_12 x = .missing ↔ gap check_11b3d906f18f_12 x :=
  missing_iff check_11b3d906f18f_12 x
example : tests check_11b3d906f18f_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第十六条（节选）　民政部门应当加强对社区工作的指导推动，提升社区治理水平，推进美丽社区建设；
并列三项任务
-/
def check_11b3d906f18f_16 : Rule := ⟨"民政部门", "加强对社区工作的指导推动", "提升社区治理水平", ["推进美丽社区建设"]⟩
theorem rule_11b3d906f18f_16 (x : Record) :
    review check_11b3d906f18f_16 x = .missing ↔ gap check_11b3d906f18f_16 x :=
  missing_iff check_11b3d906f18f_16 x
example : tests check_11b3d906f18f_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第二十二条（节选）　卫生健康部门应当加强全民健康教育，普及卫生和健康知识；
并列两项任务
-/
def check_11b3d906f18f_22 : Rule := ⟨"卫生健康部门", "加强全民健康教育", "普及卫生和健康知识", []⟩
theorem rule_11b3d906f18f_22 (x : Record) :
    review check_11b3d906f18f_22 x = .missing ↔ gap check_11b3d906f18f_22 x :=
  missing_iff check_11b3d906f18f_22 x
example : tests check_11b3d906f18f_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第二十三条（节选）　交通运输部门应当加强对地铁、公共汽车、出租车、网约车、共享单车等公共交通工具运营单位的监督管理，提高从业者职业操守和文明素质，提升文明服务水平。
并列三项任务
-/
def check_11b3d906f18f_23 : Rule := ⟨"交通运输部门", "加强对地铁、公共汽车、出租车、网约车、共享单车等公共交通工具运营单位的监督管理", "提高从业者职业操守和文明素质", ["提升文明服务水平"]⟩
theorem rule_11b3d906f18f_23 (x : Record) :
    review check_11b3d906f18f_23 x = .missing ↔ gap check_11b3d906f18f_23 x :=
  missing_iff check_11b3d906f18f_23 x
example : tests check_11b3d906f18f_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第二十四条（节选）　体育部门应当落实全民健身计划，推进公共体育设施建设和开放，加强社会体育组织建设，提高全民身体素质和健康水平。
并列四项任务
-/
def check_11b3d906f18f_24 : Rule := ⟨"体育部门", "落实全民健身计划", "推进公共体育设施建设和开放", ["加强社会体育组织建设", "提高全民身体素质和健康水平"]⟩
theorem rule_11b3d906f18f_24 (x : Record) :
    review check_11b3d906f18f_24 x = .missing ↔ gap check_11b3d906f18f_24 x :=
  missing_iff check_11b3d906f18f_24 x
example : tests check_11b3d906f18f_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第二十二条（节选）　体育主管部门及有关社会组织应当推广适合老年人的科学健身方法，开展适合老年人特点的健身赛事和其他健身活动。
并列两项任务
-/
def check_ccea61a72eec_22 : Rule := ⟨"体育主管部门及有关社会组织", "推广适合老年人的科学健身方法", "开展适合老年人特点的健身赛事和其他健身活动", []⟩
theorem rule_ccea61a72eec_22 (x : Record) :
    review check_ccea61a72eec_22 x = .missing ↔ gap check_ccea61a72eec_22 x :=
  missing_iff check_ccea61a72eec_22 x
example : tests check_ccea61a72eec_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第二十六条（节选）　市和区人民政府应当加强全民健身场地设施规划、建设和管理，发挥全民健身场地设施功能，提高综合利用率。
并列三项任务
-/
def check_ccea61a72eec_26 : Rule := ⟨"市和区人民政府", "加强全民健身场地设施规划、建设和管理", "发挥全民健身场地设施功能", ["提高综合利用率"]⟩
theorem rule_ccea61a72eec_26 (x : Record) :
    review check_ccea61a72eec_26 x = .missing ↔ gap check_ccea61a72eec_26 x :=
  missing_iff check_ccea61a72eec_26 x
example : tests check_ccea61a72eec_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661829cb383e
原文节选
第五条（节选）　文化和旅游部门应当发挥公共图书馆的阅读推广主渠道作用，做好全民阅读工作。
并列两项任务
-/
def check_9bfd96fc31c7_5 : Rule := ⟨"文化和旅游部门", "发挥公共图书馆的阅读推广主渠道作用", "做好全民阅读工作", []⟩
theorem rule_9bfd96fc31c7_5 (x : Record) :
    review check_9bfd96fc31c7_5 x = .missing ↔ gap check_9bfd96fc31c7_5 x :=
  missing_iff check_9bfd96fc31c7_5 x
example : tests check_9bfd96fc31c7_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第六条（节选）　市和区人民政府应当建立公共文化服务综合协调机制，统筹、协调、指导、推动本行政区域内的公共文化服务工作。
并列两项任务
-/
def check_41fc1e2ce7db_6 : Rule := ⟨"市和区人民政府", "建立公共文化服务综合协调机制", "统筹、协调、指导、推动本行政区域内的公共文化服务工作", []⟩
theorem rule_41fc1e2ce7db_6 (x : Record) :
    review check_41fc1e2ce7db_6 x = .missing ↔ gap check_41fc1e2ce7db_6 x :=
  missing_iff check_41fc1e2ce7db_6 x
example : tests check_41fc1e2ce7db_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第十八条（节选）　公共文化设施管理单位应当制定设施管理规定，加强设施经常性维护管理并做好记录，保障公共文化设施的正常使用和运转。
并列三项任务
-/
def check_41fc1e2ce7db_18 : Rule := ⟨"公共文化设施管理单位", "制定设施管理规定", "加强设施经常性维护管理并做好记录", ["保障公共文化设施的正常使用和运转"]⟩
theorem rule_41fc1e2ce7db_18 (x : Record) :
    review check_41fc1e2ce7db_18 x = .missing ↔ gap check_41fc1e2ce7db_18 x :=
  missing_iff check_41fc1e2ce7db_18 x
example : tests check_41fc1e2ce7db_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第三十一条（节选）　区人民政府应当建立以区文化馆、公共图书馆为总馆、乡镇（街道）基层综合性文化服务中心为分馆、村（社区）基层综合性文化服务中心为服务点的总分馆制，完善数字化、网络化服务体系和资源调配体系，促进公共文化服务向城乡基层延伸。
并列三项任务
-/
def check_41fc1e2ce7db_31 : Rule := ⟨"区人民政府", "建立以区文化馆、公共图书馆为总馆、乡镇（街道）基层综合性文化服务中心为分馆、村（社区）基层综合性文化服务中心为服务点的总分馆制", "完善数字化、网络化服务体系和资源调配体系", ["促进公共文化服务向城乡基层延伸"]⟩
theorem rule_41fc1e2ce7db_31 (x : Record) :
    review check_41fc1e2ce7db_31 x = .missing ↔ gap check_41fc1e2ce7db_31 x :=
  missing_iff check_41fc1e2ce7db_31 x
example : tests check_41fc1e2ce7db_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第四十一条（节选）　市人民政府应当建立公共文化服务工作定期考核机制和公众满意度测评机制，加强对区人民政府公共文化服务工作的考核。
并列两项任务
-/
def check_41fc1e2ce7db_41 : Rule := ⟨"市人民政府", "建立公共文化服务工作定期考核机制和公众满意度测评机制", "加强对区人民政府公共文化服务工作的考核", []⟩
theorem rule_41fc1e2ce7db_41 (x : Record) :
    review check_41fc1e2ce7db_41 x = .missing ↔ gap check_41fc1e2ce7db_41 x :=
  missing_iff check_41fc1e2ce7db_41 x
example : tests check_41fc1e2ce7db_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第五十一条（节选）　文化主管部门和其他有关部门应当加强对文化志愿服务活动的指导，建立文化志愿者招募、管理评价、教育培训和激励机制，规范和促进文化志愿服务活动，保障文化志愿服务组织和志愿者的合法权益。
并列四项任务
-/
def check_41fc1e2ce7db_51 : Rule := ⟨"文化主管部门和其他有关部门", "加强对文化志愿服务活动的指导", "建立文化志愿者招募、管理评价、教育培训和激励机制", ["规范和促进文化志愿服务活动", "保障文化志愿服务组织和志愿者的合法权益"]⟩
theorem rule_41fc1e2ce7db_51 (x : Record) :
    review check_41fc1e2ce7db_51 x = .missing ↔ gap check_41fc1e2ce7db_51 x :=
  missing_iff check_41fc1e2ce7db_51 x
example : tests check_41fc1e2ce7db_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第三十二条（节选）　公路管理部门和公安交通管理部门应当健全治理超限超载联合执法协作机制，开展联合执法。
并列两项任务
-/
def check_14204e7dde11_32 : Rule := ⟨"公路管理部门和公安交通管理部门", "健全治理超限超载联合执法协作机制", "开展联合执法", []⟩
theorem rule_14204e7dde11_32 (x : Record) :
    review check_14204e7dde11_32 x = .missing ↔ gap check_14204e7dde11_32 x :=
  missing_iff check_14204e7dde11_32 x
example : tests check_14204e7dde11_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第四十条（节选）　市交通运输主管部门应当建立收费公路联网收费结算和协调管理机制，实施联网收费监督管理。
并列两项任务
-/
def check_14204e7dde11_40 : Rule := ⟨"市交通运输主管部门", "建立收费公路联网收费结算和协调管理机制", "实施联网收费监督管理", []⟩
theorem rule_14204e7dde11_40 (x : Record) :
    review check_14204e7dde11_40 x = .missing ↔ gap check_14204e7dde11_40 x :=
  missing_iff check_14204e7dde11_40 x
example : tests check_14204e7dde11_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第二十条（节选）　乡镇人民政府、街道办事处以及村民委员会、居民委员会应当建立社区、社会组织、社会工作者联动机制，开展居家社区养老服务；
并列两项任务
-/
def check_c1f051990a50_20 : Rule := ⟨"乡镇人民政府、街道办事处以及村民委员会、居民委员会", "建立社区、社会组织、社会工作者联动机制", "开展居家社区养老服务", []⟩
theorem rule_c1f051990a50_20 (x : Record) :
    review check_c1f051990a50_20 x = .missing ↔ gap check_c1f051990a50_20 x :=
  missing_iff check_c1f051990a50_20 x
example : tests check_c1f051990a50_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市农药管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc097369329b
原文节选
第三十八条（节选）　农药监督管理机构应当设置投诉电话，受理举报。
并列两项任务
-/
def check_adb92337add6_38 : Rule := ⟨"农药监督管理机构", "设置投诉电话", "受理举报", []⟩
theorem rule_adb92337add6_38 (x : Record) :
    review check_adb92337add6_38 x = .missing ↔ gap check_adb92337add6_38 x :=
  missing_iff check_adb92337add6_38 x
example : tests check_adb92337add6_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580
原文节选
第四十二条（节选）　市人民政府应当确定并公布道路运输的动物进入本市的指定通道，设置引导标志；
并列两项任务
-/
def check_1be1187dbca8_42 : Rule := ⟨"市人民政府", "确定并公布道路运输的动物进入本市的指定通道", "设置引导标志", []⟩
theorem rule_1be1187dbca8_42 (x : Record) :
    review check_1be1187dbca8_42 x = .missing ↔ gap check_1be1187dbca8_42 x :=
  missing_iff check_1be1187dbca8_42 x
example : tests check_1be1187dbca8_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第五条（节选）　市和区、县人民政府应当督促有关部门依法履行职责，协调解决医疗纠纷处置工作中的重大问题。
并列两项任务
-/
def check_d66391822e46_5 : Rule := ⟨"市和区、县人民政府", "督促有关部门依法履行职责", "协调解决医疗纠纷处置工作中的重大问题", []⟩
theorem rule_d66391822e46_5 (x : Record) :
    review check_d66391822e46_5 x = .missing ↔ gap check_d66391822e46_5 x :=
  missing_iff check_d66391822e46_5 x
example : tests check_d66391822e46_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市医院安全秩序管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
原文节选
第四条（节选）　市、区人民政府应当加强对本行政区域内医院安全秩序管理工作的领导，协调、解决医院安全秩序管理工作中的重大问题。
并列两项任务
-/
def check_2fec6f709158_4 : Rule := ⟨"市、区人民政府", "加强对本行政区域内医院安全秩序管理工作的领导", "协调、解决医院安全秩序管理工作中的重大问题", []⟩
theorem rule_2fec6f709158_4 (x : Record) :
    review check_2fec6f709158_4 x = .missing ↔ gap check_2fec6f709158_4 x :=
  missing_iff check_2fec6f709158_4 x
example : tests check_2fec6f709158_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第四十六条（节选）　区人民政府应当定期开展历史文化名城保护区级评估工作，评估结果报送市规划资源部门、市文化和旅游部门。
并列两项任务
-/
def check_cb0a147a2168_46 : Rule := ⟨"区人民政府", "定期开展历史文化名城保护区级评估工作", "评估结果报送市规划资源部门、市文化和旅游部门", []⟩
theorem rule_cb0a147a2168_46 (x : Record) :
    review check_cb0a147a2168_46 x = .missing ↔ gap check_cb0a147a2168_46 x :=
  missing_iff check_cb0a147a2168_46 x
example : tests check_cb0a147a2168_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文节选
第六条（节选）　商务部门应当制定餐饮行业反食品浪费的制度和规范，推动将反食品浪费纳入餐饮行业地方标准；
并列两项任务
-/
def check_6a6e1f1f0643_6 : Rule := ⟨"商务部门", "制定餐饮行业反食品浪费的制度和规范", "推动将反食品浪费纳入餐饮行业地方标准", []⟩
theorem rule_6a6e1f1f0643_6 (x : Record) :
    review check_6a6e1f1f0643_6 x = .missing ↔ gap check_6a6e1f1f0643_6 x :=
  missing_iff check_6a6e1f1f0643_6 x
example : tests check_6a6e1f1f0643_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第二十六条（节选）　各有关部门应当加强城市更新项目质量安全监管，监督落实质量安全责任。
并列两项任务
-/
def check_b8083ba54a43_26 : Rule := ⟨"各有关部门", "加强城市更新项目质量安全监管", "监督落实质量安全责任", []⟩
theorem rule_b8083ba54a43_26 (x : Record) :
    review check_b8083ba54a43_26 x = .missing ↔ gap check_b8083ba54a43_26 x :=
  missing_iff check_b8083ba54a43_26 x
example : tests check_b8083ba54a43_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第六条（节选）　市和区人民政府应当鼓励、支持城镇排水和再生水利用科学技术研究，推广应用先进适用的技术、工艺、设备和材料，促进源头减排、污水的再生利用和污泥、雨水的资源化利用，提高城镇排水和再生水利用能力。
并列四项任务
-/
def check_4973dc53ebc4_6 : Rule := ⟨"市和区人民政府", "鼓励、支持城镇排水和再生水利用科学技术研究", "推广应用先进适用的技术、工艺、设备和材料", ["促进源头减排、污水的再生利用和污泥、雨水的资源化利用", "提高城镇排水和再生水利用能力"]⟩
theorem rule_4973dc53ebc4_6 (x : Record) :
    review check_4973dc53ebc4_6 x = .missing ↔ gap check_4973dc53ebc4_6 x :=
  missing_iff check_4973dc53ebc4_6 x
example : tests check_4973dc53ebc4_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第三十五条（节选）　市和区人民政府及其文化和旅游、体育等部门应当促进大运河文化和体育融合发展，完善健身休闲设施，开展马拉松、健步走等体育活动。
并列三项任务
-/
def check_3456a7933764_35 : Rule := ⟨"市和区人民政府及其文化和旅游、体育等部门", "促进大运河文化和体育融合发展", "完善健身休闲设施", ["开展马拉松、健步走等体育活动"]⟩
theorem rule_3456a7933764_35 (x : Record) :
    review check_3456a7933764_35 x = .missing ↔ gap check_3456a7933764_35 x :=
  missing_iff check_3456a7933764_35 x
example : tests check_3456a7933764_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第二十六条（节选）　教育行政部门、卫生健康部门应当加强对幼儿园保育教育人员的培训，制定培训计划，组织开展多种形式的免费培训，提高其职业道德水平和保育、教育能力。
并列四项任务
-/
def check_14e681cbdce0_26 : Rule := ⟨"教育行政部门、卫生健康部门", "加强对幼儿园保育教育人员的培训", "制定培训计划", ["组织开展多种形式的免费培训", "提高其职业道德水平和保育、教育能力"]⟩
theorem rule_14e681cbdce0_26 (x : Record) :
    review check_14e681cbdce0_26 x = .missing ↔ gap check_14e681cbdce0_26 x :=
  missing_iff check_14e681cbdce0_26 x
example : tests check_14e681cbdce0_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第三十八条（节选）　学生的监护人应当履行法定监护责任，加强对学生在日常生活中的安全教育；
并列两项任务
-/
def check_3812ede41d41_38 : Rule := ⟨"学生的监护人", "履行法定监护责任", "加强对学生在日常生活中的安全教育", []⟩
theorem rule_3812ede41d41_38 (x : Record) :
    review check_3812ede41d41_38 x = .missing ↔ gap check_3812ede41d41_38 x :=
  missing_iff check_3812ede41d41_38 x
example : tests check_3812ede41d41_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第三十条（节选）　市和区、县教育行政部门应当完善教师培训制度，制定教师培训计划，定期组织教师培训。
并列三项任务
-/
def check_a5d0d9d206bc_30 : Rule := ⟨"市和区、县教育行政部门", "完善教师培训制度", "制定教师培训计划", ["定期组织教师培训"]⟩
theorem rule_a5d0d9d206bc_30 (x : Record) :
    review check_a5d0d9d206bc_30 x = .missing ↔ gap check_a5d0d9d206bc_30 x :=
  missing_iff check_a5d0d9d206bc_30 x
example : tests check_a5d0d9d206bc_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第三十二条（节选）　市教育行政部门应当指导并推动校长、教师的交流，制定政策引导校长、教师跨区、县交流。
并列两项任务
-/
def check_a5d0d9d206bc_32 : Rule := ⟨"市教育行政部门", "指导并推动校长、教师的交流", "制定政策引导校长、教师跨区、县交流", []⟩
theorem rule_a5d0d9d206bc_32 (x : Record) :
    review check_a5d0d9d206bc_32 x = .missing ↔ gap check_a5d0d9d206bc_32 x :=
  missing_iff check_a5d0d9d206bc_32 x
example : tests check_a5d0d9d206bc_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第四十五条（节选）　市人民政府应当加大对农村地区和财力薄弱地区义务教育经费的转移支付，支持和引导区、县人民政府增加对义务教育的投入。
并列两项任务
-/
def check_a5d0d9d206bc_45 : Rule := ⟨"市人民政府", "加大对农村地区和财力薄弱地区义务教育经费的转移支付", "支持和引导区、县人民政府增加对义务教育的投入", []⟩
theorem rule_a5d0d9d206bc_45 (x : Record) :
    review check_a5d0d9d206bc_45 x = .missing ↔ gap check_a5d0d9d206bc_45 x :=
  missing_iff check_a5d0d9d206bc_45 x
example : tests check_a5d0d9d206bc_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第四十一条（节选）　市和区人民代表大会常务委员会应当采取多种方式同本级人民代表大会代表保持联系，建立健全常务委员会组成人员、各专门委员会和常务委员会办事机构、工作机构联系代表的工作机制，扩大代表对立法、监督等各项工作的参与。
并列三项任务
-/
def check_05ecc0f8c64e_41 : Rule := ⟨"市和区人民代表大会常务委员会", "采取多种方式同本级人民代表大会代表保持联系", "建立健全常务委员会组成人员、各专门委员会和常务委员会办事机构、工作机构联系代表的工作机制", ["扩大代表对立法、监督等各项工作的参与"]⟩
theorem rule_05ecc0f8c64e_41 (x : Record) :
    review check_05ecc0f8c64e_41 x = .missing ↔ gap check_05ecc0f8c64e_41 x :=
  missing_iff check_05ecc0f8c64e_41 x
example : tests check_05ecc0f8c64e_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第十二条（节选）　各级国家农业技术推广机构应当建立健全岗位责任制，实行绩效管理；
并列两项任务
-/
def check_dbe5e9489fa4_12 : Rule := ⟨"各级国家农业技术推广机构", "建立健全岗位责任制", "实行绩效管理", []⟩
theorem rule_dbe5e9489fa4_12 (x : Record) :
    review check_dbe5e9489fa4_12 x = .missing ↔ gap check_dbe5e9489fa4_12 x :=
  missing_iff check_dbe5e9489fa4_12 x
example : tests check_dbe5e9489fa4_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第十三条（节选）　乡镇人民政府应当支持乡镇国家农业技术推广机构开展工作，提供必要的工作条件。
并列两项任务
-/
def check_dbe5e9489fa4_13 : Rule := ⟨"乡镇人民政府", "支持乡镇国家农业技术推广机构开展工作", "提供必要的工作条件", []⟩
theorem rule_dbe5e9489fa4_13 (x : Record) :
    review check_dbe5e9489fa4_13 x = .missing ↔ gap check_dbe5e9489fa4_13 x :=
  missing_iff check_dbe5e9489fa4_13 x
example : tests check_dbe5e9489fa4_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第二十一条（节选）　各级国家农业技术推广机构应当采取下乡、进村、入户、电话咨询、互联网等多种形式，提供农业技术、政策、信息等推广服务。
并列两项任务
-/
def check_dbe5e9489fa4_21 : Rule := ⟨"各级国家农业技术推广机构", "采取下乡、进村、入户、电话咨询、互联网等多种形式", "提供农业技术、政策、信息等推广服务", []⟩
theorem rule_dbe5e9489fa4_21 (x : Record) :
    review check_dbe5e9489fa4_21 x = .missing ↔ gap check_dbe5e9489fa4_21 x :=
  missing_iff check_dbe5e9489fa4_21 x
example : tests check_dbe5e9489fa4_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5fe6314ff
原文节选
第十一条（节选）　市和区县国防动员委员会办事机构、成员单位应当加强制度建设，建立健全工作运行制度、会议制度、工作联系制度等。
并列两项任务
-/
def check_3a0d0d1d67c3_11 : Rule := ⟨"市和区县国防动员委员会办事机构、成员单位", "加强制度建设", "建立健全工作运行制度、会议制度、工作联系制度等", []⟩
theorem rule_3a0d0d1d67c3_11 (x : Record) :
    review check_3a0d0d1d67c3_11 x = .missing ↔ gap check_3a0d0d1d67c3_11 x :=
  missing_iff check_3a0d0d1d67c3_11 x
example : tests check_3a0d0d1d67c3_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第二十条（节选）　医疗保健机构应当建立孕产期保健档案，执行国家规定的监测、报告、评审制度。
并列两项任务
-/
def check_2f6c88a4c174_20 : Rule := ⟨"医疗保健机构", "建立孕产期保健档案", "执行国家规定的监测、报告、评审制度", []⟩
theorem rule_2f6c88a4c174_20 (x : Record) :
    review check_2f6c88a4c174_20 x = .missing ↔ gap check_2f6c88a4c174_20 x :=
  missing_iff check_2f6c88a4c174_20 x
example : tests check_2f6c88a4c174_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2eaa43417f
原文节选
第十三条（节选）　乡、镇人民政府应当指导村民委员会制定村规民约，保护水土保持设施，加强生态环境建设。
并列三项任务
-/
def check_7f837aac0764_13 : Rule := ⟨"乡、镇人民政府", "指导村民委员会制定村规民约", "保护水土保持设施", ["加强生态环境建设"]⟩
theorem rule_7f837aac0764_13 (x : Record) :
    review check_7f837aac0764_13 x = .missing ↔ gap check_7f837aac0764_13 x :=
  missing_iff check_7f837aac0764_13 x
example : tests check_7f837aac0764_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第八条（节选）　市农业、林业主管部门应当建立健全京津冀以及省际间种业信息资源共享、人才技术交流、行政执法协作等机制，推动产学研合作，促进种业优势互补和共赢发展。
并列三项任务
-/
def check_cde4d7109e23_8 : Rule := ⟨"市农业、林业主管部门", "建立健全京津冀以及省际间种业信息资源共享、人才技术交流、行政执法协作等机制", "推动产学研合作", ["促进种业优势互补和共赢发展"]⟩
theorem rule_cde4d7109e23_8 (x : Record) :
    review check_cde4d7109e23_8 x = .missing ↔ gap check_cde4d7109e23_8 x :=
  missing_iff check_cde4d7109e23_8 x
example : tests check_cde4d7109e23_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第十四条（节选）　市和区人民政府应当采取措施，加强种业科技创新能力建设，促进种业科技成果转化，维护种业科技人员的合法权益。
并列四项任务
-/
def check_cde4d7109e23_14 : Rule := ⟨"市和区人民政府", "采取措施", "加强种业科技创新能力建设", ["促进种业科技成果转化", "维护种业科技人员的合法权益"]⟩
theorem rule_cde4d7109e23_14 (x : Record) :
    review check_cde4d7109e23_14 x = .missing ↔ gap check_cde4d7109e23_14 x :=
  missing_iff check_cde4d7109e23_14 x
example : tests check_cde4d7109e23_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第十五条（节选）　农业、林业主管部门应当建立新品种展示示范基地，组织科研机构、种子企业进行新品种展示，加快对新品种的推广应用。
并列三项任务
-/
def check_cde4d7109e23_15 : Rule := ⟨"农业、林业主管部门", "建立新品种展示示范基地", "组织科研机构、种子企业进行新品种展示", ["加快对新品种的推广应用"]⟩
theorem rule_cde4d7109e23_15 (x : Record) :
    review check_cde4d7109e23_15 x = .missing ↔ gap check_cde4d7109e23_15 x :=
  missing_iff check_cde4d7109e23_15 x
example : tests check_cde4d7109e23_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第十八条（节选）　市农业、林业主管部门应当完善京津冀及其他省际间的品种选育、品种试验、新品种展示示范的区域协作机制，促进优良品种的选育和推广。
并列两项任务
-/
def check_cde4d7109e23_18 : Rule := ⟨"市农业、林业主管部门", "完善京津冀及其他省际间的品种选育、品种试验、新品种展示示范的区域协作机制", "促进优良品种的选育和推广", []⟩
theorem rule_cde4d7109e23_18 (x : Record) :
    review check_cde4d7109e23_18 x = .missing ↔ gap check_cde4d7109e23_18 x :=
  missing_iff check_cde4d7109e23_18 x
example : tests check_cde4d7109e23_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第三十九条（节选）　市农业、林业主管部门应当建立健全种子生产经营信用管理制度，建立种子生产经营者信用记录。
并列两项任务
-/
def check_cde4d7109e23_39 : Rule := ⟨"市农业、林业主管部门", "建立健全种子生产经营信用管理制度", "建立种子生产经营者信用记录", []⟩
theorem rule_cde4d7109e23_39 (x : Record) :
    review check_cde4d7109e23_39 x = .missing ↔ gap check_cde4d7109e23_39 x :=
  missing_iff check_cde4d7109e23_39 x
example : tests check_cde4d7109e23_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文节选
第三十七条（节选）　市客运公共交通管理机构、区县交通运输行政管理部门和客运公共交通经营者应当建立投诉受理制度，公布投诉方式，接受社会监督。
并列三项任务
-/
def check_1c2db3962bd1_37 : Rule := ⟨"市客运公共交通管理机构、区县交通运输行政管理部门和客运公共交通经营者", "建立投诉受理制度", "公布投诉方式", ["接受社会监督"]⟩
theorem rule_1c2db3962bd1_37 (x : Record) :
    review check_1c2db3962bd1_37 x = .missing ↔ gap check_1c2db3962bd1_37 x :=
  missing_iff check_1c2db3962bd1_37 x
example : tests check_1c2db3962bd1_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市家庭医生签约服务若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585a095061538
原文节选
第十二条（节选）　区人民政府应当强化基层医疗卫生机构规划、基层医务人员配置、财政投入等保障，统筹落实辖区内家庭医生签约服务工作任务，加强对有关部门的监督考核。
并列三项任务
-/
def check_6fb6a990c229_12 : Rule := ⟨"区人民政府", "强化基层医疗卫生机构规划、基层医务人员配置、财政投入等保障", "统筹落实辖区内家庭医生签约服务工作任务", ["加强对有关部门的监督考核"]⟩
theorem rule_6fb6a990c229_12 (x : Record) :
    review check_6fb6a990c229_12 x = .missing ↔ gap check_6fb6a990c229_12 x :=
  missing_iff check_6fb6a990c229_12 x
example : tests check_6fb6a990c229_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第四十二条（节选）　家庭教育服务机构应当加强自律管理，制定家庭教育服务规范，组织从业人员培训，提高从业人员的业务素质和能力。
并列四项任务
-/
def check_c3fd5a83cc88_42 : Rule := ⟨"家庭教育服务机构", "加强自律管理", "制定家庭教育服务规范", ["组织从业人员培训", "提高从业人员的业务素质和能力"]⟩
theorem rule_c3fd5a83cc88_42 (x : Record) :
    review check_c3fd5a83cc88_42 x = .missing ↔ gap check_c3fd5a83cc88_42 x :=
  missing_iff check_c3fd5a83cc88_42 x
example : tests check_c3fd5a83cc88_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第三条（节选）　市和区、县人民政府应当加强领导，建立健全民族工作议事协调机制，做好少数民族工作。
并列三项任务
-/
def check_ff8bfe264e50_3 : Rule := ⟨"市和区、县人民政府", "加强领导", "建立健全民族工作议事协调机制", ["做好少数民族工作"]⟩
theorem rule_ff8bfe264e50_3 (x : Record) :
    review check_ff8bfe264e50_3 x = .missing ↔ gap check_ff8bfe264e50_3 x :=
  missing_iff check_ff8bfe264e50_3 x
example : tests check_ff8bfe264e50_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第六条（节选）　各级宣传部门应当做好民族团结宣传工作，宣传民族法律、法规和政策。
并列两项任务
-/
def check_ff8bfe264e50_6 : Rule := ⟨"各级宣传部门", "做好民族团结宣传工作", "宣传民族法律、法规和政策", []⟩
theorem rule_ff8bfe264e50_6 (x : Record) :
    review check_ff8bfe264e50_6 x = .missing ↔ gap check_ff8bfe264e50_6 x :=
  missing_iff check_ff8bfe264e50_6 x
example : tests check_ff8bfe264e50_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第四十九条（节选）　城市管理部门应当统筹做好移动式公共厕所储备，提高应急保障能力，维护公共卫生安全。
并列三项任务
-/
def check_d33e5e249ba3_49 : Rule := ⟨"城市管理部门", "统筹做好移动式公共厕所储备", "提高应急保障能力", ["维护公共卫生安全"]⟩
theorem rule_d33e5e249ba3_49 (x : Record) :
    review check_d33e5e249ba3_49 x = .missing ↔ gap check_d33e5e249ba3_49 x :=
  missing_iff check_d33e5e249ba3_49 x
example : tests check_d33e5e249ba3_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第六十三条（节选）　市和区人民政府及其城市管理、农业农村等有关部门应当推进市容和环境卫生工作标准化、规范化、精细化建设，加强部门间信息互通、资源共享、工作联动。
并列两项任务
-/
def check_d33e5e249ba3_63 : Rule := ⟨"市和区人民政府及其城市管理、农业农村等有关部门", "推进市容和环境卫生工作标准化、规范化、精细化建设", "加强部门间信息互通、资源共享、工作联动", []⟩
theorem rule_d33e5e249ba3_63 (x : Record) :
    review check_d33e5e249ba3_63 x = .missing ↔ gap check_d33e5e249ba3_63 x :=
  missing_iff check_d33e5e249ba3_63 x
example : tests check_d33e5e249ba3_63 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第十二条（节选）　市和区人民政府及其有关部门、监察机关、人民法院、人民检察院应当落实平安建设工作任务，推进分行业、分系统、分领域平安建设标准化、规范化、精细化建设，加强部门间信息互通、资源共享、工作联动。
并列三项任务
-/
def check_28bde0b0a6f8_12 : Rule := ⟨"市和区人民政府及其有关部门、监察机关、人民法院、人民检察院", "落实平安建设工作任务", "推进分行业、分系统、分领域平安建设标准化、规范化、精细化建设", ["加强部门间信息互通、资源共享、工作联动"]⟩
theorem rule_28bde0b0a6f8_12 (x : Record) :
    review check_28bde0b0a6f8_12 x = .missing ↔ gap check_28bde0b0a6f8_12 x :=
  missing_iff check_28bde0b0a6f8_12 x
example : tests check_28bde0b0a6f8_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第十七条（节选）　有关协会、商会等行业组织应当发挥行业自律作用，指导和支持会员参与平安建设，协助主管部门做好本行业平安建设相关工作。
并列三项任务
-/
def check_28bde0b0a6f8_17 : Rule := ⟨"有关协会、商会等行业组织", "发挥行业自律作用", "指导和支持会员参与平安建设", ["协助主管部门做好本行业平安建设相关工作"]⟩
theorem rule_28bde0b0a6f8_17 (x : Record) :
    review check_28bde0b0a6f8_17 x = .missing ↔ gap check_28bde0b0a6f8_17 x :=
  missing_iff check_28bde0b0a6f8_17 x
example : tests check_28bde0b0a6f8_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第四十七条（节选）　市和区人民政府应当建立健全打击治理电信网络诈骗违法犯罪协调工作机制，统筹推进本行政区域内打击治理电信网络诈骗违法犯罪工作。
并列两项任务
-/
def check_28bde0b0a6f8_47 : Rule := ⟨"市和区人民政府", "建立健全打击治理电信网络诈骗违法犯罪协调工作机制", "统筹推进本行政区域内打击治理电信网络诈骗违法犯罪工作", []⟩
theorem rule_28bde0b0a6f8_47 (x : Record) :
    review check_28bde0b0a6f8_47 x = .missing ↔ gap check_28bde0b0a6f8_47 x :=
  missing_iff check_28bde0b0a6f8_47 x
example : tests check_28bde0b0a6f8_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第五十一条（节选）　卫生健康部门应当监督、指导医院安全秩序管理工作，维护医院正常医疗秩序，保护医患双方合法权益。
并列三项任务
-/
def check_28bde0b0a6f8_51 : Rule := ⟨"卫生健康部门", "监督、指导医院安全秩序管理工作", "维护医院正常医疗秩序", ["保护医患双方合法权益"]⟩
theorem rule_28bde0b0a6f8_51 (x : Record) :
    review check_28bde0b0a6f8_51 x = .missing ↔ gap check_28bde0b0a6f8_51 x :=
  missing_iff check_28bde0b0a6f8_51 x
example : tests check_28bde0b0a6f8_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第五十四条（节选）　市和区人民政府应当加强对本行政区域内出租房屋服务管理工作的组织领导，健全完善相关工作机制。
并列两项任务
-/
def check_28bde0b0a6f8_54 : Rule := ⟨"市和区人民政府", "加强对本行政区域内出租房屋服务管理工作的组织领导", "健全完善相关工作机制", []⟩
theorem rule_28bde0b0a6f8_54 (x : Record) :
    review check_28bde0b0a6f8_54 x = .missing ↔ gap check_28bde0b0a6f8_54 x :=
  missing_iff check_28bde0b0a6f8_54 x
example : tests check_28bde0b0a6f8_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第五十七条（节选）　市和区人民政府应当加强对本行政区域内突发公共卫生事件应急工作的组织领导和统筹协调，完善应急预案，健全应急工作机制，提高科学精准防控水平。
并列四项任务
-/
def check_28bde0b0a6f8_57 : Rule := ⟨"市和区人民政府", "加强对本行政区域内突发公共卫生事件应急工作的组织领导和统筹协调", "完善应急预案", ["健全应急工作机制", "提高科学精准防控水平"]⟩
theorem rule_28bde0b0a6f8_57 (x : Record) :
    review check_28bde0b0a6f8_57 x = .missing ↔ gap check_28bde0b0a6f8_57 x :=
  missing_iff check_28bde0b0a6f8_57 x
example : tests check_28bde0b0a6f8_57 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a
原文节选
第二十一条（节选）　人力资源和社会保障、数据、政务服务及其他用卡场景业务主管部门应当加强线上线下业务安全管理，建立突发事件应急处置机制，加强风险监测，采取相应的技术措施和其他必要措施，做好京津冀一卡通相关数据安全和网络安全工作；
并列五项任务
-/
def check_40bc20663135_21 : Rule := ⟨"人力资源和社会保障、数据、政务服务及其他用卡场景业务主管部门", "加强线上线下业务安全管理", "建立突发事件应急处置机制", ["加强风险监测", "采取相应的技术措施和其他必要措施", "做好京津冀一卡通相关数据安全和网络安全工作"]⟩
theorem rule_40bc20663135_21 (x : Record) :
    review check_40bc20663135_21 x = .missing ↔ gap check_40bc20663135_21 x :=
  missing_iff check_40bc20663135_21 x
example : tests check_40bc20663135_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第五条（节选）　市人民政府及其有关部门应当加强与国家有关部门和北京市、河北省等相关省市的沟通协调，促进区域港口协同发展，推动构建世界级港口群。
并列三项任务
-/
def check_72f30b0c0fa3_5 : Rule := ⟨"市人民政府及其有关部门", "加强与国家有关部门和北京市、河北省等相关省市的沟通协调", "促进区域港口协同发展", ["推动构建世界级港口群"]⟩
theorem rule_72f30b0c0fa3_5 (x : Record) :
    review check_72f30b0c0fa3_5 x = .missing ↔ gap check_72f30b0c0fa3_5 x :=
  missing_iff check_72f30b0c0fa3_5 x
example : tests check_72f30b0c0fa3_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第七条（节选）　航运相关行业协会应当促进航运行业的公平竞争和有序发展，加强行业自律和行业诚信建设，规范行业秩序，维护行业和会员的合法权益。
并列四项任务
-/
def check_72f30b0c0fa3_7 : Rule := ⟨"航运相关行业协会", "促进航运行业的公平竞争和有序发展", "加强行业自律和行业诚信建设", ["规范行业秩序", "维护行业和会员的合法权益"]⟩
theorem rule_72f30b0c0fa3_7 (x : Record) :
    review check_72f30b0c0fa3_7 x = .missing ↔ gap check_72f30b0c0fa3_7 x :=
  missing_iff check_72f30b0c0fa3_7 x
example : tests check_72f30b0c0fa3_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第十二条（节选）　市规划资源部门和滨海新区等相关区人民政府应当强化主要通道两侧规划、建设管控，划定管控边界，明确管控要求，保障集疏运通道畅通、港城交通协调。
并列四项任务
-/
def check_72f30b0c0fa3_12 : Rule := ⟨"市规划资源部门和滨海新区等相关区人民政府", "强化主要通道两侧规划、建设管控", "划定管控边界", ["明确管控要求", "保障集疏运通道畅通、港城交通协调"]⟩
theorem rule_72f30b0c0fa3_12 (x : Record) :
    review check_72f30b0c0fa3_12 x = .missing ↔ gap check_72f30b0c0fa3_12 x :=
  missing_iff check_72f30b0c0fa3_12 x
example : tests check_72f30b0c0fa3_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第十三条（节选）　市交通运输部门、滨海新区等相关区人民政府应当组织推动相关企业建设铁路专用线，促进运输结构调整。
并列两项任务
-/
def check_72f30b0c0fa3_13 : Rule := ⟨"市交通运输部门、滨海新区等相关区人民政府", "组织推动相关企业建设铁路专用线", "促进运输结构调整", []⟩
theorem rule_72f30b0c0fa3_13 (x : Record) :
    review check_72f30b0c0fa3_13 x = .missing ↔ gap check_72f30b0c0fa3_13 x :=
  missing_iff check_72f30b0c0fa3_13 x
example : tests check_72f30b0c0fa3_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第二十条（节选）　市和相关区人民政府及其有关部门应当采取措施，支持与航运相关的电子商务、通信信息、高端装备制造等新兴关联产业的发展。
并列两项任务
-/
def check_72f30b0c0fa3_20 : Rule := ⟨"市和相关区人民政府及其有关部门", "采取措施", "支持与航运相关的电子商务、通信信息、高端装备制造等新兴关联产业的发展", []⟩
theorem rule_72f30b0c0fa3_20 (x : Record) :
    review check_72f30b0c0fa3_20 x = .missing ↔ gap check_72f30b0c0fa3_20 x :=
  missing_iff check_72f30b0c0fa3_20 x
example : tests check_72f30b0c0fa3_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第二十五条（节选）　市生态环境部门应当完善港口环境监测网络，加强港口环境综合监管能力建设。
并列两项任务
-/
def check_72f30b0c0fa3_25 : Rule := ⟨"市生态环境部门", "完善港口环境监测网络", "加强港口环境综合监管能力建设", []⟩
theorem rule_72f30b0c0fa3_25 (x : Record) :
    review check_72f30b0c0fa3_25 x = .missing ↔ gap check_72f30b0c0fa3_25 x :=
  missing_iff check_72f30b0c0fa3_25 x
example : tests check_72f30b0c0fa3_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第二十八条（节选）　市人民政府及其有关部门应当设立布局合理、功能互补的航运服务集聚区，制定政策措施支持航运服务业发展。
并列两项任务
-/
def check_72f30b0c0fa3_28 : Rule := ⟨"市人民政府及其有关部门", "设立布局合理、功能互补的航运服务集聚区", "制定政策措施支持航运服务业发展", []⟩
theorem rule_72f30b0c0fa3_28 (x : Record) :
    review check_72f30b0c0fa3_28 x = .missing ↔ gap check_72f30b0c0fa3_28 x :=
  missing_iff check_72f30b0c0fa3_28 x
example : tests check_72f30b0c0fa3_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第三十九条（节选）　港口经营人应当建立服务收费目录清单，公示服务内容、收费项目和收费标准，接受社会监督，提供公平、优质的服务。
并列四项任务
-/
def check_72f30b0c0fa3_39 : Rule := ⟨"港口经营人", "建立服务收费目录清单", "公示服务内容、收费项目和收费标准", ["接受社会监督", "提供公平、优质的服务"]⟩
theorem rule_72f30b0c0fa3_39 (x : Record) :
    review check_72f30b0c0fa3_39 x = .missing ↔ gap check_72f30b0c0fa3_39 x :=
  missing_iff check_72f30b0c0fa3_39 x
example : tests check_72f30b0c0fa3_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第四十六条（节选）　司法机关、仲裁机构应当采取措施，提高解决海事、海商争议的司法和仲裁能力。
并列两项任务
-/
def check_72f30b0c0fa3_46 : Rule := ⟨"司法机关、仲裁机构", "采取措施", "提高解决海事、海商争议的司法和仲裁能力", []⟩
theorem rule_72f30b0c0fa3_46 (x : Record) :
    review check_72f30b0c0fa3_46 x = .missing ↔ gap check_72f30b0c0fa3_46 x :=
  missing_iff check_72f30b0c0fa3_46 x
example : tests check_72f30b0c0fa3_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第六条（节选）　旅游行业组织应当加强行业自律，规范行业竞争，促进诚信经营，开展行业交流和协作，维护会员的合法权益。
并列五项任务
-/
def check_5945dc7423fb_6 : Rule := ⟨"旅游行业组织", "加强行业自律", "规范行业竞争", ["促进诚信经营", "开展行业交流和协作", "维护会员的合法权益"]⟩
theorem rule_5945dc7423fb_6 (x : Record) :
    review check_5945dc7423fb_6 x = .missing ↔ gap check_5945dc7423fb_6 x :=
  missing_iff check_5945dc7423fb_6 x
example : tests check_5945dc7423fb_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第十一条（节选）　市人民政府应当组织文化和旅游、发展改革、规划资源、生态环境等部门和有关区人民政府编制长城、大运河、绿色生态屏障区等重点旅游资源和重大旅游项目专项规划，加强对旅游资源的保护和合理利用。
并列两项任务
-/
def check_5945dc7423fb_11 : Rule := ⟨"市人民政府", "组织文化和旅游、发展改革、规划资源、生态环境等部门和有关区人民政府编制长城、大运河、绿色生态屏障区等重点旅游资源和重大旅游项目专项规划", "加强对旅游资源的保护和合理利用", []⟩
theorem rule_5945dc7423fb_11 (x : Record) :
    review check_5945dc7423fb_11 x = .missing ↔ gap check_5945dc7423fb_11 x :=
  missing_iff check_5945dc7423fb_11 x
example : tests check_5945dc7423fb_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第二十三条（节选）　市和区人民政府应当制定产业政策，推动旅游产业与其他产业互联互融，创新发展模式，培育全域旅游新业态。
并列四项任务
-/
def check_5945dc7423fb_23 : Rule := ⟨"市和区人民政府", "制定产业政策", "推动旅游产业与其他产业互联互融", ["创新发展模式", "培育全域旅游新业态"]⟩
theorem rule_5945dc7423fb_23 (x : Record) :
    review check_5945dc7423fb_23 x = .missing ↔ gap check_5945dc7423fb_23 x :=
  missing_iff check_5945dc7423fb_23 x
example : tests check_5945dc7423fb_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第二十七条（节选）　市和区人民政府应当推进无障碍设施、母婴设施等便利化旅游设施建设和改造，提升老年人、残疾人和母婴等群体的旅游舒适度。
并列两项任务
-/
def check_5945dc7423fb_27 : Rule := ⟨"市和区人民政府", "推进无障碍设施、母婴设施等便利化旅游设施建设和改造", "提升老年人、残疾人和母婴等群体的旅游舒适度", []⟩
theorem rule_5945dc7423fb_27 (x : Record) :
    review check_5945dc7423fb_27 x = .missing ↔ gap check_5945dc7423fb_27 x :=
  missing_iff check_5945dc7423fb_27 x
example : tests check_5945dc7423fb_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
