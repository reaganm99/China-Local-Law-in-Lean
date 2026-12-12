import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《南充市《四川省嘉陵江流域生态环境保护条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95
原文节选
第十一条（节选）　市、县（市、区）人民政府应当实施小流域综合整治，建立健全生态环境保护长效机制，实施流域沿岸城乡污水截流、雨污分流、面源污染防治和水土流失防治，统筹推进小流域山水林田湖草一体化保护和系统治理。
并列四项任务
-/
def check_ca9bca9bef45_11 : Rule := ⟨"市、县（市、区）人民政府", "实施小流域综合整治", "建立健全生态环境保护长效机制", ["实施流域沿岸城乡污水截流、雨污分流、面源污染防治和水土流失防治", "统筹推进小流域山水林田湖草一体化保护和系统治理"]⟩
theorem rule_ca9bca9bef45_11 (x : Record) :
    review check_ca9bca9bef45_11 x = .missing ↔ gap check_ca9bca9bef45_11 x :=
  missing_iff check_ca9bca9bef45_11 x
example : tests check_ca9bca9bef45_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南充市《四川省嘉陵江流域生态环境保护条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95
原文节选
第十三条（节选）　县（市、区）人民政府应当制定本行政区域嘉陵江流域河湖岸线保护和修复实施方案，推进河湖岸线清理整治，建立违法占用岸线项目的退出机制。
并列三项任务
-/
def check_ca9bca9bef45_13 : Rule := ⟨"县（市、区）人民政府", "制定本行政区域嘉陵江流域河湖岸线保护和修复实施方案", "推进河湖岸线清理整治", ["建立违法占用岸线项目的退出机制"]⟩
theorem rule_ca9bca9bef45_13 (x : Record) :
    review check_ca9bca9bef45_13 x = .missing ↔ gap check_ca9bca9bef45_13 x :=
  missing_iff check_ca9bca9bef45_13 x
example : tests check_ca9bca9bef45_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南充市《四川省嘉陵江流域生态环境保护条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95
原文节选
第二十五条（节选）　发展改革、生态环境、水行政等主管部门应当推动碳排放权、用水权等环境权益交易，推动节能减排。
并列两项任务
-/
def check_ca9bca9bef45_25 : Rule := ⟨"发展改革、生态环境、水行政等主管部门", "推动碳排放权、用水权等环境权益交易", "推动节能减排", []⟩
theorem rule_ca9bca9bef45_25 (x : Record) :
    review check_ca9bca9bef45_25 x = .missing ↔ gap check_ca9bca9bef45_25 x :=
  missing_iff check_ca9bca9bef45_25 x
example : tests check_ca9bca9bef45_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南充市《四川省嘉陵江流域生态环境保护条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当发挥嘉陵江绿色水运优势，构建多式联运综合交通运输体系。
并列两项任务
-/
def check_ca9bca9bef45_28 : Rule := ⟨"市、县（市、区）人民政府", "发挥嘉陵江绿色水运优势", "构建多式联运综合交通运输体系", []⟩
theorem rule_ca9bca9bef45_28 (x : Record) :
    review check_ca9bca9bef45_28 x = .missing ↔ gap check_ca9bca9bef45_28 x :=
  missing_iff check_ca9bca9bef45_28 x
example : tests check_ca9bca9bef45_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第十九条（节选）　市、县（市、区）人民政府文化行政主管部门应当加强传统地方戏剧工作队伍建设，建立完善传统地方戏剧人才培养、储备、激励机制。
并列两项任务
-/
def check_4b4f180cab7f_19 : Rule := ⟨"市、县（市、区）人民政府文化行政主管部门", "加强传统地方戏剧工作队伍建设", "建立完善传统地方戏剧人才培养、储备、激励机制", []⟩
theorem rule_4b4f180cab7f_19 (x : Record) :
    review check_4b4f180cab7f_19 x = .missing ↔ gap check_4b4f180cab7f_19 x :=
  missing_iff check_4b4f180cab7f_19 x
example : tests check_4b4f180cab7f_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第二十五条（节选）　市、县（市、区）人民政府文化行政主管部门应当加强对传统地方戏剧剧本创作的扶持，建立优秀剧本奖励制度。
并列两项任务
-/
def check_4b4f180cab7f_25 : Rule := ⟨"市、县（市、区）人民政府文化行政主管部门", "加强对传统地方戏剧剧本创作的扶持", "建立优秀剧本奖励制度", []⟩
theorem rule_4b4f180cab7f_25 (x : Record) :
    review check_4b4f180cab7f_25 x = .missing ↔ gap check_4b4f180cab7f_25 x :=
  missing_iff check_4b4f180cab7f_25 x
