import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第三条（节选）　自贸试验区建设和发展应当坚持中国共产党的领导，完整准确全面贯彻新发展理念，构建新发展格局，以高水平开放为引领，以制度创新为核心，统筹发展和安全，主动对接国际高标准经贸规则，稳步扩大规则、规制、管理、标准等制度型开放，推动全产业链创新发展，打造“一带一路”和长江经济带互联互通的重要通道，建设连接南亚东南亚大通道的重要节点，推动形成我国面向南亚东南亚辐射中心、开放前沿。
明确要求的主语或事项与履行记录
-/
def check_91637a509686_3 : Rule :=
  ⟨"自贸试验区建设和发展", .subject, "应当坚持中国共产党的领导，完整准确全面贯彻新发展理念，构建新发展格局，以高水平开放为引领，以制度创新为核心，统筹发展和安全，主动对接国际高标准经贸规则，稳步扩大规则、规制、管理、标准等制度型开放，推动全产业链创新发展，打造“一带一路”和长江经济带互联互通的重要通道，建设连接南亚东南亚大通道的重要节点，推动形成我国面向南亚东南亚辐射中心、开放前沿"⟩
theorem rule_91637a509686_3 (e : Evidence) :
    review check_91637a509686_3 e = .supports ↔ e.scope check_91637a509686_3.lead = .yes ∧
      e.subject check_91637a509686_3.lead = .yes ∧ frameMatches check_91637a509686_3 e = .yes ∧ e.excepted = .no ∧
      found check_91637a509686_3 e true = true ∧ found check_91637a509686_3 e false = false :=
  support_iff check_91637a509686_3 e
set_option maxRecDepth 4096 in
example : tests check_91637a509686_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第二十三条（节选）　自贸试验区应当发挥扩大开放试验田作用，拓展制度创新应用场景，根据当地国民经济和社会发展需要，依法探索实行外商投资试验性政策措施，承担开放压力测试任务，积累可复制可推广经验，促进外商投资，扩大对外开放。
明确要求的主语或事项与履行记录
-/
def check_91637a509686_23 : Rule :=
  ⟨"自贸试验区", .subject, "应当发挥扩大开放试验田作用，拓展制度创新应用场景，根据当地国民经济和社会发展需要，依法探索实行外商投资试验性政策措施，承担开放压力测试任务，积累可复制可推广经验，促进外商投资，扩大对外开放"⟩
theorem rule_91637a509686_23 (e : Evidence) :
    review check_91637a509686_23 e = .supports ↔ e.scope check_91637a509686_23.lead = .yes ∧
      e.subject check_91637a509686_23.lead = .yes ∧ frameMatches check_91637a509686_23 e = .yes ∧ e.excepted = .no ∧
      found check_91637a509686_23 e true = true ∧ found check_91637a509686_23 e false = false :=
  support_iff check_91637a509686_23 e
example : tests check_91637a509686_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第二十八条（节选）　自贸试验区应当完善口岸通关基础设施，提升监管智能化水平，推进智慧口岸建设；
明确要求的主语或事项与履行记录
-/
def check_91637a509686_28 : Rule :=
  ⟨"自贸试验区", .subject, "应当完善口岸通关基础设施，提升监管智能化水平，推进智慧口岸建设"⟩
theorem rule_91637a509686_28 (e : Evidence) :
    review check_91637a509686_28 e = .supports ↔ e.scope check_91637a509686_28.lead = .yes ∧
      e.subject check_91637a509686_28.lead = .yes ∧ frameMatches check_91637a509686_28 e = .yes ∧ e.excepted = .no ∧
      found check_91637a509686_28 e true = true ∧ found check_91637a509686_28 e false = false :=
  support_iff check_91637a509686_28 e
