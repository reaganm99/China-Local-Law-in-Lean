import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第三条（节选）　自贸试验区建设应当坚持中国共产党的领导，加快实施自贸试验区提升战略，以制度创新为核心，以可复制可推广为基本要求，统筹发展与安全、开放与安全，建成我国与中亚经贸深度合作区，打造促进中西部地区高质量发展的示范样板，构建新疆融入国内国际双循环的重要枢纽，服务“一带一路”核心区建设，助力创建亚欧黄金通道和我国向西开放的桥头堡。
明确要求的主语或事项与履行记录
-/
def check_c8ed213a6287_3 : Rule :=
  ⟨"自贸试验区建设", .subject, "应当坚持中国共产党的领导，加快实施自贸试验区提升战略，以制度创新为核心，以可复制可推广为基本要求，统筹发展与安全、开放与安全，建成我国与中亚经贸深度合作区，打造促进中西部地区高质量发展的示范样板，构建新疆融入国内国际双循环的重要枢纽，服务“一带一路”核心区建设，助力创建亚欧黄金通道和我国向西开放的桥头堡"⟩
theorem rule_c8ed213a6287_3 (e : Evidence) :
    review check_c8ed213a6287_3 e = .supports ↔ e.scope check_c8ed213a6287_3.lead = .yes ∧
      e.subject check_c8ed213a6287_3.lead = .yes ∧ frameMatches check_c8ed213a6287_3 e = .yes ∧ e.excepted = .no ∧
      found check_c8ed213a6287_3 e true = true ∧ found check_c8ed213a6287_3 e false = false :=
  support_iff check_c8ed213a6287_3 e
set_option maxRecDepth 4096 in
example : tests check_c8ed213a6287_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第四条（节选）　自贸试验区应当对接国际高标准经贸规则，开展差别化探索，加强改革整体谋划和系统集成，培育壮大特色优势产业，推动全产业链创新发展，建成营商环境优良、投资贸易便利、优势产业集聚、要素资源共享、管理协同高效、辐射带动作用突出的高标准高质量自由贸易园区。
明确要求的主语或事项与履行记录
-/
def check_c8ed213a6287_4 : Rule :=
  ⟨"自贸试验区", .subject, "应当对接国际高标准经贸规则，开展差别化探索，加强改革整体谋划和系统集成，培育壮大特色优势产业，推动全产业链创新发展，建成营商环境优良、投资贸易便利、优势产业集聚、要素资源共享、管理协同高效、辐射带动作用突出的高标准高质量自由贸易园区"⟩
theorem rule_c8ed213a6287_4 (e : Evidence) :
    review check_c8ed213a6287_4 e = .supports ↔ e.scope check_c8ed213a6287_4.lead = .yes ∧
      e.subject check_c8ed213a6287_4.lead = .yes ∧ frameMatches check_c8ed213a6287_4 e = .yes ∧ e.excepted = .no ∧
      found check_c8ed213a6287_4 e true = true ∧ found check_c8ed213a6287_4 e false = false :=
  support_iff check_c8ed213a6287_4 e
set_option maxRecDepth 4096 in
example : tests check_c8ed213a6287_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第八条（节选）　自贸试验区应当加强风险防控体系建设，完善防范化解重大风险隐患机制，维护国家主权、安全、发展利益。
明确要求的主语或事项与履行记录
-/
def check_c8ed213a6287_8 : Rule :=
  ⟨"自贸试验区", .subject, "应当加强风险防控体系建设，完善防范化解重大风险隐患机制，维护国家主权、安全、发展利益"⟩
theorem rule_c8ed213a6287_8 (e : Evidence) :
    review check_c8ed213a6287_8 e = .supports ↔ e.scope check_c8ed213a6287_8.lead = .yes ∧
      e.subject check_c8ed213a6287_8.lead = .yes ∧ frameMatches check_c8ed213a6287_8 e = .yes ∧ e.excepted = .no ∧
      found check_c8ed213a6287_8 e true = true ∧ found check_c8ed213a6287_8 e false = false :=
  support_iff check_c8ed213a6287_8 e
example : tests check_c8ed213a6287_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第九条（节选）　自贸试验区应当按照统筹管理、分级负责的原则，建立权责明确、精简高效、科学合理、运转协调的管理体制。
明确要求的主语或事项与履行记录
-/
def check_c8ed213a6287_9 : Rule :=
  ⟨"自贸试验区", .subject, "应当按照统筹管理、分级负责的原则，建立权责明确、精简高效、科学合理、运转协调的管理体制"⟩
theorem rule_c8ed213a6287_9 (e : Evidence) :
    review check_c8ed213a6287_9 e = .supports ↔ e.scope check_c8ed213a6287_9.lead = .yes ∧
      e.subject check_c8ed213a6287_9.lead = .yes ∧ frameMatches check_c8ed213a6287_9 e = .yes ∧ e.excepted = .no ∧
      found check_c8ed213a6287_9 e true = true ∧ found check_c8ed213a6287_9 e false = false :=
  support_iff check_c8ed213a6287_9 e
example : tests check_c8ed213a6287_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第十四条（节选）　自治区人民政府，片区所在州、市（地）人民政府（行政公署）应当推动自贸试验区与海关特殊监管区域统筹发展，推进两类区域管理协同、布局优化、产业发展、政策支持、改革创新等事项。
明确要求的主语或事项与履行记录
-/
def check_c8ed213a6287_14 : Rule :=
  ⟨"自治区人民政府，片区所在州、市（地）人民政府（行政公署）", .subject, "应当推动自贸试验区与海关特殊监管区域统筹发展，推进两类区域管理协同、布局优化、产业发展、政策支持、改革创新等事项"⟩
theorem rule_c8ed213a6287_14 (e : Evidence) :
    review check_c8ed213a6287_14 e = .supports ↔ e.scope check_c8ed213a6287_14.lead = .yes ∧
      e.subject check_c8ed213a6287_14.lead = .yes ∧ frameMatches check_c8ed213a6287_14 e = .yes ∧ e.excepted = .no ∧
      found check_c8ed213a6287_14 e true = true ∧ found check_c8ed213a6287_14 e false = false :=
  support_iff check_c8ed213a6287_14 e
example : tests check_c8ed213a6287_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第十七条（节选）　自贸试验区应当推动建设联动创新区，形成政策联动、功能互补、优势叠加的协同发展格局。
明确要求的主语或事项与履行记录
-/
def check_c8ed213a6287_17 : Rule :=
  ⟨"自贸试验区", .subject, "应当推动建设联动创新区，形成政策联动、功能互补、优势叠加的协同发展格局"⟩
theorem rule_c8ed213a6287_17 (e : Evidence) :
    review check_c8ed213a6287_17 e = .supports ↔ e.scope check_c8ed213a6287_17.lead = .yes ∧
      e.subject check_c8ed213a6287_17.lead = .yes ∧ frameMatches check_c8ed213a6287_17 e = .yes ∧ e.excepted = .no ∧
      found check_c8ed213a6287_17 e true = true ∧ found check_c8ed213a6287_17 e false = false :=
  support_iff check_c8ed213a6287_17 e
example : tests check_c8ed213a6287_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第二十一条（节选）　自贸试验区应当构建对外投资政策促进、服务保障和风险防控体系，完善境外投资全周期监管与服务，建立境外投资风险预警和应急处置机制。
明确要求的主语或事项与履行记录
-/
def check_c8ed213a6287_21 : Rule :=
  ⟨"自贸试验区", .subject, "应当构建对外投资政策促进、服务保障和风险防控体系，完善境外投资全周期监管与服务，建立境外投资风险预警和应急处置机制"⟩
theorem rule_c8ed213a6287_21 (e : Evidence) :
    review check_c8ed213a6287_21 e = .supports ↔ e.scope check_c8ed213a6287_21.lead = .yes ∧
      e.subject check_c8ed213a6287_21.lead = .yes ∧ frameMatches check_c8ed213a6287_21 e = .yes ∧ e.excepted = .no ∧
      found check_c8ed213a6287_21 e true = true ∧ found check_c8ed213a6287_21 e false = false :=
  support_iff check_c8ed213a6287_21 e
example : tests check_c8ed213a6287_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第二十九条（节选）　自治区人民政府，片区所在州、市（地）人民政府（行政公署）以及有关部门应当立足自贸试验区区位优势，打造周边国家初级产品整合集成中心；
明确要求的主语或事项与履行记录
-/
def check_c8ed213a6287_29 : Rule :=
  ⟨"自治区人民政府，片区所在州、市（地）人民政府（行政公署）以及有关部门", .subject, "应当立足自贸试验区区位优势，打造周边国家初级产品整合集成中心"⟩