example : tests check_4b4f180cab7f_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第二十六条（节选）　市、县（市、区）人民政府文化行政主管部门应当建立传统地方戏剧作品项目库，组织开展对经典传统剧目的挖掘整理、修改提升，支持木偶戏、灯戏、皮影戏、川剧等剧种的精品传统剧目常态化复排演出。
并列三项任务
-/
def check_4b4f180cab7f_26 : Rule := ⟨"市、县（市、区）人民政府文化行政主管部门", "建立传统地方戏剧作品项目库", "组织开展对经典传统剧目的挖掘整理、修改提升", ["支持木偶戏、灯戏、皮影戏、川剧等剧种的精品传统剧目常态化复排演出"]⟩
theorem rule_4b4f180cab7f_26 (x : Record) :
    review check_4b4f180cab7f_26 x = .missing ↔ gap check_4b4f180cab7f_26 x :=
  missing_iff check_4b4f180cab7f_26 x
example : tests check_4b4f180cab7f_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南充市城市道路车辆通行管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a
原文节选
第六条（节选）　新闻、出版、广播、电视等有关单位应当加强道路交通安全的公益宣传，普及道路交通安全知识。
并列两项任务
-/
def check_6e3f3fc1d996_6 : Rule := ⟨"新闻、出版、广播、电视等有关单位", "加强道路交通安全的公益宣传", "普及道路交通安全知识", []⟩
theorem rule_6e3f3fc1d996_6 (x : Record) :
    review check_6e3f3fc1d996_6 x = .missing ↔ gap check_6e3f3fc1d996_6 x :=
  missing_iff check_6e3f3fc1d996_6 x
example : tests check_6e3f3fc1d996_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南充市城市道路车辆通行管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a
原文节选
第二十五条（节选）　市、区人民政府应当加大智能交通建设投入力度，提高道路交通管理的智能化、信息化水平。
并列两项任务
-/
def check_6e3f3fc1d996_25 : Rule := ⟨"市、区人民政府", "加大智能交通建设投入力度", "提高道路交通管理的智能化、信息化水平", []⟩
theorem rule_6e3f3fc1d996_25 (x : Record) :
    review check_6e3f3fc1d996_25 x = .missing ↔ gap check_6e3f3fc1d996_25 x :=
  missing_iff check_6e3f3fc1d996_25 x
example : tests check_6e3f3fc1d996_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南充市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c8bf137c03
原文节选
第十九条（节选）　市、县（市、区）、乡（镇）人民政府应当推进农村人居环境治理，完善农村基本公共文化服务体系，加强农村群众性自治组织建设，发挥村民议事会、理事会等群众组织和村规民约作用，推动乡风文明。
并列五项任务
-/
def check_8d200477b451_19 : Rule := ⟨"市、县（市、区）、乡（镇）人民政府", "推进农村人居环境治理", "完善农村基本公共文化服务体系", ["加强农村群众性自治组织建设", "发挥村民议事会、理事会等群众组织和村规民约作用", "推动乡风文明"]⟩
theorem rule_8d200477b451_19 (x : Record) :
    review check_8d200477b451_19 x = .missing ↔ gap check_8d200477b451_19 x :=
  missing_iff check_8d200477b451_19 x
example : tests check_8d200477b451_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南充市朱德纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1539df6df3a89
原文节选
第十四条（节选）　仪陇县人民政府、朱德纪念地管理机构应当保障纪念地内村民正常生产生活与出行便利，支持村集体经济组织和村民发展生态产业、旅游服务业；
并列两项任务
-/
def check_2e0867b974c7_14 : Rule := ⟨"仪陇县人民政府、朱德纪念地管理机构", "保障纪念地内村民正常生产生活与出行便利", "支持村集体经济组织和村民发展生态产业、旅游服务业", []⟩
theorem rule_2e0867b974c7_14 (x : Record) :
    review check_2e0867b974c7_14 x = .missing ↔ gap check_2e0867b974c7_14 x :=
  missing_iff check_2e0867b974c7_14 x
example : tests check_2e0867b974c7_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第九条（节选）　县（市、区）人民政府应当建立健全人民调解、行业调解、行政调解、司法调解衔接联动的多元纠纷解决机制，加强物业管理纠纷源头治理。
并列两项任务
-/
def check_9f4dbcbcf9e2_9 : Rule := ⟨"县（市、区）人民政府", "建立健全人民调解、行业调解、行政调解、司法调解衔接联动的多元纠纷解决机制", "加强物业管理纠纷源头治理", []⟩
theorem rule_9f4dbcbcf9e2_9 (x : Record) :
    review check_9f4dbcbcf9e2_9 x = .missing ↔ gap check_9f4dbcbcf9e2_9 x :=
  missing_iff check_9f4dbcbcf9e2_9 x