example : tests check_91637a509686_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第三十九条（节选）　自贸试验区应当配合金融管理部门加强金融风险监测和评估，建立与金融业务发展相适应的风险防范机制。
明确要求的主语或事项与履行记录
-/
def check_91637a509686_39 : Rule :=
  ⟨"自贸试验区", .subject, "应当配合金融管理部门加强金融风险监测和评估，建立与金融业务发展相适应的风险防范机制"⟩
theorem rule_91637a509686_39 (e : Evidence) :
    review check_91637a509686_39 e = .supports ↔ e.scope check_91637a509686_39.lead = .yes ∧
      e.subject check_91637a509686_39.lead = .yes ∧ frameMatches check_91637a509686_39 e = .yes ∧ e.excepted = .no ∧
      found check_91637a509686_39 e true = true ∧ found check_91637a509686_39 e false = false :=
  support_iff check_91637a509686_39 e
example : tests check_91637a509686_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第四十条（节选）　自贸试验区应当充分发挥本省在全面开放新格局和“一带一路”建设中的区位优势，深化改革开放，促进与周边国家互利合作，创新沿边经济社会发展模式，促进沿边地区对外开放和跨境合作，带动沿边城镇建设，推动沿边地区经济繁荣发展与社会和谐稳定。
明确要求的主语或事项与履行记录
-/
def check_91637a509686_40 : Rule :=
  ⟨"自贸试验区", .subject, "应当充分发挥本省在全面开放新格局和“一带一路”建设中的区位优势，深化改革开放，促进与周边国家互利合作，创新沿边经济社会发展模式，促进沿边地区对外开放和跨境合作，带动沿边城镇建设，推动沿边地区经济繁荣发展与社会和谐稳定"⟩
theorem rule_91637a509686_40 (e : Evidence) :
    review check_91637a509686_40 e = .supports ↔ e.scope check_91637a509686_40.lead = .yes ∧
      e.subject check_91637a509686_40.lead = .yes ∧ frameMatches check_91637a509686_40 e = .yes ∧ e.excepted = .no ∧
      found check_91637a509686_40 e true = true ∧ found check_91637a509686_40 e false = false :=
  support_iff check_91637a509686_40 e
set_option maxRecDepth 4096 in
example : tests check_91637a509686_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第四十三条（节选）　自贸试验区应当保障区内互市贸易发展所需土地、人才、资金等各项要素资源，建设完善“互联网+”互市贸易平台，拓展互市贸易产品销售渠道，发展具有地方特色的边境贸易商品市场，支持边境贸易创新发展。
明确要求的主语或事项与履行记录
-/
def check_91637a509686_43 : Rule :=
  ⟨"自贸试验区", .subject, "应当保障区内互市贸易发展所需土地、人才、资金等各项要素资源，建设完善“互联网+”互市贸易平台，拓展互市贸易产品销售渠道，发展具有地方特色的边境贸易商品市场，支持边境贸易创新发展"⟩
theorem rule_91637a509686_43 (e : Evidence) :
    review check_91637a509686_43 e = .supports ↔ e.scope check_91637a509686_43.lead = .yes ∧
      e.subject check_91637a509686_43.lead = .yes ∧ frameMatches check_91637a509686_43 e = .yes ∧ e.excepted = .no ∧
      found check_91637a509686_43 e true = true ∧ found check_91637a509686_43 e false = false :=
  support_iff check_91637a509686_43 e
example : tests check_91637a509686_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省三江并流世界自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8224b0902
原文节选
第八条（节选）　编制三江并流遗产地规划应当有利于保护其地质遗迹、生态演变过程、自然美学价值、生物多样性及濒危物种的完整性和真实性，有利于保护文物古迹和自然环境，尊重当地少数民族文化和风俗习惯。
明确要求的主语或事项与履行记录
-/
def check_66a9e790836c_8 : Rule :=
  ⟨"编制三江并流遗产地规划", .subject, "应当有利于保护其地质遗迹、生态演变过程、自然美学价值、生物多样性及濒危物种的完整性和真实性，有利于保护文物古迹和自然环境，尊重当地少数民族文化和风俗习惯"⟩
