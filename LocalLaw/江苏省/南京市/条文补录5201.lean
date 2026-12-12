import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第三十三条（节选）　因公共利益需要进行建设活动，无法对历史建筑实施原址保护、必须迁移异地保护或者拆除的，应当按照国家相关规定执行。
单类引用要求核对
-/
def check_9c6f3c48c5e0_33 : Rule :=
  ⟨"因公共利益需要进行建设活动，无法对历史建筑实施原址保护、必须迁移异地保护或者拆除的，应当", "按照国家相关规定", .national, none, "执行"⟩
theorem rule_9c6f3c48c5e0_33 (e : Evidence) :
    review check_9c6f3c48c5e0_33 e = .conforms ↔ aligned check_9c6f3c48c5e0_33 e :=
  aligned_iff check_9c6f3c48c5e0_33 e
example : tests check_9c6f3c48c5e0_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文节选
第三十二条（节选）　承担城墙勘察、设计、施工、监理的单位应当按照国家规定具备文物保护工程资质。
单类引用要求核对
-/
def check_36ace71d0dac_32 : Rule :=
  ⟨"承担城墙勘察、设计、施工、监理的单位应当", "按照国家规定", .national, none, "具备文物保护工程资质"⟩
theorem rule_36ace71d0dac_32 (e : Evidence) :
    review check_36ace71d0dac_32 e = .conforms ↔ aligned check_36ace71d0dac_32 e :=
  aligned_iff check_36ace71d0dac_32 e
example : tests check_36ace71d0dac_32 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南京市企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c59d059b
原文节选
第十条（节选）　国有及国有控股企业依照法律、法规的规定，通过职工代表大会或者其他形式，保障职工知情权、参与权、表达权、监督权，维护职工合法权益。
两类引用要求核对
-/
def check_7eb19cb50f17_10 : Rule :=
  ⟨"国有及国有控股企业", "依照法律、法规的规定", .laws, (some .regulations), "通过职工代表大会或者其他形式，保障职工知情权、参与权、表达权、监督权，维护职工合法权益"⟩
theorem rule_7eb19cb50f17_10 (e : Evidence) :
    review check_7eb19cb50f17_10 e = .conforms ↔ aligned check_7eb19cb50f17_10 e :=
  aligned_iff check_7eb19cb50f17_10 e
example : tests check_7eb19cb50f17_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第二条（节选）　轨道交通、轮渡和长途客运的管理，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_ea838167428b_2 : Rule :=
  ⟨"轨道交通、轮渡和长途客运的管理，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_ea838167428b_2 (e : Evidence) :
    review check_ea838167428b_2 e = .conforms ↔ aligned check_ea838167428b_2 e :=
  aligned_iff check_ea838167428b_2 e
example : tests check_ea838167428b_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文节选
第十三条（节选）　动物养殖场可以自主实施强制免疫注射，也可以委托基层兽医机构实施，所需费用按照国家规定承担。
单类引用要求核对
-/
def check_7d869faea8dd_13 : Rule :=
  ⟨"动物养殖场可以自主实施强制免疫注射，也可以委托基层兽医机构实施，所需费用", "按照国家规定", .national, none, "承担"⟩
theorem rule_7d869faea8dd_13 (e : Evidence) :
    review check_7d869faea8dd_13 e = .conforms ↔ aligned check_7d869faea8dd_13 e :=
  aligned_iff check_7d869faea8dd_13 e
example : tests check_7d869faea8dd_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南京市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167dee724014013
原文节选
第三条（节选）　华侨的身份依照国家规定确认。
单类引用要求核对
-/
def check_1e1b99f27bb0_3 : Rule :=
  ⟨"华侨的身份", "依照国家规定", .national, none, "确认"⟩
theorem rule_1e1b99f27bb0_3 (e : Evidence) :
    review check_1e1b99f27bb0_3 e = .conforms ↔ aligned check_1e1b99f27bb0_3 e :=
  aligned_iff check_1e1b99f27bb0_3 e
example : tests check_1e1b99f27bb0_3 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南京市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b72195d92540f
原文节选
第二十三条（节选）　南朝陵墓石刻相关可移动文物的保护，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_d871679cdd1c_23 : Rule :=
  ⟨"南朝陵墓石刻相关可移动文物的保护，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_d871679cdd1c_23 (e : Evidence) :
    review check_d871679cdd1c_23 e = .conforms ↔ aligned check_d871679cdd1c_23 e :=
  aligned_iff check_d871679cdd1c_23 e