theorem rule_c8ed213a6287_29 (e : Evidence) :
    review check_c8ed213a6287_29 e = .supports ↔ e.scope check_c8ed213a6287_29.lead = .yes ∧
      e.subject check_c8ed213a6287_29.lead = .yes ∧ frameMatches check_c8ed213a6287_29 e = .yes ∧ e.excepted = .no ∧
      found check_c8ed213a6287_29 e true = true ∧ found check_c8ed213a6287_29 e false = false :=
  support_iff check_c8ed213a6287_29 e
example : tests check_c8ed213a6287_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第三十条（节选）　自贸试验区应当发展高质量棉纺织业，建设国家优质棉纱生产基地，推动棉花产业和化纤产业耦合发展；
明确要求的主语或事项与履行记录
-/
def check_c8ed213a6287_30 : Rule :=
  ⟨"自贸试验区", .subject, "应当发展高质量棉纺织业，建设国家优质棉纱生产基地，推动棉花产业和化纤产业耦合发展"⟩
theorem rule_c8ed213a6287_30 (e : Evidence) :
    review check_c8ed213a6287_30 e = .supports ↔ e.scope check_c8ed213a6287_30.lead = .yes ∧
      e.subject check_c8ed213a6287_30.lead = .yes ∧ frameMatches check_c8ed213a6287_30 e = .yes ∧ e.excepted = .no ∧
      found check_c8ed213a6287_30 e true = true ∧ found check_c8ed213a6287_30 e false = false :=
  support_iff check_c8ed213a6287_30 e
example : tests check_c8ed213a6287_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第三十一条（节选）　自贸试验区应当依托石油化工产业基础，推动延链补链强链；
明确要求的主语或事项与履行记录
-/
def check_c8ed213a6287_31 : Rule :=
  ⟨"自贸试验区", .subject, "应当依托石油化工产业基础，推动延链补链强链"⟩
theorem rule_c8ed213a6287_31 (e : Evidence) :
    review check_c8ed213a6287_31 e = .supports ↔ e.scope check_c8ed213a6287_31.lead = .yes ∧
      e.subject check_c8ed213a6287_31.lead = .yes ∧ frameMatches check_c8ed213a6287_31 e = .yes ∧ e.excepted = .no ∧
      found check_c8ed213a6287_31 e true = true ∧ found check_c8ed213a6287_31 e false = false :=
  support_iff check_c8ed213a6287_31 e
example : tests check_c8ed213a6287_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第三十四条（节选）　自贸试验区应当加强与国内其他自贸试验区在交通物流、能源开发、加工制造、科技研发、文化旅游等方面的合作，建立产业协作发展机制，创新合作模式，推动产业布局统筹协调和产业链集群化，形成共生互补的产业生态体系，实现区域优势互补、互利共赢。
明确要求的主语或事项与履行记录
-/
def check_c8ed213a6287_34 : Rule :=
  ⟨"自贸试验区", .subject, "应当加强与国内其他自贸试验区在交通物流、能源开发、加工制造、科技研发、文化旅游等方面的合作，建立产业协作发展机制，创新合作模式，推动产业布局统筹协调和产业链集群化，形成共生互补的产业生态体系，实现区域优势互补、互利共赢"⟩
theorem rule_c8ed213a6287_34 (e : Evidence) :
    review check_c8ed213a6287_34 e = .supports ↔ e.scope check_c8ed213a6287_34.lead = .yes ∧
      e.subject check_c8ed213a6287_34.lead = .yes ∧ frameMatches check_c8ed213a6287_34 e = .yes ∧ e.excepted = .no ∧
      found check_c8ed213a6287_34 e true = true ∧ found check_c8ed213a6287_34 e false = false :=
  support_iff check_c8ed213a6287_34 e
set_option maxRecDepth 4096 in
example : tests check_c8ed213a6287_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第三十九条（节选）　自贸试验区应当加强重大风险识别和系统性金融风险防范，依托信息技术创新风险研判和风险防控手段，建立联防联控机制，完善金融分类监管机制，提升金融风险防控能力。
明确要求的主语或事项与履行记录
-/
def check_c8ed213a6287_39 : Rule :=
  ⟨"自贸试验区", .subject, "应当加强重大风险识别和系统性金融风险防范，依托信息技术创新风险研判和风险防控手段，建立联防联控机制，完善金融分类监管机制，提升金融风险防控能力"⟩
theorem rule_c8ed213a6287_39 (e : Evidence) :
    review check_c8ed213a6287_39 e = .supports ↔ e.scope check_c8ed213a6287_39.lead = .yes ∧
      e.subject check_c8ed213a6287_39.lead = .yes ∧ frameMatches check_c8ed213a6287_39 e = .yes ∧ e.excepted = .no ∧
      found check_c8ed213a6287_39 e true = true ∧ found check_c8ed213a6287_39 e false = false :=
  support_iff check_c8ed213a6287_39 e
example : tests check_c8ed213a6287_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第四十条（节选）　自贸试验区应当加强服务“一带一路”核心区建设，落实国家签署的多双边经贸合作协议，探索建立健全多双边经贸合作机制和创新经贸规则，参与或者承办上海合作组织、中国和中亚五国相关合作机制、中亚区域经济合作等相关活动，服务和融入以国内大循环为主体、国内国际双循环相互促进的新发展格局。
明确要求的主语或事项与履行记录
-/
def check_c8ed213a6287_40 : Rule :=
  ⟨"自贸试验区", .subject, "应当加强服务“一带一路”核心区建设，落实国家签署的多双边经贸合作协议，探索建立健全多双边经贸合作机制和创新经贸规则，参与或者承办上海合作组织、中国和中亚五国相关合作机制、中亚区域经济合作等相关活动，服务和融入以国内大循环为主体、国内国际双循环相互促进的新发展格局"⟩
theorem rule_c8ed213a6287_40 (e : Evidence) :
    review check_c8ed213a6287_40 e = .supports ↔ e.scope check_c8ed213a6287_40.lead = .yes ∧
      e.subject check_c8ed213a6287_40.lead = .yes ∧ frameMatches check_c8ed213a6287_40 e = .yes ∧ e.excepted = .no ∧
      found check_c8ed213a6287_40 e true = true ∧ found check_c8ed213a6287_40 e false = false :=
  support_iff check_c8ed213a6287_40 e
set_option maxRecDepth 4096 in
example : tests check_c8ed213a6287_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第四十二条（节选）　自贸试验区应当发挥中欧班列（乌鲁木齐）集结中心核心枢纽功能，支持提升运营规模、效率和质量，建立多功能、综合性、数字化中欧班列服务平台，优化、拓展班列线路，布局境外营销服务网络。
明确要求的主语或事项与履行记录
-/
def check_c8ed213a6287_42 : Rule :=
  ⟨"自贸试验区", .subject, "应当发挥中欧班列（乌鲁木齐）集结中心核心枢纽功能，支持提升运营规模、效率和质量，建立多功能、综合性、数字化中欧班列服务平台，优化、拓展班列线路，布局境外营销服务网络"⟩
theorem rule_c8ed213a6287_42 (e : Evidence) :
    review check_c8ed213a6287_42 e = .supports ↔ e.scope check_c8ed213a6287_42.lead = .yes ∧
      e.subject check_c8ed213a6287_42.lead = .yes ∧ frameMatches check_c8ed213a6287_42 e = .yes ∧ e.excepted = .no ∧
      found check_c8ed213a6287_42 e true = true ∧ found check_c8ed213a6287_42 e false = false :=
  support_iff check_c8ed213a6287_42 e
example : tests check_c8ed213a6287_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第四十六条（节选）　自贸试验区应当依托自然风光和人文风情，打造具有世界影响力的丝绸之路旅游走廊；
明确要求的主语或事项与履行记录
-/
def check_c8ed213a6287_46 : Rule :=
  ⟨"自贸试验区", .subject, "应当依托自然风光和人文风情，打造具有世界影响力的丝绸之路旅游走廊"⟩
theorem rule_c8ed213a6287_46 (e : Evidence) :
    review check_c8ed213a6287_46 e = .supports ↔ e.scope check_c8ed213a6287_46.lead = .yes ∧
      e.subject check_c8ed213a6287_46.lead = .yes ∧ frameMatches check_c8ed213a6287_46 e = .yes ∧ e.excepted = .no ∧
      found check_c8ed213a6287_46 e true = true ∧ found check_c8ed213a6287_46 e false = false :=
  support_iff check_c8ed213a6287_46 e