theorem rule_66a9e790836c_8 (e : Evidence) :
    review check_66a9e790836c_8 e = .supports ↔ e.scope check_66a9e790836c_8.lead = .yes ∧
      e.subject check_66a9e790836c_8.lead = .yes ∧ frameMatches check_66a9e790836c_8 e = .yes ∧ e.excepted = .no ∧
      found check_66a9e790836c_8 e true = true ∧ found check_66a9e790836c_8 e false = false :=
  support_iff check_66a9e790836c_8 e
example : tests check_66a9e790836c_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第十六条（节选）　丽江古城的所有单位、居民和商业店铺应当做好消防工作，并按照消防要求配备相应的消防器材，发现问题及时整改。
明确要求的主语或事项与履行记录
-/
def check_94c6a4fb732b_16 : Rule :=
  ⟨"丽江古城的所有单位、居民和商业店铺", .subject, "应当做好消防工作，并按照消防要求配备相应的消防器材，发现问题及时整改"⟩
theorem rule_94c6a4fb732b_16 (e : Evidence) :
    review check_94c6a4fb732b_16 e = .supports ↔ e.scope check_94c6a4fb732b_16.lead = .yes ∧
      e.subject check_94c6a4fb732b_16.lead = .yes ∧ frameMatches check_94c6a4fb732b_16 e = .yes ∧ e.excepted = .no ∧
      found check_94c6a4fb732b_16 e true = true ∧ found check_94c6a4fb732b_16 e false = false :=
  support_iff check_94c6a4fb732b_16 e
example : tests check_94c6a4fb732b_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939ac41baf7c6b
原文节选
第三条（节选）　全面实施乡村振兴战略，应当按照产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求，学习运用“千村示范、万村整治”工程经验，统筹推进农村经济建设、政治建设、文化建设、社会建设、生态文明建设和党的建设，不断缩小地区差距、城乡差距、收入差距，促进共同富裕。
明确要求的主语或事项与履行记录
-/
def check_c42008274b45_3 : Rule :=
  ⟨"全面实施乡村振兴战略，", .subject, "应当按照产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求，学习运用“千村示范、万村整治”工程经验，统筹推进农村经济建设、政治建设、文化建设、社会建设、生态文明建设和党的建设，不断缩小地区差距、城乡差距、收入差距，促进共同富裕"⟩
theorem rule_c42008274b45_3 (e : Evidence) :
    review check_c42008274b45_3 e = .supports ↔ e.scope check_c42008274b45_3.lead = .yes ∧
      e.subject check_c42008274b45_3.lead = .yes ∧ frameMatches check_c42008274b45_3 e = .yes ∧ e.excepted = .no ∧
      found check_c42008274b45_3 e true = true ∧ found check_c42008274b45_3 e false = false :=
  support_iff check_c42008274b45_3 e
set_option maxRecDepth 4096 in
example : tests check_c42008274b45_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文节选
第十六条（节选）　主要农作物审定应当按照规定进行品种试验，品种试验包括区域试验、生产试验和品种特异性、一致性、稳定性测试。
明确要求的主语或事项与履行记录
-/
def check_013ccef456ad_16 : Rule :=
  ⟨"主要农作物审定", .subject, "应当按照规定进行品种试验，品种试验包括区域试验、生产试验和品种特异性、一致性、稳定性测试"⟩
theorem rule_013ccef456ad_16 (e : Evidence) :
    review check_013ccef456ad_16 e = .supports ↔ e.scope check_013ccef456ad_16.lead = .yes ∧
      e.subject check_013ccef456ad_16.lead = .yes ∧ frameMatches check_013ccef456ad_16 e = .yes ∧ e.excepted = .no ∧
      found check_013ccef456ad_16 e true = true ∧ found check_013ccef456ad_16 e false = false :=
  support_iff check_013ccef456ad_16 e