example : tests check_9f4dbcbcf9e2_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第十九条（节选）　县（市、区）人民政府应当推动老旧住宅小区配套设施改造，建立老旧住宅小区物业服务长效机制。
并列两项任务
-/
def check_9f4dbcbcf9e2_19 : Rule := ⟨"县（市、区）人民政府", "推动老旧住宅小区配套设施改造", "建立老旧住宅小区物业服务长效机制", []⟩
theorem rule_9f4dbcbcf9e2_19 (x : Record) :
    review check_9f4dbcbcf9e2_19 x = .missing ↔ gap check_9f4dbcbcf9e2_19 x :=
  missing_iff check_9f4dbcbcf9e2_19 x
example : tests check_9f4dbcbcf9e2_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当支持开展生活垃圾源头减量、分类投放、分类收集、分类运输和分类处理的新技术、新工艺、新材料、新装备的研究、开发和应用推广，运用信息网络等科技手段提高生活垃圾全程分类覆盖率和智能化水平。
并列两项任务
-/
def check_5c8363c90964_32 : Rule := ⟨"市、县（市、区）人民政府", "支持开展生活垃圾源头减量、分类投放、分类收集、分类运输和分类处理的新技术、新工艺、新材料、新装备的研究、开发和应用推广", "运用信息网络等科技手段提高生活垃圾全程分类覆盖率和智能化水平", []⟩
theorem rule_5c8363c90964_32 (x : Record) :
    review check_5c8363c90964_32 x = .missing ↔ gap check_5c8363c90964_32 x :=
  missing_iff check_5c8363c90964_32 x
example : tests check_5c8363c90964_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当建立生活垃圾管理多渠道资金筹措和激励引导机制，制定生活垃圾分类和源头减量奖补办法。
并列两项任务
-/
def check_5c8363c90964_33 : Rule := ⟨"市、县（市、区）人民政府", "建立生活垃圾管理多渠道资金筹措和激励引导机制", "制定生活垃圾分类和源头减量奖补办法", []⟩
theorem rule_5c8363c90964_33 (x : Record) :
    review check_5c8363c90964_33 x = .missing ↔ gap check_5c8363c90964_33 x :=
  missing_iff check_5c8363c90964_33 x
example : tests check_5c8363c90964_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第三十一条（节选）　市、县（市、区）人民政府教育行政主管部门应当指导和监督本行政区域内的学校利用红色资源开展革命传统教育、爱国主义教育和社会主义教育，统筹编撰红色教育读物。
并列两项任务
-/
def check_fc50e20508c1_31 : Rule := ⟨"市、县（市、区）人民政府教育行政主管部门", "指导和监督本行政区域内的学校利用红色资源开展革命传统教育、爱国主义教育和社会主义教育", "统筹编撰红色教育读物", []⟩
theorem rule_fc50e20508c1_31 (x : Record) :
    review check_fc50e20508c1_31 x = .missing ↔ gap check_fc50e20508c1_31 x :=
  missing_iff check_fc50e20508c1_31 x
example : tests check_fc50e20508c1_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第三十二条（节选）　市、县（市、区）人民政府文化和旅游、教育、退役军人事务等行政主管部门应当建立文艺精品扶持机制，加大红色主题文艺作品的创作和传播扶持力度。
并列两项任务
-/
def check_fc50e20508c1_32 : Rule := ⟨"市、县（市、区）人民政府文化和旅游、教育、退役军人事务等行政主管部门", "建立文艺精品扶持机制", "加大红色主题文艺作品的创作和传播扶持力度", []⟩
theorem rule_fc50e20508c1_32 (x : Record) :
    review check_fc50e20508c1_32 x = .missing ↔ gap check_fc50e20508c1_32 x :=
  missing_iff check_fc50e20508c1_32 x
example : tests check_fc50e20508c1_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第三十六条（节选）　市、县（市、区）人民政府及有关部门应当加强红色资源保护传承的专业人才队伍建设，提高业务素养和服务能力。
并列两项任务
-/
def check_fc50e20508c1_36 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "加强红色资源保护传承的专业人才队伍建设", "提高业务素养和服务能力", []⟩
theorem rule_fc50e20508c1_36 (x : Record) :
    review check_fc50e20508c1_36 x = .missing ↔ gap check_fc50e20508c1_36 x :=
  missing_iff check_fc50e20508c1_36 x
example : tests check_fc50e20508c1_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