example : tests check_c8ed213a6287_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第四十九条（节选）　自贸试验区应当不断优化法治环境、政务环境、市场环境、社会环境，深化行政管理体制机制、投资、贸易、金融等各领域的改革创新，营造市场化、法治化、国际化营商环境。
明确要求的主语或事项与履行记录
-/
def check_c8ed213a6287_49 : Rule :=
  ⟨"自贸试验区", .subject, "应当不断优化法治环境、政务环境、市场环境、社会环境，深化行政管理体制机制、投资、贸易、金融等各领域的改革创新，营造市场化、法治化、国际化营商环境"⟩
theorem rule_c8ed213a6287_49 (e : Evidence) :
    review check_c8ed213a6287_49 e = .supports ↔ e.scope check_c8ed213a6287_49.lead = .yes ∧
      e.subject check_c8ed213a6287_49.lead = .yes ∧ frameMatches check_c8ed213a6287_49 e = .yes ∧ e.excepted = .no ∧
      found check_c8ed213a6287_49 e true = true ∧ found check_c8ed213a6287_49 e false = false :=
  support_iff check_c8ed213a6287_49 e
example : tests check_c8ed213a6287_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第五十条（节选）　自贸试验区应当强化公共服务职能，创新政务服务模式；
明确要求的主语或事项与履行记录
-/
def check_c8ed213a6287_50 : Rule :=
  ⟨"自贸试验区", .subject, "应当强化公共服务职能，创新政务服务模式"⟩
theorem rule_c8ed213a6287_50 (e : Evidence) :
    review check_c8ed213a6287_50 e = .supports ↔ e.scope check_c8ed213a6287_50.lead = .yes ∧
      e.subject check_c8ed213a6287_50.lead = .yes ∧ frameMatches check_c8ed213a6287_50 e = .yes ∧ e.excepted = .no ∧
      found check_c8ed213a6287_50 e true = true ∧ found check_c8ed213a6287_50 e false = false :=
  support_iff check_c8ed213a6287_50 e
example : tests check_c8ed213a6287_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第五十二条（节选）　自贸试验区应当健全企业信用信息归集、共享和应用制度，将企业信用信息纳入统一的信用信息公示系统，推动部门间履职信息共享，完善守信激励和失信惩戒机制。
明确要求的主语或事项与履行记录
-/
def check_c8ed213a6287_52 : Rule :=
  ⟨"自贸试验区", .subject, "应当健全企业信用信息归集、共享和应用制度，将企业信用信息纳入统一的信用信息公示系统，推动部门间履职信息共享，完善守信激励和失信惩戒机制"⟩
theorem rule_c8ed213a6287_52 (e : Evidence) :
    review check_c8ed213a6287_52 e = .supports ↔ e.scope check_c8ed213a6287_52.lead = .yes ∧
      e.subject check_c8ed213a6287_52.lead = .yes ∧ frameMatches check_c8ed213a6287_52 e = .yes ∧ e.excepted = .no ∧
      found check_c8ed213a6287_52 e true = true ∧ found check_c8ed213a6287_52 e false = false :=
  support_iff check_c8ed213a6287_52 e
example : tests check_c8ed213a6287_52 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第五十三条（节选）　自贸试验区应当完善创新人才集聚和培育机制，集聚高层次和急需紧缺人才；
明确要求的主语或事项与履行记录
-/
def check_c8ed213a6287_53 : Rule :=
  ⟨"自贸试验区", .subject, "应当完善创新人才集聚和培育机制，集聚高层次和急需紧缺人才"⟩
theorem rule_c8ed213a6287_53 (e : Evidence) :
    review check_c8ed213a6287_53 e = .supports ↔ e.scope check_c8ed213a6287_53.lead = .yes ∧
      e.subject check_c8ed213a6287_53.lead = .yes ∧ frameMatches check_c8ed213a6287_53 e = .yes ∧ e.excepted = .no ∧
      found check_c8ed213a6287_53 e true = true ∧ found check_c8ed213a6287_53 e false = false :=
  support_iff check_c8ed213a6287_53 e
example : tests check_c8ed213a6287_53 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第五十五条（节选）　自贸试验区应当建立有关营商环境的投诉、举报机制，畅通投诉、举报渠道，及时受理投诉、举报并依法处理，保护经营主体合法权益。
明确要求的主语或事项与履行记录
-/
def check_c8ed213a6287_55 : Rule :=
  ⟨"自贸试验区", .subject, "应当建立有关营商环境的投诉、举报机制，畅通投诉、举报渠道，及时受理投诉、举报并依法处理，保护经营主体合法权益"⟩
theorem rule_c8ed213a6287_55 (e : Evidence) :
    review check_c8ed213a6287_55 e = .supports ↔ e.scope check_c8ed213a6287_55.lead = .yes ∧
      e.subject check_c8ed213a6287_55.lead = .yes ∧ frameMatches check_c8ed213a6287_55 e = .yes ∧ e.excepted = .no ∧
      found check_c8ed213a6287_55 e true = true ∧ found check_c8ed213a6287_55 e false = false :=
  support_iff check_c8ed213a6287_55 e
example : tests check_c8ed213a6287_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第五十七条（节选）　自贸试验区应当建立健全商事纠纷多元化解决机制，借鉴国际规则，推进协商、调解、仲裁、诉讼等纠纷解决方式合理衔接；
明确要求的主语或事项与履行记录
-/
def check_c8ed213a6287_57 : Rule :=
  ⟨"自贸试验区", .subject, "应当建立健全商事纠纷多元化解决机制，借鉴国际规则，推进协商、调解、仲裁、诉讼等纠纷解决方式合理衔接"⟩
theorem rule_c8ed213a6287_57 (e : Evidence) :
    review check_c8ed213a6287_57 e = .supports ↔ e.scope check_c8ed213a6287_57.lead = .yes ∧
      e.subject check_c8ed213a6287_57.lead = .yes ∧ frameMatches check_c8ed213a6287_57 e = .yes ∧ e.excepted = .no ∧
      found check_c8ed213a6287_57 e true = true ∧ found check_c8ed213a6287_57 e false = false :=
  support_iff check_c8ed213a6287_57 e
example : tests check_c8ed213a6287_57 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第五十八条（节选）　自贸试验区应当运用国家和自治区知识产权公共服务平台，提供便利化、专业化知识产权服务，完善知识产权保护制度，建立多元化知识产权争端解决与维权援助机制，完善行政保护与司法保护衔接机制。
明确要求的主语或事项与履行记录
-/
def check_c8ed213a6287_58 : Rule :=
  ⟨"自贸试验区", .subject, "应当运用国家和自治区知识产权公共服务平台，提供便利化、专业化知识产权服务，完善知识产权保护制度，建立多元化知识产权争端解决与维权援助机制，完善行政保护与司法保护衔接机制"⟩
theorem rule_c8ed213a6287_58 (e : Evidence) :
    review check_c8ed213a6287_58 e = .supports ↔ e.scope check_c8ed213a6287_58.lead = .yes ∧
      e.subject check_c8ed213a6287_58.lead = .yes ∧ frameMatches check_c8ed213a6287_58 e = .yes ∧ e.excepted = .no ∧
      found check_c8ed213a6287_58 e true = true ∧ found check_c8ed213a6287_58 e false = false :=
  support_iff check_c8ed213a6287_58 e
example : tests check_c8ed213a6287_58 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第四条（节选）　试验区的建设和发展，应当坚持党的领导，坚持统筹发展与安全、维护边境稳定，坚持改革创新、先行先试，坚持兵地融合、中央企业和地方共建，坚持点面结合、联动发展，坚持生态优先、绿色低碳。
明确要求的主语或事项与履行记录
-/
def check_8f1bbb8eef54_4 : Rule :=
  ⟨"试验区的建设和发展，", .subject, "应当坚持党的领导，坚持统筹发展与安全、维护边境稳定，坚持改革创新、先行先试，坚持兵地融合、中央企业和地方共建，坚持点面结合、联动发展，坚持生态优先、绿色低碳"⟩
theorem rule_8f1bbb8eef54_4 (e : Evidence) :
    review check_8f1bbb8eef54_4 e = .supports ↔ e.scope check_8f1bbb8eef54_4.lead = .yes ∧
      e.subject check_8f1bbb8eef54_4.lead = .yes ∧ frameMatches check_8f1bbb8eef54_4 e = .yes ∧ e.excepted = .no ∧
      found check_8f1bbb8eef54_4 e true = true ∧ found check_8f1bbb8eef54_4 e false = false :=
  support_iff check_8f1bbb8eef54_4 e