example : tests check_013ccef456ad_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省创建生态文明建设排头兵促进条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172b5c86fc60c41
原文节选
第三十六条（节选）　县级以上人民政府应当科学发展生物制造、生物化工等产业，鼓励支持中药材绿色化、生态化、规范化种植加工和中药饮片发展，发展高端医疗产业集群；
明确要求的主语或事项与履行记录
-/
def check_289c28b8adbc_36 : Rule :=
  ⟨"县级以上人民政府", .subject, "应当科学发展生物制造、生物化工等产业，鼓励支持中药材绿色化、生态化、规范化种植加工和中药饮片发展，发展高端医疗产业集群"⟩
theorem rule_289c28b8adbc_36 (e : Evidence) :
    review check_289c28b8adbc_36 e = .supports ↔ e.scope check_289c28b8adbc_36.lead = .yes ∧
      e.subject check_289c28b8adbc_36.lead = .yes ∧ frameMatches check_289c28b8adbc_36 e = .yes ∧ e.excepted = .no ∧
      found check_289c28b8adbc_36 e true = true ∧ found check_289c28b8adbc_36 e false = false :=
  support_iff check_289c28b8adbc_36 e
example : tests check_289c28b8adbc_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第九条（节选）　发现人畜共患疫病的，应当及时通报同级卫生行政管理部门。
明确要求的前件与履行记录
-/
def check_423421a802a5_9 : Rule :=
  ⟨"发现人畜共患疫病的，", .condition, "应当及时通报同级卫生行政管理部门"⟩
theorem rule_423421a802a5_9 (e : Evidence) :
    review check_423421a802a5_9 e = .supports ↔ e.scope check_423421a802a5_9.lead = .yes ∧
      e.subject check_423421a802a5_9.lead = .yes ∧ frameMatches check_423421a802a5_9 e = .yes ∧ e.excepted = .no ∧
      found check_423421a802a5_9 e true = true ∧ found check_423421a802a5_9 e false = false :=
  support_iff check_423421a802a5_9 e
example : tests check_423421a802a5_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第十五条（节选）　单位和个人生产、使用、贮存、运输、回收、处置、排放有毒有害物质，从事加油站经营、油品运输、油品贮存以及车船拆解、修理、保养等活动，应当采取有效的防渗漏、防流失、防扬散或者其他措施，防止土壤污染。
明确要求的主语或事项与履行记录
-/
def check_ab2f3d2a2ddd_15 : Rule :=
  ⟨"单位和个人生产、使用、贮存、运输、回收、处置、排放有毒有害物质，从事加油站经营、油品运输、油品贮存以及车船拆解、修理、保养等活动，", .subject, "应当采取有效的防渗漏、防流失、防扬散或者其他措施，防止土壤污染"⟩
theorem rule_ab2f3d2a2ddd_15 (e : Evidence) :
    review check_ab2f3d2a2ddd_15 e = .supports ↔ e.scope check_ab2f3d2a2ddd_15.lead = .yes ∧
      e.subject check_ab2f3d2a2ddd_15.lead = .yes ∧ frameMatches check_ab2f3d2a2ddd_15 e = .yes ∧ e.excepted = .no ∧
      found check_ab2f3d2a2ddd_15 e true = true ∧ found check_ab2f3d2a2ddd_15 e false = false :=
  support_iff check_ab2f3d2a2ddd_15 e
example : tests check_ab2f3d2a2ddd_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a91207a0b
原文节选
第十二条（节选）　非商业经营的，应当按照有关规定向水行政主管部门缴纳水资源费。
明确要求的前件与履行记录
-/
def check_edc736bcaab6_12 : Rule :=
  ⟨"非商业经营的，", .condition, "应当按照有关规定向水行政主管部门缴纳水资源费"⟩
theorem rule_edc736bcaab6_12 (e : Evidence) :
    review check_edc736bcaab6_12 e = .supports ↔ e.scope check_edc736bcaab6_12.lead = .yes ∧
      e.subject check_edc736bcaab6_12.lead = .yes ∧ frameMatches check_edc736bcaab6_12 e = .yes ∧ e.excepted = .no ∧
      found check_edc736bcaab6_12 e true = true ∧ found check_edc736bcaab6_12 e false = false :=
  support_iff check_edc736bcaab6_12 e