example : tests check_d871679cdd1c_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南京市城市数字治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019540ec4ffc0475
原文节选
第七条（节选）　市数据主管部门应当强化数据资源体系建设，按照国家、省有关规定建立公共数据资源目录管理机制，制定公共数据目录编制规范，构建标准统一、布局合理、管理协同、安全可靠的全市一体化数据资源体系；
两类引用要求核对
-/
def check_b209d5eb9e30_7 : Rule :=
  ⟨"市数据主管部门应当强化数据资源体系建设，", "按照国家、省有关规定", .national, (some .provincial), "建立公共数据资源目录管理机制，制定公共数据目录编制规范，构建标准统一、布局合理、管理协同、安全可靠的全市一体化数据资源体系"⟩
theorem rule_b209d5eb9e30_7 (e : Evidence) :
    review check_b209d5eb9e30_7 e = .conforms ↔ aligned check_b209d5eb9e30_7 e :=
  aligned_iff check_b209d5eb9e30_7 e
example : tests check_b209d5eb9e30_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第三十六条（节选）　市、区人民政府按照国家相关规定设立见义勇为基金会，依照相关法律、法规和章程，筹集、使用和管理见义勇为基金。
单类引用要求核对
-/
def check_7f7dfbdd987e_36 : Rule :=
  ⟨"市、区人民政府", "按照国家相关规定", .national, none, "设立见义勇为基金会，依照相关法律、法规和章程，筹集、使用和管理见义勇为基金"⟩
theorem rule_7f7dfbdd987e_36 (e : Evidence) :
    review check_7f7dfbdd987e_36 e = .conforms ↔ aligned check_7f7dfbdd987e_36 e :=
  aligned_iff check_7f7dfbdd987e_36 e
example : tests check_7f7dfbdd987e_36 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第八条（节选）　对在律师履行社会责任、依法保障律师执业工作中做出突出贡献的单位和个人，按照国家和省有关规定给予褒奖。
两类引用要求核对
-/
def check_b837f99564d0_8 : Rule :=
  ⟨"对在律师履行社会责任、依法保障律师执业工作中做出突出贡献的单位和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予褒奖"⟩
theorem rule_b837f99564d0_8 (e : Evidence) :
    review check_b837f99564d0_8 e = .conforms ↔ aligned check_b837f99564d0_8 e :=
  aligned_iff check_b837f99564d0_8 e
example : tests check_b837f99564d0_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文节选
第二条（节选）　涉及国家安全、国家秘密的技术交易活动，按照国家有关规定办理。
单类引用要求核对
-/
def check_6746d94ace10_2 : Rule :=
  ⟨"涉及国家安全、国家秘密的技术交易活动，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_6746d94ace10_2 (e : Evidence) :
    review check_6746d94ace10_2 e = .conforms ↔ aligned check_6746d94ace10_2 e :=
  aligned_iff check_6746d94ace10_2 e
example : tests check_6746d94ace10_2 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文节选
第三十一条（节选）　工商行政管理部门和其他有关部门在各自的职权范围内，依照法律、法规的规定，对利用技术合同危害国家利益、社会公共利益和制作、发布虚假技术广告等违法、违规行为，负责监督和查处。
两类引用要求核对
-/
def check_6746d94ace10_31 : Rule :=
  ⟨"工商行政管理部门和其他有关部门在各自的职权范围内，", "依照法律、法规的规定", .laws, (some .regulations), "对利用技术合同危害国家利益、社会公共利益和制作、发布虚假技术广告等违法、违规行为，负责监督和查处"⟩
theorem rule_6746d94ace10_31 (e : Evidence) :
    review check_6746d94ace10_31 e = .conforms ↔ aligned check_6746d94ace10_31 e :=
  aligned_iff check_6746d94ace10_31 e
example : tests check_6746d94ace10_31 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第三十二条（节选）　行政机关、司法机关、法律法规授权具有管理公共事务职能的组织等应当共同参与，依照法律、法规规定，建立跨地区、跨行业、跨领域的社会信用联合奖惩机制，依法加强对守信行为的褒扬和激励、对失信行为的约束和惩戒。
两类引用要求核对
-/
def check_515e0fb155dc_32 : Rule :=
  ⟨"行政机关、司法机关、法律法规授权具有管理公共事务职能的组织等应当共同参与，", "依照法律、法规规定", .laws, (some .regulations), "建立跨地区、跨行业、跨领域的社会信用联合奖惩机制，依法加强对守信行为的褒扬和激励、对失信行为的约束和惩戒"⟩
theorem rule_515e0fb155dc_32 (e : Evidence) :
    review check_515e0fb155dc_32 e = .conforms ↔ aligned check_515e0fb155dc_32 e :=
  aligned_iff check_515e0fb155dc_32 e