example : tests check_8f1bbb8eef54_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第五条（节选）　试验区是对中亚合作、向西开放的重要窗口，应当按照丝绸之路经济带的重要支点、与中亚国家合作的重要平台、沿边地区经济发展新的增长极、维护边境和国土安全的重要屏障的战略定位，建设经济繁荣、生态优美、宜业宜居、民族团结、睦邻友好、引领开放的发展新区。
明确要求的主语或事项与履行记录
-/
def check_8f1bbb8eef54_5 : Rule :=
  ⟨"试验区是对中亚合作、向西开放的重要窗口，", .subject, "应当按照丝绸之路经济带的重要支点、与中亚国家合作的重要平台、沿边地区经济发展新的增长极、维护边境和国土安全的重要屏障的战略定位，建设经济繁荣、生态优美、宜业宜居、民族团结、睦邻友好、引领开放的发展新区"⟩
theorem rule_8f1bbb8eef54_5 (e : Evidence) :
    review check_8f1bbb8eef54_5 e = .supports ↔ e.scope check_8f1bbb8eef54_5.lead = .yes ∧
      e.subject check_8f1bbb8eef54_5.lead = .yes ∧ frameMatches check_8f1bbb8eef54_5 e = .yes ∧ e.excepted = .no ∧
      found check_8f1bbb8eef54_5 e true = true ∧ found check_8f1bbb8eef54_5 e false = false :=
  support_iff check_8f1bbb8eef54_5 e
example : tests check_8f1bbb8eef54_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第八条（节选）　自治区人民政府应当加强对试验区建设的组织领导，建立试验区工作协调机制，统筹指导、帮助支持试验区落实重点任务，实施重大改革举措和项目，布局重大创新平台，推进试验区对内对外双向开放。
明确要求的主语或事项与履行记录
-/
def check_8f1bbb8eef54_8 : Rule :=
  ⟨"自治区人民政府", .subject, "应当加强对试验区建设的组织领导，建立试验区工作协调机制，统筹指导、帮助支持试验区落实重点任务，实施重大改革举措和项目，布局重大创新平台，推进试验区对内对外双向开放"⟩
theorem rule_8f1bbb8eef54_8 (e : Evidence) :
    review check_8f1bbb8eef54_8 e = .supports ↔ e.scope check_8f1bbb8eef54_8.lead = .yes ∧
      e.subject check_8f1bbb8eef54_8.lead = .yes ∧ frameMatches check_8f1bbb8eef54_8 e = .yes ∧ e.excepted = .no ∧
      found check_8f1bbb8eef54_8 e true = true ∧ found check_8f1bbb8eef54_8 e false = false :=
  support_iff check_8f1bbb8eef54_8 e
example : tests check_8f1bbb8eef54_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第十八条（节选）　试验区应当综合考虑资源环境承载能力、国土空间开发适宜性、区位特点、资源禀赋、产业基础和交通优势等因素，按照辐射周边、协同发展的思路，进行试验区建设规划布局。
明确要求的主语或事项与履行记录
-/
def check_8f1bbb8eef54_18 : Rule :=
  ⟨"试验区", .subject, "应当综合考虑资源环境承载能力、国土空间开发适宜性、区位特点、资源禀赋、产业基础和交通优势等因素，按照辐射周边、协同发展的思路，进行试验区建设规划布局"⟩
theorem rule_8f1bbb8eef54_18 (e : Evidence) :
    review check_8f1bbb8eef54_18 e = .supports ↔ e.scope check_8f1bbb8eef54_18.lead = .yes ∧
      e.subject check_8f1bbb8eef54_18.lead = .yes ∧ frameMatches check_8f1bbb8eef54_18 e = .yes ∧ e.excepted = .no ∧
      found check_8f1bbb8eef54_18 e true = true ∧ found check_8f1bbb8eef54_18 e false = false :=
  support_iff check_8f1bbb8eef54_18 e
example : tests check_8f1bbb8eef54_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第二十一条（节选）　试验区的土地利用应当坚持节约集约原则，合理安排用地规模，明确土地开发时限，严格落实土地用途管制制度，科学控制土地利用强度，提高土地产出效益，实现可持续发展。
明确要求的主语或事项与履行记录
-/
def check_8f1bbb8eef54_21 : Rule :=
  ⟨"试验区的土地利用", .subject, "应当坚持节约集约原则，合理安排用地规模，明确土地开发时限，严格落实土地用途管制制度，科学控制土地利用强度，提高土地产出效益，实现可持续发展"⟩
theorem rule_8f1bbb8eef54_21 (e : Evidence) :
    review check_8f1bbb8eef54_21 e = .supports ↔ e.scope check_8f1bbb8eef54_21.lead = .yes ∧
      e.subject check_8f1bbb8eef54_21.lead = .yes ∧ frameMatches check_8f1bbb8eef54_21 e = .yes ∧ e.excepted = .no ∧
      found check_8f1bbb8eef54_21 e true = true ∧ found check_8f1bbb8eef54_21 e false = false :=
  support_iff check_8f1bbb8eef54_21 e
example : tests check_8f1bbb8eef54_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第二十二条（节选）　试验区产业用地应当符合法律法规、政策规定，保障重点产业用地需求，加强公共服务、基础设施建设等用地保障。
明确要求的主语或事项与履行记录
-/
def check_8f1bbb8eef54_22 : Rule :=
  ⟨"试验区产业用地", .subject, "应当符合法律法规、政策规定，保障重点产业用地需求，加强公共服务、基础设施建设等用地保障"⟩
theorem rule_8f1bbb8eef54_22 (e : Evidence) :
    review check_8f1bbb8eef54_22 e = .supports ↔ e.scope check_8f1bbb8eef54_22.lead = .yes ∧
      e.subject check_8f1bbb8eef54_22.lead = .yes ∧ frameMatches check_8f1bbb8eef54_22 e = .yes ∧ e.excepted = .no ∧
      found check_8f1bbb8eef54_22 e true = true ∧ found check_8f1bbb8eef54_22 e false = false :=
  support_iff check_8f1bbb8eef54_22 e
example : tests check_8f1bbb8eef54_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第三十三条（节选）　试验区应当设立专项发展资金，按照市场化、法治化原则整合资源，建立地方财政资金、社会资本广泛参与的试验区产业发展基金，用于产业扶持、人才服务、科研资助、创业扶持、基础设施和公共设施建设等支出。
明确要求的主语或事项与履行记录
-/
def check_8f1bbb8eef54_33 : Rule :=
  ⟨"试验区", .subject, "应当设立专项发展资金，按照市场化、法治化原则整合资源，建立地方财政资金、社会资本广泛参与的试验区产业发展基金，用于产业扶持、人才服务、科研资助、创业扶持、基础设施和公共设施建设等支出"⟩
theorem rule_8f1bbb8eef54_33 (e : Evidence) :
    review check_8f1bbb8eef54_33 e = .supports ↔ e.scope check_8f1bbb8eef54_33.lead = .yes ∧
      e.subject check_8f1bbb8eef54_33.lead = .yes ∧ frameMatches check_8f1bbb8eef54_33 e = .yes ∧ e.excepted = .no ∧
      found check_8f1bbb8eef54_33 e true = true ∧ found check_8f1bbb8eef54_33 e false = false :=
  support_iff check_8f1bbb8eef54_33 e
example : tests check_8f1bbb8eef54_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第五十条（节选）　试验区严格执行全国统一的市场准入负面清单制度，制定市场准入、产业发展、招商引资、招标投标、政府采购、经营行为规范、资质标准等涉及市场主体经济活动的规范性文件和政策措施，应当进行公平竞争审查。
明确要求的主语或事项与履行记录
-/
def check_8f1bbb8eef54_50 : Rule :=
  ⟨"试验区严格执行全国统一的市场准入负面清单制度，制定市场准入、产业发展、招商引资、招标投标、政府采购、经营行为规范、资质标准等涉及市场主体经济活动的规范性文件和政策措施，", .subject, "应当进行公平竞争审查"⟩
theorem rule_8f1bbb8eef54_50 (e : Evidence) :
    review check_8f1bbb8eef54_50 e = .supports ↔ e.scope check_8f1bbb8eef54_50.lead = .yes ∧
      e.subject check_8f1bbb8eef54_50.lead = .yes ∧ frameMatches check_8f1bbb8eef54_50 e = .yes ∧ e.excepted = .no ∧
      found check_8f1bbb8eef54_50 e true = true ∧ found check_8f1bbb8eef54_50 e false = false :=
  support_iff check_8f1bbb8eef54_50 e