example : tests check_edc736bcaab6_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第五十条（节选）　生产经营单位应当及时将本单位应急救援队伍建立情况按照国家有关规定报送负有安全生产监督管理职责的部门，并依法向社会公布。
明确要求的主语或事项与履行记录
-/
def check_2f23ad7f1a9c_50 : Rule :=
  ⟨"生产经营单位", .subject, "应当及时将本单位应急救援队伍建立情况按照国家有关规定报送负有安全生产监督管理职责的部门，并依法向社会公布"⟩
theorem rule_2f23ad7f1a9c_50 (e : Evidence) :
    review check_2f23ad7f1a9c_50 e = .supports ↔ e.scope check_2f23ad7f1a9c_50.lead = .yes ∧
      e.subject check_2f23ad7f1a9c_50.lead = .yes ∧ frameMatches check_2f23ad7f1a9c_50 e = .yes ∧ e.excepted = .no ∧
      found check_2f23ad7f1a9c_50 e true = true ∧ found check_2f23ad7f1a9c_50 e false = false :=
  support_iff check_2f23ad7f1a9c_50 e
example : tests check_2f23ad7f1a9c_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fb45a030d0
原文节选
第十三条（节选）　推广的农业技术必须经推广地区县级以上有关部门组织试验证明具有先进性、适用性和安全性。
明确要求的主语或事项与履行记录
-/
def check_793b1d32662b_13 : Rule :=
  ⟨"推广的农业技术", .subject, "必须经推广地区县级以上有关部门组织试验证明具有先进性、适用性和安全性"⟩
theorem rule_793b1d32662b_13 (e : Evidence) :
    review check_793b1d32662b_13 e = .supports ↔ e.scope check_793b1d32662b_13.lead = .yes ∧
      e.subject check_793b1d32662b_13.lead = .yes ∧ frameMatches check_793b1d32662b_13 e = .yes ∧ e.excepted = .no ∧
      found check_793b1d32662b_13 e true = true ∧ found check_793b1d32662b_13 e false = false :=
  support_iff check_793b1d32662b_13 e
example : tests check_793b1d32662b_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第三十一条（节选）　单位和个人饲养犬只，应当到公安机关办理准养证。
明确要求的主语或事项与履行记录
-/
def check_1b5e79f708cb_31 : Rule :=
  ⟨"单位和个人饲养犬只，", .subject, "应当到公安机关办理准养证"⟩
theorem rule_1b5e79f708cb_31 (e : Evidence) :
    review check_1b5e79f708cb_31 e = .supports ↔ e.scope check_1b5e79f708cb_31.lead = .yes ∧
      e.subject check_1b5e79f708cb_31.lead = .yes ∧ frameMatches check_1b5e79f708cb_31 e = .yes ∧ e.excepted = .no ∧
      found check_1b5e79f708cb_31 e true = true ∧ found check_1b5e79f708cb_31 e false = false :=
  support_iff check_1b5e79f708cb_31 e
example : tests check_1b5e79f708cb_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第五十条（节选）　引进、推广水生生物新品种，应当通过科学试验论证，并报省渔业主管部门批准。
明确要求的主语或事项与履行记录
-/
def check_3987c82b6028_50 : Rule :=
  ⟨"引进、推广水生生物新品种，", .subject, "应当通过科学试验论证，并报省渔业主管部门批准"⟩
theorem rule_3987c82b6028_50 (e : Evidence) :
    review check_3987c82b6028_50 e = .supports ↔ e.scope check_3987c82b6028_50.lead = .yes ∧
      e.subject check_3987c82b6028_50.lead = .yes ∧ frameMatches check_3987c82b6028_50 e = .yes ∧ e.excepted = .no ∧
      found check_3987c82b6028_50 e true = true ∧ found check_3987c82b6028_50 e false = false :=
  support_iff check_3987c82b6028_50 e