example : tests check_515e0fb155dc_32 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第五十条（节选）　镇人民政府（街道办事处）应当按照国家和省有关规定，科学划分综合网格和专属网格，合理配置网格员，实行网格化服务管理。
两类引用要求核对
-/
def check_5567adcc145b_50 : Rule :=
  ⟨"镇人民政府（街道办事处）应当", "按照国家和省有关规定", .national, (some .provincial), "科学划分综合网格和专属网格，合理配置网格员，实行网格化服务管理"⟩
theorem rule_5567adcc145b_50 (e : Evidence) :
    review check_5567adcc145b_50 e = .conforms ↔ aligned check_5567adcc145b_50 e :=
  aligned_iff check_5567adcc145b_50 e
example : tests check_5567adcc145b_50 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第六十一条（节选）　根据国家和省有关规定，建立市域社会治理考核评价指标体系。
两类引用要求核对
-/
def check_5567adcc145b_61 : Rule :=
  ⟨"", "根据国家和省有关规定", .national, (some .provincial), "建立市域社会治理考核评价指标体系"⟩
theorem rule_5567adcc145b_61 (e : Evidence) :
    review check_5567adcc145b_61 e = .conforms ↔ aligned check_5567adcc145b_61 e :=
  aligned_iff check_5567adcc145b_61 e
example : tests check_5567adcc145b_61 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第十一条（节选）　按照国家和省有关规定，对在本市科技创新活动中做出重要贡献的组织和个人给予表彰、奖励。
两类引用要求核对
-/
def check_3287e27298cb_11 : Rule :=
  ⟨"", "按照国家和省有关规定", .national, (some .provincial), "对在本市科技创新活动中做出重要贡献的组织和个人给予表彰、奖励"⟩
theorem rule_3287e27298cb_11 (e : Evidence) :
    review check_3287e27298cb_11 e = .conforms ↔ aligned check_3287e27298cb_11 e :=
  aligned_iff check_3287e27298cb_11 e
example : tests check_3287e27298cb_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第三十八条（节选）　市、区人民政府和江北新区管理机构应当完善有关社会服务和保障措施，深化外籍人才管理与服务创新，按照国家有关规定完善外籍人才停留居留、工作许可、出入境等便利化措施，吸引外籍人才到本市从事科技创新创业等工作。
单类引用要求核对
-/
def check_3287e27298cb_38 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构应当完善有关社会服务和保障措施，深化外籍人才管理与服务创新，", "按照国家有关规定", .national, none, "完善外籍人才停留居留、工作许可、出入境等便利化措施，吸引外籍人才到本市从事科技创新创业等工作"⟩
theorem rule_3287e27298cb_38 (e : Evidence) :
    review check_3287e27298cb_38 e = .conforms ↔ aligned check_3287e27298cb_38 e :=
  aligned_iff check_3287e27298cb_38 e
example : tests check_3287e27298cb_38 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第五十三条（节选）　相关部门、单位根据国家和省有关规定，对交通失信单位和个人实行信用分类监管，结合监管对象的失信类别和程度进行惩戒。
两类引用要求核对
-/
def check_e3b6f3942ad4_53 : Rule :=
  ⟨"相关部门、单位", "根据国家和省有关规定", .national, (some .provincial), "对交通失信单位和个人实行信用分类监管，结合监管对象的失信类别和程度进行惩戒"⟩
theorem rule_e3b6f3942ad4_53 (e : Evidence) :
    review check_e3b6f3942ad4_53 e = .conforms ↔ aligned check_e3b6f3942ad4_53 e :=
  aligned_iff check_e3b6f3942ad4_53 e
example : tests check_e3b6f3942ad4_53 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第四十四条（节选）　按照国家、省有关规定，统筹建设船舶污染物接收转运处置设施、船舶液化天然气加注站，制定并组织实施港口岸电设施、船舶受电设施建设和改造计划。
两类引用要求核对
-/
def check_44474dc3f795_44 : Rule :=
  ⟨"", "按照国家、省有关规定", .national, (some .provincial), "统筹建设船舶污染物接收转运处置设施、船舶液化天然气加注站，制定并组织实施港口岸电设施、船舶受电设施建设和改造计划"⟩
theorem rule_44474dc3f795_44 (e : Evidence) :
    review check_44474dc3f795_44 e = .conforms ↔ aligned check_44474dc3f795_44 e :=
  aligned_iff check_44474dc3f795_44 e
example : tests check_44474dc3f795_44 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