example : tests check_8f1bbb8eef54_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第十五条（节选）　县级以上人民政府应当将中医医疗机构纳入突发公共卫生事件应急管理体系，建立疾病预防控制机构与中医药主管部门信息共享机制，加强中医药应急物资、设备、设施、技术与人才资源储备，发挥中医药在突发公共卫生事件应急处置中的作用，实行中西医联合救治，建立中医药全程参与机制。
明确要求的主语或事项与履行记录
-/
def check_731d4972a73f_15 : Rule :=
  ⟨"县级以上人民政府", .subject, "应当将中医医疗机构纳入突发公共卫生事件应急管理体系，建立疾病预防控制机构与中医药主管部门信息共享机制，加强中医药应急物资、设备、设施、技术与人才资源储备，发挥中医药在突发公共卫生事件应急处置中的作用，实行中西医联合救治，建立中医药全程参与机制"⟩
theorem rule_731d4972a73f_15 (e : Evidence) :
    review check_731d4972a73f_15 e = .supports ↔ e.scope check_731d4972a73f_15.lead = .yes ∧
      e.subject check_731d4972a73f_15.lead = .yes ∧ frameMatches check_731d4972a73f_15 e = .yes ∧ e.excepted = .no ∧
      found check_731d4972a73f_15 e true = true ∧ found check_731d4972a73f_15 e false = false :=
  support_iff check_731d4972a73f_15 e
set_option maxRecDepth 4096 in
example : tests check_731d4972a73f_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第四十五条（节选）　县级以上人民政府应当支持医疗机构、科研机构、高等院校、企业开展国际交流，推动中医药发展积极融入中国（新疆）自由贸易试验区建设，与周边国家和其他国家开展中医药学术研究、人才培养、对外贸易、健康服务、文化传播等领域的国际交流与合作，建设中医药海外中心，发展中医药服务贸易，促进中医药的国际传播和推广。
明确要求的主语或事项与履行记录
-/
def check_731d4972a73f_45 : Rule :=
  ⟨"县级以上人民政府", .subject, "应当支持医疗机构、科研机构、高等院校、企业开展国际交流，推动中医药发展积极融入中国（新疆）自由贸易试验区建设，与周边国家和其他国家开展中医药学术研究、人才培养、对外贸易、健康服务、文化传播等领域的国际交流与合作，建设中医药海外中心，发展中医药服务贸易，促进中医药的国际传播和推广"⟩
theorem rule_731d4972a73f_45 (e : Evidence) :
    review check_731d4972a73f_45 e = .supports ↔ e.scope check_731d4972a73f_45.lead = .yes ∧
      e.subject check_731d4972a73f_45.lead = .yes ∧ frameMatches check_731d4972a73f_45 e = .yes ∧ e.excepted = .no ∧
      found check_731d4972a73f_45 e true = true ∧ found check_731d4972a73f_45 e false = false :=
  support_iff check_731d4972a73f_45 e
set_option maxRecDepth 4096 in
example : tests check_731d4972a73f_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda
原文节选
第十七条（节选）　所提意见和建议已经采纳或者部分采纳的，应当将采纳的情况答复代表；
明确要求的前件与履行记录
-/
def check_2f7eb99c2b52_17 : Rule :=
  ⟨"所提意见和建议已经采纳或者部分采纳的，", .condition, "应当将采纳的情况答复代表"⟩
theorem rule_2f7eb99c2b52_17 (e : Evidence) :
    review check_2f7eb99c2b52_17 e = .supports ↔ e.scope check_2f7eb99c2b52_17.lead = .yes ∧
      e.subject check_2f7eb99c2b52_17.lead = .yes ∧ frameMatches check_2f7eb99c2b52_17 e = .yes ∧ e.excepted = .no ∧
      found check_2f7eb99c2b52_17 e true = true ∧ found check_2f7eb99c2b52_17 e false = false :=
  support_iff check_2f7eb99c2b52_17 e
example : tests check_2f7eb99c2b52_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第四十二条（节选）　中国（新疆）自由贸易试验区、喀什和霍尔果斯经济开发区、塔城重点开发开放试验区等重点开发开放平台应当在优化营商环境方面发挥示范引领作用，先行先试有利于优化营商环境的各项措施。
明确要求的主语或事项与履行记录
-/
def check_a23cba3fdac8_42 : Rule :=
  ⟨"中国（新疆）自由贸易试验区、喀什和霍尔果斯经济开发区、塔城重点开发开放试验区等重点开发开放平台", .subject, "应当在优化营商环境方面发挥示范引领作用，先行先试有利于优化营商环境的各项措施"⟩
theorem rule_a23cba3fdac8_42 (e : Evidence) :
    review check_a23cba3fdac8_42 e = .supports ↔ e.scope check_a23cba3fdac8_42.lead = .yes ∧
      e.subject check_a23cba3fdac8_42.lead = .yes ∧ frameMatches check_a23cba3fdac8_42 e = .yes ∧ e.excepted = .no ∧
      found check_a23cba3fdac8_42 e true = true ∧ found check_a23cba3fdac8_42 e false = false :=
  support_iff check_a23cba3fdac8_42 e
example : tests check_a23cba3fdac8_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区便民警务站条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018160500a843a6f
原文节选
第十条（节选）　便民警务站应当按照有关规定配备必要的执法执勤、办公通讯、交通工具、物防技防、便民服务等装备和设施。
明确要求的主语或事项与履行记录
-/
def check_9b4a4ddc488d_10 : Rule :=
  ⟨"便民警务站", .subject, "应当按照有关规定配备必要的执法执勤、办公通讯、交通工具、物防技防、便民服务等装备和设施"⟩
theorem rule_9b4a4ddc488d_10 (e : Evidence) :
    review check_9b4a4ddc488d_10 e = .supports ↔ e.scope check_9b4a4ddc488d_10.lead = .yes ∧
      e.subject check_9b4a4ddc488d_10.lead = .yes ∧ frameMatches check_9b4a4ddc488d_10 e = .yes ∧ e.excepted = .no ∧
      found check_9b4a4ddc488d_10 e true = true ∧ found check_9b4a4ddc488d_10 e false = false :=
  support_iff check_9b4a4ddc488d_10 e
example : tests check_9b4a4ddc488d_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区便民警务站条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018160500a843a6f
原文节选
第十一条（节选）　便民警务站工作人员应当依法履职、严格执法、遵守纪律、清正廉洁，其依法履职行为受法律保护。
明确要求的主语或事项与履行记录
-/
def check_9b4a4ddc488d_11 : Rule :=
  ⟨"便民警务站工作人员", .subject, "应当依法履职、严格执法、遵守纪律、清正廉洁，其依法履职行为受法律保护"⟩
theorem rule_9b4a4ddc488d_11 (e : Evidence) :
    review check_9b4a4ddc488d_11 e = .supports ↔ e.scope check_9b4a4ddc488d_11.lead = .yes ∧
      e.subject check_9b4a4ddc488d_11.lead = .yes ∧ frameMatches check_9b4a4ddc488d_11 e = .yes ∧ e.excepted = .no ∧
      found check_9b4a4ddc488d_11 e true = true ∧ found check_9b4a4ddc488d_11 e false = false :=
  support_iff check_9b4a4ddc488d_11 e
example : tests check_9b4a4ddc488d_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第二十九条（节选）　自治区人民政府、兵团以及边境所在的县级以上人民政府、师（市）、团（场）应当建立健全人防、物防、技防相结合的边境保密工作防控体系。
明确要求的主语或事项与履行记录
-/
def check_9e7a6b658a8c_29 : Rule :=
  ⟨"自治区人民政府、兵团以及边境所在的县级以上人民政府、师（市）、团（场）", .subject, "应当建立健全人防、物防、技防相结合的边境保密工作防控体系"⟩
theorem rule_9e7a6b658a8c_29 (e : Evidence) :
    review check_9e7a6b658a8c_29 e = .supports ↔ e.scope check_9e7a6b658a8c_29.lead = .yes ∧
      e.subject check_9e7a6b658a8c_29.lead = .yes ∧ frameMatches check_9e7a6b658a8c_29 e = .yes ∧ e.excepted = .no ∧
      found check_9e7a6b658a8c_29 e true = true ∧ found check_9e7a6b658a8c_29 e false = false :=
  support_iff check_9e7a6b658a8c_29 e
example : tests check_9e7a6b658a8c_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第三十四条（节选）　试验检测机构应当执行公路建设工程试验检测有关标准和规范，向委托单位出具试验检测报告。
明确要求的主语或事项与履行记录
-/
def check_296239ff5565_34 : Rule :=
  ⟨"试验检测机构", .subject, "应当执行公路建设工程试验检测有关标准和规范，向委托单位出具试验检测报告"⟩