example : tests check_3987c82b6028_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第六条（节选）　各级人民政府及其有关部门、社会组织和单位应当在消防安全月期间集中开展消防宣传教育、灭火、应急救援及逃生自救演练等消防活动。
明确要求的主语或事项与履行记录
-/
def check_0495550ab552_6 : Rule :=
  ⟨"各级人民政府及其有关部门、社会组织和单位", .subject, "应当在消防安全月期间集中开展消防宣传教育、灭火、应急救援及逃生自救演练等消防活动"⟩
theorem rule_0495550ab552_6 (e : Evidence) :
    review check_0495550ab552_6 e = .supports ↔ e.scope check_0495550ab552_6.lead = .yes ∧
      e.subject check_0495550ab552_6.lead = .yes ∧ frameMatches check_0495550ab552_6 e = .yes ∧ e.excepted = .no ∧
      found check_0495550ab552_6 e true = true ∧ found check_0495550ab552_6 e false = false :=
  support_iff check_0495550ab552_6 e
example : tests check_0495550ab552_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第四十三条（节选）　有关县级人民政府、乡（镇）人民政府、街道办事处应当采取有效措施，调整优化农业种植结构，转变农业生产方式，推广环境友好型农业，实现化肥、农药减量增效和农业废弃物资源化利用，推进农田退水循环利用，有效防治农业面源污染。
明确要求的主语或事项与履行记录
-/
def check_d6c95ee6fdca_43 : Rule :=
  ⟨"有关县级人民政府、乡（镇）人民政府、街道办事处", .subject, "应当采取有效措施，调整优化农业种植结构，转变农业生产方式，推广环境友好型农业，实现化肥、农药减量增效和农业废弃物资源化利用，推进农田退水循环利用，有效防治农业面源污染"⟩
theorem rule_d6c95ee6fdca_43 (e : Evidence) :
    review check_d6c95ee6fdca_43 e = .supports ↔ e.scope check_d6c95ee6fdca_43.lead = .yes ∧
      e.subject check_d6c95ee6fdca_43.lead = .yes ∧ frameMatches check_d6c95ee6fdca_43 e = .yes ∧ e.excepted = .no ∧
      found check_d6c95ee6fdca_43 e true = true ∧ found check_d6c95ee6fdca_43 e false = false :=
  support_iff check_d6c95ee6fdca_43 e
example : tests check_d6c95ee6fdca_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第十六条（节选）　各级人民政府的卫生部门应当加强对戒毒技术和戒毒药品的研制、推广应用工作，协同有关部门做好对吸毒人员戒除毒瘾的工作；
明确要求的主语或事项与履行记录
-/
def check_7782c8f83ee5_16 : Rule :=
  ⟨"各级人民政府的卫生部门", .subject, "应当加强对戒毒技术和戒毒药品的研制、推广应用工作，协同有关部门做好对吸毒人员戒除毒瘾的工作"⟩
theorem rule_7782c8f83ee5_16 (e : Evidence) :
    review check_7782c8f83ee5_16 e = .supports ↔ e.scope check_7782c8f83ee5_16.lead = .yes ∧
      e.subject check_7782c8f83ee5_16.lead = .yes ∧ frameMatches check_7782c8f83ee5_16 e = .yes ∧ e.excepted = .no ∧
      found check_7782c8f83ee5_16 e true = true ∧ found check_7782c8f83ee5_16 e false = false :=
  support_iff check_7782c8f83ee5_16 e
example : tests check_7782c8f83ee5_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第十七条（节选）　铁路、公路、水上、航空、城市轨道交通和邮政、快递等经营单位以及旅馆、洗浴、会所、茶馆、酒吧、歌舞厅、网吧等娱乐服务场所，应当在显著位置设立禁毒警示标识，公布举报方式，开展禁毒宣传。
明确要求的主语或事项与履行记录
-/
def check_0b7bf317dc4a_17 : Rule :=
  ⟨"铁路、公路、水上、航空、城市轨道交通和邮政、快递等经营单位以及旅馆、洗浴、会所、茶馆、酒吧、歌舞厅、网吧等娱乐服务场所，", .subject, "应当在显著位置设立禁毒警示标识，公布举报方式，开展禁毒宣传"⟩
theorem rule_0b7bf317dc4a_17 (e : Evidence) :
    review check_0b7bf317dc4a_17 e = .supports ↔ e.scope check_0b7bf317dc4a_17.lead = .yes ∧
      e.subject check_0b7bf317dc4a_17.lead = .yes ∧ frameMatches check_0b7bf317dc4a_17 e = .yes ∧ e.excepted = .no ∧
      found check_0b7bf317dc4a_17 e true = true ∧ found check_0b7bf317dc4a_17 e false = false :=
  support_iff check_0b7bf317dc4a_17 e
example : tests check_0b7bf317dc4a_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第二十五条（节选）　吸毒人员应当每年接受艾滋病检测。
明确要求的主语或事项与履行记录
-/
def check_e18947a3f914_25 : Rule :=
  ⟨"吸毒人员", .subject, "应当每年接受艾滋病检测"⟩
theorem rule_e18947a3f914_25 (e : Evidence) :
    review check_e18947a3f914_25 e = .supports ↔ e.scope check_e18947a3f914_25.lead = .yes ∧
      e.subject check_e18947a3f914_25.lead = .yes ∧ frameMatches check_e18947a3f914_25 e = .yes ∧ e.excepted = .no ∧
      found check_e18947a3f914_25 e true = true ∧ found check_e18947a3f914_25 e false = false :=
  support_iff check_e18947a3f914_25 e
example : tests check_e18947a3f914_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第二十七条（节选）　会长缺位的，还应当自推举之日起3个月内召开会员（会员代表）大会选举产生新任会长。
明确要求的前件与履行记录
-/
def check_a92ef30ec1ab_27 : Rule :=
  ⟨"会长缺位的，还", .condition, "应当自推举之日起3个月内召开会员（会员代表）大会选举产生新任会长"⟩
theorem rule_a92ef30ec1ab_27 (e : Evidence) :
    review check_a92ef30ec1ab_27 e = .supports ↔ e.scope check_a92ef30ec1ab_27.lead = .yes ∧
      e.subject check_a92ef30ec1ab_27.lead = .yes ∧ frameMatches check_a92ef30ec1ab_27 e = .yes ∧ e.excepted = .no ∧
      found check_a92ef30ec1ab_27 e true = true ∧ found check_a92ef30ec1ab_27 e false = false :=
  support_iff check_a92ef30ec1ab_27 e
example : tests check_a92ef30ec1ab_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第三十八条（节选）　昭通市及镇雄县、威信县人民政府及其有关部门、乡（镇）人民政府和街道办事处应当加强赤水河流域农业面源污染防治，加大科技投入，推广使用安全、高效、低毒和低残留农药、有机肥以及生物可降解农用薄膜，减少化肥和农药的施用，科学处置农用薄膜、农作物秸秆等农业废弃物。
明确要求的主语或事项与履行记录
-/
def check_b8ffb56a6d1d_38 : Rule :=
  ⟨"昭通市及镇雄县、威信县人民政府及其有关部门、乡（镇）人民政府和街道办事处", .subject, "应当加强赤水河流域农业面源污染防治，加大科技投入，推广使用安全、高效、低毒和低残留农药、有机肥以及生物可降解农用薄膜，减少化肥和农药的施用，科学处置农用薄膜、农作物秸秆等农业废弃物"⟩