theorem rule_296239ff5565_34 (e : Evidence) :
    review check_296239ff5565_34 e = .supports ↔ e.scope check_296239ff5565_34.lead = .yes ∧
      e.subject check_296239ff5565_34.lead = .yes ∧ frameMatches check_296239ff5565_34 e = .yes ∧ e.excepted = .no ∧
      found check_296239ff5565_34 e true = true ∧ found check_296239ff5565_34 e false = false :=
  support_iff check_296239ff5565_34 e
example : tests check_296239ff5565_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第十条（节选）　去极端化应当准确把握民族习俗、正常宗教活动、非法宗教活动与极端化行为的界限，区分性质，分类施策，坚持团结教育大多数，孤立打击极少数。
明确要求的主语或事项与履行记录
-/
def check_5d58f533b518_10 : Rule :=
  ⟨"去极端化", .subject, "应当准确把握民族习俗、正常宗教活动、非法宗教活动与极端化行为的界限，区分性质，分类施策，坚持团结教育大多数，孤立打击极少数"⟩
theorem rule_5d58f533b518_10 (e : Evidence) :
    review check_5d58f533b518_10 e = .supports ↔ e.scope check_5d58f533b518_10.lead = .yes ∧
      e.subject check_5d58f533b518_10.lead = .yes ∧ frameMatches check_5d58f533b518_10 e = .yes ∧ e.excepted = .no ∧
      found check_5d58f533b518_10 e true = true ∧ found check_5d58f533b518_10 e false = false :=
  support_iff check_5d58f533b518_10 e
example : tests check_5d58f533b518_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第三十二条（节选）　乳制品的包装应当使用无毒无害包装材料。
明确要求的主语或事项与履行记录
-/
def check_501be4bbe817_32 : Rule :=
  ⟨"乳制品的包装", .subject, "应当使用无毒无害包装材料"⟩
theorem rule_501be4bbe817_32 (e : Evidence) :
    review check_501be4bbe817_32 e = .supports ↔ e.scope check_501be4bbe817_32.lead = .yes ∧
      e.subject check_501be4bbe817_32.lead = .yes ∧ frameMatches check_501be4bbe817_32 e = .yes ∧ e.excepted = .no ∧
      found check_501be4bbe817_32 e true = true ∧ found check_501be4bbe817_32 e false = false :=
  support_iff check_501be4bbe817_32 e
example : tests check_501be4bbe817_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第三十九条（节选）　县级以上人民政府应当组织有关部门制定和完善本行政区域生产安全事故应急救援预案，建立应急救援体系，配备相应的应急救援装备和器材，储备应急救援物资，组织进行应急救援预案演练。
明确要求的主语或事项与履行记录
-/
def check_f852ae56985f_39 : Rule :=
  ⟨"县级以上人民政府", .subject, "应当组织有关部门制定和完善本行政区域生产安全事故应急救援预案，建立应急救援体系，配备相应的应急救援装备和器材，储备应急救援物资，组织进行应急救援预案演练"⟩
theorem rule_f852ae56985f_39 (e : Evidence) :
    review check_f852ae56985f_39 e = .supports ↔ e.scope check_f852ae56985f_39.lead = .yes ∧
      e.subject check_f852ae56985f_39.lead = .yes ∧ frameMatches check_f852ae56985f_39 e = .yes ∧ e.excepted = .no ∧
      found check_f852ae56985f_39 e true = true ∧ found check_f852ae56985f_39 e false = false :=
  support_iff check_f852ae56985f_39 e
example : tests check_f852ae56985f_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第四十条（节选）　生产经营单位应当结合本单位生产经营特点，制定生产安全事故应急救援预案，并与所在地县级以上人民政府及其有关部门制定的生产安全事故应急救援预案相衔接，每年至少进行一次演练。
明确要求的主语或事项与履行记录
-/
def check_f852ae56985f_40 : Rule :=
  ⟨"生产经营单位", .subject, "应当结合本单位生产经营特点，制定生产安全事故应急救援预案，并与所在地县级以上人民政府及其有关部门制定的生产安全事故应急救援预案相衔接，每年至少进行一次演练"⟩
theorem rule_f852ae56985f_40 (e : Evidence) :
    review check_f852ae56985f_40 e = .supports ↔ e.scope check_f852ae56985f_40.lead = .yes ∧
      e.subject check_f852ae56985f_40.lead = .yes ∧ frameMatches check_f852ae56985f_40 e = .yes ∧ e.excepted = .no ∧
      found check_f852ae56985f_40 e true = true ∧ found check_f852ae56985f_40 e false = false :=
  support_iff check_f852ae56985f_40 e
example : tests check_f852ae56985f_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第六十五条（节选）　自治区域内区域性重大基础设施布局等，应当作为自治区城镇体系规划的强制性内容。
明确要求的主语或事项与履行记录
-/
def check_751548831eca_65 : Rule :=
  ⟨"自治区域内区域性重大基础设施布局等，", .subject, "应当作为自治区城镇体系规划的强制性内容"⟩
theorem rule_751548831eca_65 (e : Evidence) :
    review check_751548831eca_65 e = .supports ↔ e.scope check_751548831eca_65.lead = .yes ∧
      e.subject check_751548831eca_65.lead = .yes ∧ frameMatches check_751548831eca_65 e = .yes ∧ e.excepted = .no ∧
      found check_751548831eca_65 e true = true ∧ found check_751548831eca_65 e false = false :=
  support_iff check_751548831eca_65 e
example : tests check_751548831eca_65 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第十八条（节选）　新建、改建、扩建道路建设项目，其交通安全设施应当按照国家标准与建设项目同时设计、同时建设、同时验收、同时交付使用。
明确要求的主语或事项与履行记录
-/
def check_bed1f4886268_18 : Rule :=
  ⟨"新建、改建、扩建道路建设项目，其交通安全设施", .subject, "应当按照国家标准与建设项目同时设计、同时建设、同时验收、同时交付使用"⟩
theorem rule_bed1f4886268_18 (e : Evidence) :
    review check_bed1f4886268_18 e = .supports ↔ e.scope check_bed1f4886268_18.lead = .yes ∧
      e.subject check_bed1f4886268_18.lead = .yes ∧ frameMatches check_bed1f4886268_18 e = .yes ∧ e.excepted = .no ∧
      found check_bed1f4886268_18 e true = true ∧ found check_bed1f4886268_18 e false = false :=
  support_iff check_bed1f4886268_18 e
example : tests check_bed1f4886268_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第五十一条（节选）　县级以上人民政府文化和旅游主管部门应当利用现代信息技术，完善旅游基础信息数据库，建立旅游信息共享与服务机制，并会同公安、交通运输、卫生健康、气象、通信等部门和景区(点)管理机构，依托在线旅游营销服务平台，及时向社会公布主要景区（点）、线路、住宿、交通、气象、医疗、应急救援、游览舒适度指数等信息，方便旅游者查询。
明确要求的主语或事项与履行记录
-/
def check_75d03c0d81c4_51 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门", .subject, "应当利用现代信息技术，完善旅游基础信息数据库，建立旅游信息共享与服务机制，并会同公安、交通运输、卫生健康、气象、通信等部门和景区(点)管理机构，依托在线旅游营销服务平台，及时向社会公布主要景区（点）、线路、住宿、交通、气象、医疗、应急救援、游览舒适度指数等信息，方便旅游者查询"⟩
theorem rule_75d03c0d81c4_51 (e : Evidence) :
    review check_75d03c0d81c4_51 e = .supports ↔ e.scope check_75d03c0d81c4_51.lead = .yes ∧
      e.subject check_75d03c0d81c4_51.lead = .yes ∧ frameMatches check_75d03c0d81c4_51 e = .yes ∧ e.excepted = .no ∧
      found check_75d03c0d81c4_51 e true = true ∧ found check_75d03c0d81c4_51 e false = false :=
  support_iff check_75d03c0d81c4_51 e
set_option maxRecDepth 4096 in
example : tests check_75d03c0d81c4_51 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第五十八条（节选）　县级以上人民政府应当依法将旅游应急管理纳入政府应急管理体系，制定应急预案，建立旅游风险预警机制和旅游突发事件应急救援体系，配备安全及应急保障设备设施，合理确定应急避难场所，组织应急救援预案演练。
明确要求的主语或事项与履行记录
-/
def check_75d03c0d81c4_58 : Rule :=
  ⟨"县级以上人民政府", .subject, "应当依法将旅游应急管理纳入政府应急管理体系，制定应急预案，建立旅游风险预警机制和旅游突发事件应急救援体系，配备安全及应急保障设备设施，合理确定应急避难场所，组织应急救援预案演练"⟩
theorem rule_75d03c0d81c4_58 (e : Evidence) :
    review check_75d03c0d81c4_58 e = .supports ↔ e.scope check_75d03c0d81c4_58.lead = .yes ∧
      e.subject check_75d03c0d81c4_58.lead = .yes ∧ frameMatches check_75d03c0d81c4_58 e = .yes ∧ e.excepted = .no ∧
      found check_75d03c0d81c4_58 e true = true ∧ found check_75d03c0d81c4_58 e false = false :=
  support_iff check_75d03c0d81c4_58 e
example : tests check_75d03c0d81c4_58 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第三十条（节选）　无管理单位且未委托物业服务企业的，使用者应当成立消防安全组织进行统一管理。
明确要求的前件与履行记录
-/
def check_a2e0db76f97d_30 : Rule :=
  ⟨"无管理单位且未委托物业服务企业的，使用者", .condition, "应当成立消防安全组织进行统一管理"⟩
theorem rule_a2e0db76f97d_30 (e : Evidence) :
    review check_a2e0db76f97d_30 e = .supports ↔ e.scope check_a2e0db76f97d_30.lead = .yes ∧
      e.subject check_a2e0db76f97d_30.lead = .yes ∧ frameMatches check_a2e0db76f97d_30 e = .yes ∧ e.excepted = .no ∧
      found check_a2e0db76f97d_30 e true = true ∧ found check_a2e0db76f97d_30 e false = false :=
  support_iff check_a2e0db76f97d_30 e
example : tests check_a2e0db76f97d_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第三十三条（节选）　临时建筑物的耐火等级、防火间距、安全疏散设施应当符合消防安全要求，并配备必要的消防器材。
明确要求的主语或事项与履行记录
-/
def check_a2e0db76f97d_33 : Rule :=
  ⟨"临时建筑物的耐火等级、防火间距、安全疏散设施", .subject, "应当符合消防安全要求，并配备必要的消防器材"⟩
theorem rule_a2e0db76f97d_33 (e : Evidence) :
    review check_a2e0db76f97d_33 e = .supports ↔ e.scope check_a2e0db76f97d_33.lead = .yes ∧
      e.subject check_a2e0db76f97d_33.lead = .yes ∧ frameMatches check_a2e0db76f97d_33 e = .yes ∧ e.excepted = .no ∧
      found check_a2e0db76f97d_33 e true = true ∧ found check_a2e0db76f97d_33 e false = false :=
  support_iff check_a2e0db76f97d_33 e
example : tests check_a2e0db76f97d_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第三十九条（节选）　长途客运汽车、城乡公共交通车、出租车等公共交通工具应当配备消防器材和逃生救助工具。
明确要求的主语或事项与履行记录
-/
def check_a2e0db76f97d_39 : Rule :=
  ⟨"长途客运汽车、城乡公共交通车、出租车等公共交通工具", .subject, "应当配备消防器材和逃生救助工具"⟩
theorem rule_a2e0db76f97d_39 (e : Evidence) :
    review check_a2e0db76f97d_39 e = .supports ↔ e.scope check_a2e0db76f97d_39.lead = .yes ∧
      e.subject check_a2e0db76f97d_39.lead = .yes ∧ frameMatches check_a2e0db76f97d_39 e = .yes ∧ e.excepted = .no ∧
      found check_a2e0db76f97d_39 e true = true ∧ found check_a2e0db76f97d_39 e false = false :=
  support_iff check_a2e0db76f97d_39 e
example : tests check_a2e0db76f97d_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第五十八条（节选）　县级以上人民政府应当根据本地火灾及地震、洪涝、泥石流等灾害事故特点制定应急救援预案，建立应急救援体系，提高应急救援能力。
明确要求的主语或事项与履行记录
-/
def check_a2e0db76f97d_58 : Rule :=
  ⟨"县级以上人民政府", .subject, "应当根据本地火灾及地震、洪涝、泥石流等灾害事故特点制定应急救援预案，建立应急救援体系，提高应急救援能力"⟩
theorem rule_a2e0db76f97d_58 (e : Evidence) :
    review check_a2e0db76f97d_58 e = .supports ↔ e.scope check_a2e0db76f97d_58.lead = .yes ∧
      e.subject check_a2e0db76f97d_58.lead = .yes ∧ frameMatches check_a2e0db76f97d_58 e = .yes ∧ e.excepted = .no ∧
      found check_a2e0db76f97d_58 e true = true ∧ found check_a2e0db76f97d_58 e false = false :=
  support_iff check_a2e0db76f97d_58 e
example : tests check_a2e0db76f97d_58 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第六十二条（节选）　参与火灾扑救和应急救援的部门应当服从调度和指挥。
明确要求的主语或事项与履行记录
-/
def check_a2e0db76f97d_62 : Rule :=
  ⟨"参与火灾扑救和应急救援的部门", .subject, "应当服从调度和指挥"⟩
theorem rule_a2e0db76f97d_62 (e : Evidence) :
    review check_a2e0db76f97d_62 e = .supports ↔ e.scope check_a2e0db76f97d_62.lead = .yes ∧
      e.subject check_a2e0db76f97d_62.lead = .yes ∧ frameMatches check_a2e0db76f97d_62 e = .yes ∧ e.excepted = .no ∧
      found check_a2e0db76f97d_62 e true = true ∧ found check_a2e0db76f97d_62 e false = false :=
  support_iff check_a2e0db76f97d_62 e
example : tests check_a2e0db76f97d_62 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第六十三条（节选）　县级以上人民政府应当健全消防通信保障系统，完善消防通信网，建立有线与无线相结合、基础电信网络与机动通信系统相配套的消防应急通信系统，确保消防应急救援工作的通信畅通。
明确要求的主语或事项与履行记录
-/
def check_a2e0db76f97d_63 : Rule :=
  ⟨"县级以上人民政府", .subject, "应当健全消防通信保障系统，完善消防通信网，建立有线与无线相结合、基础电信网络与机动通信系统相配套的消防应急通信系统，确保消防应急救援工作的通信畅通"⟩
theorem rule_a2e0db76f97d_63 (e : Evidence) :
    review check_a2e0db76f97d_63 e = .supports ↔ e.scope check_a2e0db76f97d_63.lead = .yes ∧
      e.subject check_a2e0db76f97d_63.lead = .yes ∧ frameMatches check_a2e0db76f97d_63 e = .yes ∧ e.excepted = .no ∧
      found check_a2e0db76f97d_63 e true = true ∧ found check_a2e0db76f97d_63 e false = false :=
  support_iff check_a2e0db76f97d_63 e
example : tests check_a2e0db76f97d_63 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第十三条（节选）　各级人民政府应当加强学校、医疗卫生机构、农（集）贸市场、客运站、高速公路服务区、旅游景区、公园等重点公共场所的公共厕所建设与管理，有效改善厕所环境卫生；
明确要求的主语或事项与履行记录
-/
def check_a50b22545b23_13 : Rule :=
  ⟨"各级人民政府", .subject, "应当加强学校、医疗卫生机构、农（集）贸市场、客运站、高速公路服务区、旅游景区、公园等重点公共场所的公共厕所建设与管理，有效改善厕所环境卫生"⟩
theorem rule_a50b22545b23_13 (e : Evidence) :
    review check_a50b22545b23_13 e = .supports ↔ e.scope check_a50b22545b23_13.lead = .yes ∧
      e.subject check_a50b22545b23_13.lead = .yes ∧ frameMatches check_a50b22545b23_13 e = .yes ∧ e.excepted = .no ∧
      found check_a50b22545b23_13 e true = true ∧ found check_a50b22545b23_13 e false = false :=
  support_iff check_a50b22545b23_13 e
example : tests check_a50b22545b23_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第十一条（节选）　畜禽定点屠宰证书应当载明屠宰场所名称、生产地址和法定代表人（负责人）等事项。
明确要求的主语或事项与履行记录
-/
def check_fa1568400a61_11 : Rule :=
  ⟨"畜禽定点屠宰证书", .subject, "应当载明屠宰场所名称、生产地址和法定代表人（负责人）等事项"⟩
theorem rule_fa1568400a61_11 (e : Evidence) :
    review check_fa1568400a61_11 e = .supports ↔ e.scope check_fa1568400a61_11.lead = .yes ∧
      e.subject check_fa1568400a61_11.lead = .yes ∧ frameMatches check_fa1568400a61_11 e = .yes ∧ e.excepted = .no ∧
      found check_fa1568400a61_11 e true = true ∧ found check_fa1568400a61_11 e false = false :=
  support_iff check_fa1568400a61_11 e