theorem rule_b8ffb56a6d1d_38 (e : Evidence) :
    review check_b8ffb56a6d1d_38 e = .supports ↔ e.scope check_b8ffb56a6d1d_38.lead = .yes ∧
      e.subject check_b8ffb56a6d1d_38.lead = .yes ∧ frameMatches check_b8ffb56a6d1d_38 e = .yes ∧ e.excepted = .no ∧
      found check_b8ffb56a6d1d_38 e true = true ∧ found check_b8ffb56a6d1d_38 e false = false :=
  support_iff check_b8ffb56a6d1d_38 e
example : tests check_b8ffb56a6d1d_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第三十六条（节选）　客运车站及居民住宅小区、学校、幼儿园、医院、养老院、公园等门前的道路，应当科学、合理施划人行横道线、设置安全设施和明显标志。
明确要求的主语或事项与履行记录
-/
def check_3448b42a8954_36 : Rule :=
  ⟨"客运车站及居民住宅小区、学校、幼儿园、医院、养老院、公园等门前的道路，", .subject, "应当科学、合理施划人行横道线、设置安全设施和明显标志"⟩
theorem rule_3448b42a8954_36 (e : Evidence) :
    review check_3448b42a8954_36 e = .supports ↔ e.scope check_3448b42a8954_36.lead = .yes ∧
      e.subject check_3448b42a8954_36.lead = .yes ∧ frameMatches check_3448b42a8954_36 e = .yes ∧ e.excepted = .no ∧
      found check_3448b42a8954_36 e true = true ∧ found check_3448b42a8954_36 e false = false :=
  support_iff check_3448b42a8954_36 e
example : tests check_3448b42a8954_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第四十二条（节选）　省外、境外救援队和医疗队到灾区开展紧急救援活动，各级人民政府及有关部门应当予以支持和配合。
明确要求的主语或事项与履行记录
-/
def check_d4cbab675a47_42 : Rule :=
  ⟨"省外、境外救援队和医疗队到灾区开展紧急救援活动，各级人民政府及有关部门", .subject, "应当予以支持和配合"⟩
theorem rule_d4cbab675a47_42 (e : Evidence) :
    review check_d4cbab675a47_42 e = .supports ↔ e.scope check_d4cbab675a47_42.lead = .yes ∧
      e.subject check_d4cbab675a47_42.lead = .yes ∧ frameMatches check_d4cbab675a47_42 e = .yes ∧ e.excepted = .no ∧
      found check_d4cbab675a47_42 e true = true ∧ found check_d4cbab675a47_42 e false = false :=
  support_iff check_d4cbab675a47_42 e
example : tests check_d4cbab675a47_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第三十六条（节选）　依法接受社区戒毒、解除强制隔离戒毒措施或者依法接受社区康复的未成年人所在地的乡（镇）人民政府、街道办事处应当组织村（居）民委员会和公安、卫生健康、司法行政、民政、教育等以及学校，与其父母或者其他监护人共同落实社区戒毒、社区康复和帮教措施。
明确要求的主语或事项与履行记录
-/
def check_ad2cf94bfbcd_36 : Rule :=
  ⟨"依法接受社区戒毒、解除强制隔离戒毒措施或者依法接受社区康复的未成年人所在地的乡（镇）人民政府、街道办事处", .subject, "应当组织村（居）民委员会和公安、卫生健康、司法行政、民政、教育等以及学校，与其父母或者其他监护人共同落实社区戒毒、社区康复和帮教措施"⟩
theorem rule_ad2cf94bfbcd_36 (e : Evidence) :
    review check_ad2cf94bfbcd_36 e = .supports ↔ e.scope check_ad2cf94bfbcd_36.lead = .yes ∧
      e.subject check_ad2cf94bfbcd_36.lead = .yes ∧ frameMatches check_ad2cf94bfbcd_36 e = .yes ∧ e.excepted = .no ∧
      found check_ad2cf94bfbcd_36 e true = true ∧ found check_ad2cf94bfbcd_36 e false = false :=
  support_iff check_ad2cf94bfbcd_36 e
example : tests check_ad2cf94bfbcd_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