example : tests check_fa1568400a61_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第二十五条（节选）　屠宰场所对未能及时出场的畜禽产品，应当采取冷冻或者冷藏等必要措施储存。
明确要求的主语或事项与履行记录
-/
def check_fa1568400a61_25 : Rule :=
  ⟨"屠宰场所对未能及时出场的畜禽产品，", .subject, "应当采取冷冻或者冷藏等必要措施储存"⟩
theorem rule_fa1568400a61_25 (e : Evidence) :
    review check_fa1568400a61_25 e = .supports ↔ e.scope check_fa1568400a61_25.lead = .yes ∧
      e.subject check_fa1568400a61_25.lead = .yes ∧ frameMatches check_fa1568400a61_25 e = .yes ∧ e.excepted = .no ∧
      found check_fa1568400a61_25 e true = true ∧ found check_fa1568400a61_25 e false = false :=
  support_iff check_fa1568400a61_25 e
example : tests check_fa1568400a61_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第三十五条（节选）　强制隔离戒毒场所接收戒毒人员时，应当对其身体进行检查，并对强制隔离戒毒决定书、诊断评估手册、体检报告等文书、资料进行核查。
明确要求的办理场合与履行记录
-/
def check_2931ddd6b3a4_35 : Rule :=
  ⟨"强制隔离戒毒场所接收戒毒人员时，", .event, "应当对其身体进行检查，并对强制隔离戒毒决定书、诊断评估手册、体检报告等文书、资料进行核查"⟩
theorem rule_2931ddd6b3a4_35 (e : Evidence) :
    review check_2931ddd6b3a4_35 e = .supports ↔ e.scope check_2931ddd6b3a4_35.lead = .yes ∧
      e.subject check_2931ddd6b3a4_35.lead = .yes ∧ frameMatches check_2931ddd6b3a4_35 e = .yes ∧ e.excepted = .no ∧
      found check_2931ddd6b3a4_35 e true = true ∧ found check_2931ddd6b3a4_35 e false = false :=
  support_iff check_2931ddd6b3a4_35 e
example : tests check_2931ddd6b3a4_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第三十九条（节选）　州、市（地）人民政府（行政公署），县（市、区）人民政府根据戒毒工作需要开办戒毒康复场所的，应当合理布局，并依法报经批准。
明确要求的前件与履行记录
-/
def check_2931ddd6b3a4_39 : Rule :=
  ⟨"州、市（地）人民政府（行政公署），县（市、区）人民政府根据戒毒工作需要开办戒毒康复场所的，", .condition, "应当合理布局，并依法报经批准"⟩
theorem rule_2931ddd6b3a4_39 (e : Evidence) :
    review check_2931ddd6b3a4_39 e = .supports ↔ e.scope check_2931ddd6b3a4_39.lead = .yes ∧
      e.subject check_2931ddd6b3a4_39.lead = .yes ∧ frameMatches check_2931ddd6b3a4_39 e = .yes ∧ e.excepted = .no ∧
      found check_2931ddd6b3a4_39 e true = true ∧ found check_2931ddd6b3a4_39 e false = false :=
  support_iff check_2931ddd6b3a4_39 e
example : tests check_2931ddd6b3a4_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《新疆维吾尔自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56dce2223d4c
原文节选
第九条（节选）　县级以上精神文明建设指导机构应当将红十字应急救护培训、志愿服务、无偿献血等工作纳入精神文明建设内容。
明确要求的主语或事项与履行记录
-/
def check_e1d3c94569c8_9 : Rule :=
  ⟨"县级以上精神文明建设指导机构", .subject, "应当将红十字应急救护培训、志愿服务、无偿献血等工作纳入精神文明建设内容"⟩
theorem rule_e1d3c94569c8_9 (e : Evidence) :
    review check_e1d3c94569c8_9 e = .supports ↔ e.scope check_e1d3c94569c8_9.lead = .yes ∧
      e.subject check_e1d3c94569c8_9.lead = .yes ∧ frameMatches check_e1d3c94569c8_9 e = .yes ∧ e.excepted = .no ∧
      found check_e1d3c94569c8_9 e true = true ∧ found check_e1d3c94569c8_9 e false = false :=
  support_iff check_e1d3c94569c8_9 e
example : tests check_e1d3c94569c8_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第十八条（节选）　托运危险货物的，应当向道路货物运输经营者说明危险货物的品名、性质、应急处置方法等情况，并严格按照国家有关规定包装，设置明显标志。
明确要求的前件与履行记录
-/
def check_cf90d061170f_18 : Rule :=
  ⟨"托运危险货物的，", .condition, "应当向道路货物运输经营者说明危险货物的品名、性质、应急处置方法等情况，并严格按照国家有关规定包装，设置明显标志"⟩
theorem rule_cf90d061170f_18 (e : Evidence) :
    review check_cf90d061170f_18 e = .supports ↔ e.scope check_cf90d061170f_18.lead = .yes ∧
      e.subject check_cf90d061170f_18.lead = .yes ∧ frameMatches check_cf90d061170f_18 e = .yes ∧ e.excepted = .no ∧
      found check_cf90d061170f_18 e true = true ∧ found check_cf90d061170f_18 e false = false :=
  support_iff check_cf90d061170f_18 e
example : tests check_cf90d061170f_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第四十七条（节选）　影响交通安全的，还应当设置警示标志。
明确要求的前件与履行记录
-/
def check_da3c012ad40b_47 : Rule :=
  ⟨"影响交通安全的，还", .condition, "应当设置警示标志"⟩
theorem rule_da3c012ad40b_47 (e : Evidence) :
    review check_da3c012ad40b_47 e = .supports ↔ e.scope check_da3c012ad40b_47.lead = .yes ∧
      e.subject check_da3c012ad40b_47.lead = .yes ∧ frameMatches check_da3c012ad40b_47 e = .yes ∧ e.excepted = .no ∧
      found check_da3c012ad40b_47 e true = true ∧ found check_da3c012ad40b_47 e false = false :=
  support_iff check_da3c012ad40b_47 e
example : tests check_da3c012ad40b_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第四十八条（节选）　交通运输、公安、气象、应急管理、数据等部门以及高速公路经营者等应当建立高速公路“一路多方”工作机制，实现资源共享共用、信息互联互通、人员联勤联动，统筹开展灾害预警、会商研判、秩序管理、隐患治理、应急处置、宣传警示等工作。
明确要求的主语或事项与履行记录
-/
def check_da3c012ad40b_48 : Rule :=
  ⟨"交通运输、公安、气象、应急管理、数据等部门以及高速公路经营者等", .subject, "应当建立高速公路“一路多方”工作机制，实现资源共享共用、信息互联互通、人员联勤联动，统筹开展灾害预警、会商研判、秩序管理、隐患治理、应急处置、宣传警示等工作"⟩
theorem rule_da3c012ad40b_48 (e : Evidence) :
    review check_da3c012ad40b_48 e = .supports ↔ e.scope check_da3c012ad40b_48.lead = .yes ∧
      e.subject check_da3c012ad40b_48.lead = .yes ∧ frameMatches check_da3c012ad40b_48 e = .yes ∧ e.excepted = .no ∧
      found check_da3c012ad40b_48 e true = true ∧ found check_da3c012ad40b_48 e false = false :=
  support_iff check_da3c012ad40b_48 e
example : tests check_da3c012ad40b_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第五十条（节选）　高速公路沿线县级以上人民政府交通运输主管部门应当依法制定多场景突发事件应急预案，并纳入本级人民政府突发事件应急救援体系。
明确要求的主语或事项与履行记录
-/
def check_da3c012ad40b_50 : Rule :=
  ⟨"高速公路沿线县级以上人民政府交通运输主管部门", .subject, "应当依法制定多场景突发事件应急预案，并纳入本级人民政府突发事件应急救援体系"⟩
theorem rule_da3c012ad40b_50 (e : Evidence) :
    review check_da3c012ad40b_50 e = .supports ↔ e.scope check_da3c012ad40b_50.lead = .yes ∧
      e.subject check_da3c012ad40b_50.lead = .yes ∧ frameMatches check_da3c012ad40b_50 e = .yes ∧ e.excepted = .no ∧
      found check_da3c012ad40b_50 e true = true ∧ found check_da3c012ad40b_50 e false = false :=
  support_iff check_da3c012ad40b_50 e
example : tests check_da3c012ad40b_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
