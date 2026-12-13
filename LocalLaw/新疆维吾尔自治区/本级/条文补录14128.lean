import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第十四条（节选）　开发区可以开展创新机制的先行先试，探索建立试错免责机制。
适用语境与选择办理
-/
def check_71aceb39468a_14 : Rule :=
  ⟨"开发区", "开发区", "", "开展创新机制的先行先试，探索建立试错免责机制", .choice⟩
theorem rule_71aceb39468a_14 (e : Evidence) :
    review check_71aceb39468a_14 e = outcome check_71aceb39468a_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_71aceb39468a_14.context = .yes ∧ e.party check_71aceb39468a_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71aceb39468a_14.action = .yes ∧ qualification check_71aceb39468a_14 e = .yes :=
  review_iff check_71aceb39468a_14 e
example : tests check_71aceb39468a_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第二十一条（节选）　开发区可以在法律法规允许的范围内，创新土地利用管理方式。
适用语境与选择办理
-/
def check_71aceb39468a_21 : Rule :=
  ⟨"开发区", "开发区", "", "在法律法规允许的范围内，创新土地利用管理方式", .choice⟩
theorem rule_71aceb39468a_21 (e : Evidence) :
    review check_71aceb39468a_21 e = outcome check_71aceb39468a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_71aceb39468a_21.context = .yes ∧ e.party check_71aceb39468a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71aceb39468a_21.action = .yes ∧ qualification check_71aceb39468a_21 e = .yes :=
  review_iff check_71aceb39468a_21 e
example : tests check_71aceb39468a_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第二十二条（节选）　开发区应当遵从循环经济减量化、再利用、再循环原则，减少废物排放，通过废物交接、循环利用、清洁生产等手段，实现污染物减排，达到生态标准。
适用语境与履行义务
-/
def check_71aceb39468a_22 : Rule :=
  ⟨"开发区", "开发区", "", "遵从循环经济减量化、再利用、再循环原则，减少废物排放，通过废物交接、循环利用、清洁生产等手段，实现污染物减排，达到生态标准", .duty⟩
theorem rule_71aceb39468a_22 (e : Evidence) :
    review check_71aceb39468a_22 e = outcome check_71aceb39468a_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_71aceb39468a_22.context = .yes ∧ e.party check_71aceb39468a_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71aceb39468a_22.action = .yes ∧ qualification check_71aceb39468a_22 e = .yes :=
  review_iff check_71aceb39468a_22 e
example : tests check_71aceb39468a_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第二十六条（节选）　开发区可以依托喀什临空经济区，发挥港区一体化作用，发展航空物流、临空高科技等临空产业，将区位优势转化为经济优势。
适用语境与选择办理
-/
def check_71aceb39468a_26 : Rule :=
  ⟨"开发区", "开发区", "", "依托喀什临空经济区，发挥港区一体化作用，发展航空物流、临空高科技等临空产业，将区位优势转化为经济优势", .choice⟩
theorem rule_71aceb39468a_26 (e : Evidence) :
    review check_71aceb39468a_26 e = outcome check_71aceb39468a_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_71aceb39468a_26.context = .yes ∧ e.party check_71aceb39468a_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71aceb39468a_26.action = .yes ∧ qualification check_71aceb39468a_26 e = .yes :=
  review_iff check_71aceb39468a_26 e
example : tests check_71aceb39468a_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第二十七条（节选）　开发区应当建立完善投资主体多元化、融资渠道多样化、资本管理市场化、国际化的投融资机制。
适用语境与履行义务
-/
def check_71aceb39468a_27 : Rule :=
  ⟨"开发区", "开发区", "", "建立完善投资主体多元化、融资渠道多样化、资本管理市场化、国际化的投融资机制", .duty⟩
theorem rule_71aceb39468a_27 (e : Evidence) :
    review check_71aceb39468a_27 e = outcome check_71aceb39468a_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_71aceb39468a_27.context = .yes ∧ e.party check_71aceb39468a_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71aceb39468a_27.action = .yes ∧ qualification check_71aceb39468a_27 e = .yes :=
  review_iff check_71aceb39468a_27 e
example : tests check_71aceb39468a_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第三十八条（节选）　开发区应当在企业的设立、经营许可、人才引进、产权登记等方面实行一站式服务。
适用语境与履行义务
-/
def check_71aceb39468a_38 : Rule :=
  ⟨"开发区", "开发区", "", "在企业的设立、经营许可、人才引进、产权登记等方面实行一站式服务", .duty⟩
theorem rule_71aceb39468a_38 (e : Evidence) :
    review check_71aceb39468a_38 e = outcome check_71aceb39468a_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_71aceb39468a_38.context = .yes ∧ e.party check_71aceb39468a_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71aceb39468a_38.action = .yes ∧ qualification check_71aceb39468a_38 e = .yes :=
  review_iff check_71aceb39468a_38 e
example : tests check_71aceb39468a_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《库车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b069cf8b83553
原文节选
第三条（节选）　经开区工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，完整准确全面贯彻新发展理念，锚定“五大战略定位”，坚持规划引领、产业集聚、资源集约、绿色低碳、改革创新、科技支撑的原则。
适用语境与履行义务
-/
def check_97bf0be8645e_3 : Rule :=
  ⟨"经开区工作", "经开区工作", "", "坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，完整准确全面贯彻新发展理念，锚定“五大战略定位”，坚持规划引领、产业集聚、资源集约、绿色低碳、改革创新、科技支撑的原则", .duty⟩
theorem rule_97bf0be8645e_3 (e : Evidence) :
    review check_97bf0be8645e_3 e = outcome check_97bf0be8645e_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_97bf0be8645e_3.context = .yes ∧ e.party check_97bf0be8645e_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97bf0be8645e_3.action = .yes ∧ qualification check_97bf0be8645e_3 e = .yes :=
  review_iff check_97bf0be8645e_3 e
example : tests check_97bf0be8645e_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《库车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b069cf8b83553
原文节选
第四条（节选）　经开区应当立足资源禀赋和区位优势，建设带动地区经济发展和实施区域发展战略的重要载体，构建开放型经济新体制和培育吸引外资新优势的排头兵，打造科技创新驱动和绿色集约发展的示范区。
适用语境与履行义务
-/
def check_97bf0be8645e_4 : Rule :=
  ⟨"经开区", "经开区", "", "立足资源禀赋和区位优势，建设带动地区经济发展和实施区域发展战略的重要载体，构建开放型经济新体制和培育吸引外资新优势的排头兵，打造科技创新驱动和绿色集约发展的示范区", .duty⟩
theorem rule_97bf0be8645e_4 (e : Evidence) :
    review check_97bf0be8645e_4 e = outcome check_97bf0be8645e_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_97bf0be8645e_4.context = .yes ∧ e.party check_97bf0be8645e_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97bf0be8645e_4.action = .yes ∧ qualification check_97bf0be8645e_4 e = .yes :=
  review_iff check_97bf0be8645e_4 e
example : tests check_97bf0be8645e_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《库车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b069cf8b83553
原文节选
第八条（节选）　经开区应当优化产业布局，重点发展能源化工主导产业，加快优势产业延链、补链、强链，改造提升传统产业，培育壮大新兴产业，布局建设未来产业，推进产业转型升级、绿色低碳发展。
适用语境与履行义务
-/
def check_97bf0be8645e_8 : Rule :=
  ⟨"经开区", "经开区", "", "优化产业布局，重点发展能源化工主导产业，加快优势产业延链、补链、强链，改造提升传统产业，培育壮大新兴产业，布局建设未来产业，推进产业转型升级、绿色低碳发展", .duty⟩
theorem rule_97bf0be8645e_8 (e : Evidence) :
    review check_97bf0be8645e_8 e = outcome check_97bf0be8645e_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_97bf0be8645e_8.context = .yes ∧ e.party check_97bf0be8645e_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97bf0be8645e_8.action = .yes ∧ qualification check_97bf0be8645e_8 e = .yes :=
  review_iff check_97bf0be8645e_8 e
example : tests check_97bf0be8645e_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《库车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b069cf8b83553
原文节选
第九条（节选）　经开区应当构建以企业为主体、市场为导向、产学研用融合的技术创新体系，加大对高新技术企业、专精特新企业等培育和支持力度，打造区域科技创新高地。
适用语境与履行义务
-/
def check_97bf0be8645e_9 : Rule :=
  ⟨"经开区", "经开区", "", "构建以企业为主体、市场为导向、产学研用融合的技术创新体系，加大对高新技术企业、专精特新企业等培育和支持力度，打造区域科技创新高地", .duty⟩
theorem rule_97bf0be8645e_9 (e : Evidence) :
    review check_97bf0be8645e_9 e = outcome check_97bf0be8645e_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_97bf0be8645e_9.context = .yes ∧ e.party check_97bf0be8645e_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97bf0be8645e_9.action = .yes ∧ qualification check_97bf0be8645e_9 e = .yes :=
  review_iff check_97bf0be8645e_9 e
example : tests check_97bf0be8645e_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《库车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b069cf8b83553
原文节选
第十条（节选）　经开区应当加快数字园区建设，推进数字基础设施改造升级，加强数字技术的融合应用，推动产业数字化转型，深化数字技术赋能实体经济，促进实体经济和数字经济深度融合。
适用语境与履行义务
-/
def check_97bf0be8645e_10 : Rule :=
  ⟨"经开区", "经开区", "", "加快数字园区建设，推进数字基础设施改造升级，加强数字技术的融合应用，推动产业数字化转型，深化数字技术赋能实体经济，促进实体经济和数字经济深度融合", .duty⟩
theorem rule_97bf0be8645e_10 (e : Evidence) :
    review check_97bf0be8645e_10 e = outcome check_97bf0be8645e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_97bf0be8645e_10.context = .yes ∧ e.party check_97bf0be8645e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97bf0be8645e_10.action = .yes ∧ qualification check_97bf0be8645e_10 e = .yes :=
  review_iff check_97bf0be8645e_10 e
example : tests check_97bf0be8645e_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《库车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b069cf8b83553
原文节选
第十一条（节选）　经开区应当实施生态环境分区管控，统筹推进降碳、减污、扩绿、增长，支持企业开展清洁生产改造和节能降碳改造，推广应用先进适用低碳技术与设备，加快碳达峰试点园区建设，打造绿色园区。
适用语境与履行义务
-/
def check_97bf0be8645e_11 : Rule :=
  ⟨"经开区", "经开区", "", "实施生态环境分区管控，统筹推进降碳、减污、扩绿、增长，支持企业开展清洁生产改造和节能降碳改造，推广应用先进适用低碳技术与设备，加快碳达峰试点园区建设，打造绿色园区", .duty⟩
theorem rule_97bf0be8645e_11 (e : Evidence) :
    review check_97bf0be8645e_11 e = outcome check_97bf0be8645e_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_97bf0be8645e_11.context = .yes ∧ e.party check_97bf0be8645e_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97bf0be8645e_11.action = .yes ∧ qualification check_97bf0be8645e_11 e = .yes :=
  review_iff check_97bf0be8645e_11 e
example : tests check_97bf0be8645e_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《库车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b069cf8b83553
原文节选
第十四条（节选）　经开区应当建立健全区域合作机制，加大与援疆省市对接力度，推动与中东部园区开展项目对接、跨区域共建，与共建“一带一路”国家开展交流合作与跨境协作，引导企业积极融入以国内大循环为主体、国内国际双循环相互促进的新发展格局。
适用语境与履行义务
-/
def check_97bf0be8645e_14 : Rule :=
  ⟨"经开区", "经开区", "", "建立健全区域合作机制，加大与援疆省市对接力度，推动与中东部园区开展项目对接、跨区域共建，与共建“一带一路”国家开展交流合作与跨境协作，引导企业积极融入以国内大循环为主体、国内国际双循环相互促进的新发展格局", .duty⟩
theorem rule_97bf0be8645e_14 (e : Evidence) :
    review check_97bf0be8645e_14 e = outcome check_97bf0be8645e_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_97bf0be8645e_14.context = .yes ∧ e.party check_97bf0be8645e_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97bf0be8645e_14.action = .yes ∧ qualification check_97bf0be8645e_14 e = .yes :=
  review_iff check_97bf0be8645e_14 e
example : tests check_97bf0be8645e_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《库车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b069cf8b83553
原文节选
第十八条（节选）　经开区应当完善要素保障机制，加大企业用电、用水、用气、物流、劳动力、资本、技术、数据等要素的保障力度。
适用语境与履行义务
-/
def check_97bf0be8645e_18 : Rule :=
  ⟨"经开区", "经开区", "", "完善要素保障机制，加大企业用电、用水、用气、物流、劳动力、资本、技术、数据等要素的保障力度", .duty⟩
theorem rule_97bf0be8645e_18 (e : Evidence) :
    review check_97bf0be8645e_18 e = outcome check_97bf0be8645e_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_97bf0be8645e_18.context = .yes ∧ e.party check_97bf0be8645e_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97bf0be8645e_18.action = .yes ∧ qualification check_97bf0be8645e_18 e = .yes :=
  review_iff check_97bf0be8645e_18 e
example : tests check_97bf0be8645e_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第十二条（节选）　有关部门在项目评审、机构评估、企业认定、人才评价、职称评定等涉及专利的工作中，应当以专利质量和转化运用效益为评价依据，建立以专利质量为导向的评价体系。
适用语境与履行义务
-/
def check_eed0a35e25bf_12 : Rule :=
  ⟨"有关部门在项目评审、机构评估、企业认定、人才评价、职称评定等涉及专利的工作中", "有关部门在项目评审、机构评估、企业认定、人才评价、职称评定等涉及专利的工作中", "", "以专利质量和转化运用效益为评价依据，建立以专利质量为导向的评价体系", .duty⟩
theorem rule_eed0a35e25bf_12 (e : Evidence) :
    review check_eed0a35e25bf_12 e = outcome check_eed0a35e25bf_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_eed0a35e25bf_12.context = .yes ∧ e.party check_eed0a35e25bf_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eed0a35e25bf_12.action = .yes ∧ qualification check_eed0a35e25bf_12 e = .yes :=
  review_iff check_eed0a35e25bf_12 e
example : tests check_eed0a35e25bf_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第十九条（节选）　在同等条件下，政府采购应当优先购买专利产品和相关服务，鼓励对专利新产品实行首购或者订购。
适用语境与履行义务
-/
def check_eed0a35e25bf_19 : Rule :=
  ⟨"在同等条件下", "政府采购", "", "优先购买专利产品和相关服务，鼓励对专利新产品实行首购或者订购", .duty⟩
theorem rule_eed0a35e25bf_19 (e : Evidence) :
    review check_eed0a35e25bf_19 e = outcome check_eed0a35e25bf_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_eed0a35e25bf_19.context = .yes ∧ e.party check_eed0a35e25bf_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eed0a35e25bf_19.action = .yes ∧ qualification check_eed0a35e25bf_19 e = .yes :=
  review_iff check_eed0a35e25bf_19 e
example : tests check_eed0a35e25bf_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第七条（节选）　主席应当提名为上一级人民代表大会代表候选人。
适用语境与履行义务
-/
def check_6407868738d0_7 : Rule :=
  ⟨"主席", "主席", "", "提名为上一级人民代表大会代表候选人", .duty⟩
theorem rule_6407868738d0_7 (e : Evidence) :
    review check_6407868738d0_7 e = outcome check_6407868738d0_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_6407868738d0_7.context = .yes ∧ e.party check_6407868738d0_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6407868738d0_7.action = .yes ∧ qualification check_6407868738d0_7 e = .yes :=
  review_iff check_6407868738d0_7 e
example : tests check_6407868738d0_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第九条（节选）　对财政确有困难的乡、民族乡、镇，上级财政应当给予必要的补助。
适用语境与履行义务
-/
def check_6407868738d0_9 : Rule :=
  ⟨"对财政确有困难的乡、民族乡、镇", "上级财政", "", "给予必要的补助", .duty⟩
theorem rule_6407868738d0_9 (e : Evidence) :
    review check_6407868738d0_9 e = outcome check_6407868738d0_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_6407868738d0_9.context = .yes ∧ e.party check_6407868738d0_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6407868738d0_9.action = .yes ∧ qualification check_6407868738d0_9 e = .yes :=
  review_iff check_6407868738d0_9 e
example : tests check_6407868738d0_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第十七条（节选）　不同选区选出的代表可以酝酿、联合提出候选人。
适用语境与选择办理
-/
def check_6407868738d0_17 : Rule :=
  ⟨"不同选区选出的代表", "不同选区选出的代表", "", "酝酿、联合提出候选人", .choice⟩
theorem rule_6407868738d0_17 (e : Evidence) :
    review check_6407868738d0_17 e = outcome check_6407868738d0_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_6407868738d0_17.context = .yes ∧ e.party check_6407868738d0_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6407868738d0_17.action = .yes ∧ qualification check_6407868738d0_17 e = .yes :=
  review_iff check_6407868738d0_17 e
example : tests check_6407868738d0_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第二十五条（节选）　乡、民族乡、镇人民代表大会代表在审议议案和报告时，可以向本级人民政府提出询问。
适用语境与选择办理
-/
def check_6407868738d0_25 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会代表在审议议案和报告时", "乡、民族乡、镇人民代表大会代表在审议议案和报告时", "", "向本级人民政府提出询问", .choice⟩
theorem rule_6407868738d0_25 (e : Evidence) :
    review check_6407868738d0_25 e = outcome check_6407868738d0_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_6407868738d0_25.context = .yes ∧ e.party check_6407868738d0_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6407868738d0_25.action = .yes ∧ qualification check_6407868738d0_25 e = .yes :=
  review_iff check_6407868738d0_25 e
example : tests check_6407868738d0_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第四十二条（节选）　乡、民族乡、镇人民代表大会代表出席本级人民代表大会会议或者参加闭会期间的代表活动，代表所在单位应当给予时间保障。
适用语境与履行义务
-/
def check_6407868738d0_42 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会代表出席本级人民代表大会会议或者参加闭会期间的代表活动", "代表所在单位", "", "给予时间保障", .duty⟩
theorem rule_6407868738d0_42 (e : Evidence) :
    review check_6407868738d0_42 e = outcome check_6407868738d0_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_6407868738d0_42.context = .yes ∧ e.party check_6407868738d0_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6407868738d0_42.action = .yes ∧ qualification check_6407868738d0_42 e = .yes :=
  review_iff check_6407868738d0_42 e
example : tests check_6407868738d0_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第十七条（节选）　产品或者其包装上的标识应当真实，并符合《中华人民共和国产品质量法》第二十七条的规定。
适用语境与履行义务
-/
def check_8cdc854803cc_17 : Rule :=
  ⟨"产品或者其包装上的标识", "产品或者其包装上的标识", "", "真实，并符合《中华人民共和国产品质量法》第二十七条的规定", .duty⟩
theorem rule_8cdc854803cc_17 (e : Evidence) :
    review check_8cdc854803cc_17 e = outcome check_8cdc854803cc_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cdc854803cc_17.context = .yes ∧ e.party check_8cdc854803cc_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cdc854803cc_17.action = .yes ∧ qualification check_8cdc854803cc_17 e = .yes :=
  review_iff check_8cdc854803cc_17 e
example : tests check_8cdc854803cc_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第十八条（节选）　在自治区境内生产并用于境内销售的产品，其名称、包装、说明书等应当符合国家、自治区语言文字工作等法律法规及有关规定。
适用语境与履行义务
-/
def check_8cdc854803cc_18 : Rule :=
  ⟨"在自治区境内生产并用于境内销售的产品", "其名称、包装、说明书等", "", "符合国家、自治区语言文字工作等法律法规及有关规定", .duty⟩
theorem rule_8cdc854803cc_18 (e : Evidence) :
    review check_8cdc854803cc_18 e = outcome check_8cdc854803cc_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cdc854803cc_18.context = .yes ∧ e.party check_8cdc854803cc_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cdc854803cc_18.action = .yes ∧ qualification check_8cdc854803cc_18 e = .yes :=
  review_iff check_8cdc854803cc_18 e
example : tests check_8cdc854803cc_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第二十三条（节选）　印制者不得将印刷、制作的标识、标志、包装物和铭牌提供给非委托人。
适用语境与禁止行为
-/
def check_8cdc854803cc_23 : Rule :=
  ⟨"印制者", "印制者", "", "将印刷、制作的标识、标志、包装物和铭牌提供给非委托人", .ban⟩
theorem rule_8cdc854803cc_23 (e : Evidence) :
    review check_8cdc854803cc_23 e = outcome check_8cdc854803cc_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cdc854803cc_23.context = .yes ∧ e.party check_8cdc854803cc_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cdc854803cc_23.action = .yes ∧ qualification check_8cdc854803cc_23 e = .yes :=
  review_iff check_8cdc854803cc_23 e
example : tests check_8cdc854803cc_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda
原文节选
第十五条（节选）　承办单位研究办理代表建议过程中，应当加强与提出建议代表的沟通、联系，通过走访、调研、座谈等方式，邀请代表参与研究，充分听取代表意见。
适用语境与履行义务
-/
def check_2f7eb99c2b52_15 : Rule :=
  ⟨"承办单位研究办理代表建议过程中", "承办单位研究办理代表建议过程中", "", "加强与提出建议代表的沟通、联系，通过走访、调研、座谈等方式，邀请代表参与研究，充分听取代表意见", .duty⟩
theorem rule_2f7eb99c2b52_15 (e : Evidence) :
    review check_2f7eb99c2b52_15 e = outcome check_2f7eb99c2b52_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f7eb99c2b52_15.context = .yes ∧ e.party check_2f7eb99c2b52_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f7eb99c2b52_15.action = .yes ∧ qualification check_2f7eb99c2b52_15 e = .yes :=
  review_iff check_2f7eb99c2b52_15 e
example : tests check_2f7eb99c2b52_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda
原文节选
第二十条（节选）　自治区人民政府所属部门和下级人民政府答复代表的文件应当同时抄报自治区人民政府办事机构。
适用语境与履行义务
-/
def check_2f7eb99c2b52_20 : Rule :=
  ⟨"自治区人民政府所属部门和下级人民政府答复代表的文件", "自治区人民政府所属部门和下级人民政府答复代表的文件", "", "同时抄报自治区人民政府办事机构", .duty⟩
theorem rule_2f7eb99c2b52_20 (e : Evidence) :
    review check_2f7eb99c2b52_20 e = outcome check_2f7eb99c2b52_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f7eb99c2b52_20.context = .yes ∧ e.party check_2f7eb99c2b52_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f7eb99c2b52_20.action = .yes ∧ qualification check_2f7eb99c2b52_20 e = .yes :=
  review_iff check_2f7eb99c2b52_20 e
example : tests check_2f7eb99c2b52_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda
原文节选
第二十六条（节选）　自治区人民代表大会常务委员会办事机构应当向自治区人民代表大会常务委员会报告代表建议办理情况，并将审议后的报告印发自治区人民代表大会下一次会议。
适用语境与履行义务
-/
def check_2f7eb99c2b52_26 : Rule :=
  ⟨"自治区人民代表大会常务委员会办事机构", "自治区人民代表大会常务委员会办事机构", "", "向自治区人民代表大会常务委员会报告代表建议办理情况，并将审议后的报告印发自治区人民代表大会下一次会议", .duty⟩
theorem rule_2f7eb99c2b52_26 (e : Evidence) :
    review check_2f7eb99c2b52_26 e = outcome check_2f7eb99c2b52_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f7eb99c2b52_26.context = .yes ∧ e.party check_2f7eb99c2b52_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f7eb99c2b52_26.action = .yes ∧ qualification check_2f7eb99c2b52_26 e = .yes :=
  review_iff check_2f7eb99c2b52_26 e
example : tests check_2f7eb99c2b52_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda
原文节选
第二十七条（节选）　自治区人民代表大会常务委员会办事机构对办理代表建议工作成绩显著的单位和个人应当予以表彰。
适用语境与履行义务
-/
def check_2f7eb99c2b52_27 : Rule :=
  ⟨"自治区人民代表大会常务委员会办事机构对办理代表建议工作成绩显著的单位和个人", "自治区人民代表大会常务委员会办事机构对办理代表建议工作成绩显著的单位和个人", "", "予以表彰", .duty⟩
theorem rule_2f7eb99c2b52_27 (e : Evidence) :
    review check_2f7eb99c2b52_27 e = outcome check_2f7eb99c2b52_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f7eb99c2b52_27.context = .yes ∧ e.party check_2f7eb99c2b52_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f7eb99c2b52_27.action = .yes ∧ qualification check_2f7eb99c2b52_27 e = .yes :=
  review_iff check_2f7eb99c2b52_27 e
example : tests check_2f7eb99c2b52_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016812bcb38201aa
原文节选
第九条（节选）　代表议案应当一事一案，使用统一印制的代表议案专用纸。
适用语境与履行义务
-/
def check_3f47d77c3759_9 : Rule :=
  ⟨"代表议案", "代表议案", "", "一事一案，使用统一印制的代表议案专用纸", .duty⟩
theorem rule_3f47d77c3759_9 (e : Evidence) :
    review check_3f47d77c3759_9 e = outcome check_3f47d77c3759_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f47d77c3759_9.context = .yes ∧ e.party check_3f47d77c3759_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f47d77c3759_9.action = .yes ∧ qualification check_3f47d77c3759_9 e = .yes :=
  review_iff check_3f47d77c3759_9 e
example : tests check_3f47d77c3759_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016812bcb38201aa
原文节选
第十二条（节选）　代表联名提出议案，领衔代表应当采取适当方式，使参加联名附议的代表了解议案内容。
适用语境与履行义务
-/
def check_3f47d77c3759_12 : Rule :=
  ⟨"代表联名提出议案", "领衔代表", "", "采取适当方式，使参加联名附议的代表了解议案内容", .duty⟩
theorem rule_3f47d77c3759_12 (e : Evidence) :
    review check_3f47d77c3759_12 e = outcome check_3f47d77c3759_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f47d77c3759_12.context = .yes ∧ e.party check_3f47d77c3759_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f47d77c3759_12.action = .yes ∧ qualification check_3f47d77c3759_12 e = .yes :=
  review_iff check_3f47d77c3759_12 e
example : tests check_3f47d77c3759_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016812bcb38201aa
原文节选
第十四条（节选）　大会秘书处应当召开有各专门委员会负责人参加的代表议案处理协调工作会议，研究议案处理的具体建议，向大会主席团提出议案处理意见的报告。
适用语境与履行义务
-/
def check_3f47d77c3759_14 : Rule :=
  ⟨"大会秘书处", "大会秘书处", "", "召开有各专门委员会负责人参加的代表议案处理协调工作会议，研究议案处理的具体建议，向大会主席团提出议案处理意见的报告", .duty⟩
theorem rule_3f47d77c3759_14 (e : Evidence) :
    review check_3f47d77c3759_14 e = outcome check_3f47d77c3759_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f47d77c3759_14.context = .yes ∧ e.party check_3f47d77c3759_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f47d77c3759_14.action = .yes ∧ qualification check_3f47d77c3759_14 e = .yes :=
  review_iff check_3f47d77c3759_14 e
example : tests check_3f47d77c3759_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016812bcb38201aa
原文节选
第十八条（节选）　相关工作委员会在研究处理代表议案时，可以采取邀请提出议案的代表参加调研、座谈等方式，加强联系和沟通，听取提议案代表对议案处理的意见。
适用语境与选择办理
-/
def check_3f47d77c3759_18 : Rule :=
  ⟨"相关工作委员会在研究处理代表议案时", "相关工作委员会在研究处理代表议案时", "", "采取邀请提出议案的代表参加调研、座谈等方式，加强联系和沟通，听取提议案代表对议案处理的意见", .choice⟩
theorem rule_3f47d77c3759_18 (e : Evidence) :
    review check_3f47d77c3759_18 e = outcome check_3f47d77c3759_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f47d77c3759_18.context = .yes ∧ e.party check_3f47d77c3759_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f47d77c3759_18.action = .yes ∧ qualification check_3f47d77c3759_18 e = .yes :=
  review_iff check_3f47d77c3759_18 e
example : tests check_3f47d77c3759_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第十六条（节选）　自治区人大常委会会议在审议人事任免案、撤销职务案时，提请机关、提请人或者其委托的有关部门负责人应当到会介绍情况，听取意见，回答询问。
适用语境与履行义务
-/
def check_0a61a79d654c_16 : Rule :=
  ⟨"自治区人大常委会会议在审议人事任免案、撤销职务案时", "提请机关、提请人或者其委托的有关部门负责人", "", "到会介绍情况，听取意见，回答询问", .duty⟩
theorem rule_0a61a79d654c_16 (e : Evidence) :
    review check_0a61a79d654c_16 e = outcome check_0a61a79d654c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a61a79d654c_16.context = .yes ∧ e.party check_0a61a79d654c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a61a79d654c_16.action = .yes ∧ qualification check_0a61a79d654c_16 e = .yes :=
  review_iff check_0a61a79d654c_16 e
example : tests check_0a61a79d654c_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第二十三条（节选）　自治区人大常委会任免和决定撤销职务的地方国家机关工作人员，在常委会会议未通过之前，不得先行到职、离职和对外公布。
适用语境与禁止行为
-/
def check_0a61a79d654c_23 : Rule :=
  ⟨"自治区人大常委会任免和决定撤销职务的地方国家机关工作人员，在常委会会议未通过之前", "自治区人大常委会任免和决定撤销职务的地方国家机关工作人员，在常委会会议未通过之前", "", "先行到职、离职和对外公布", .ban⟩
theorem rule_0a61a79d654c_23 (e : Evidence) :
    review check_0a61a79d654c_23 e = outcome check_0a61a79d654c_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a61a79d654c_23.context = .yes ∧ e.party check_0a61a79d654c_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a61a79d654c_23.action = .yes ∧ qualification check_0a61a79d654c_23 e = .yes :=
  review_iff check_0a61a79d654c_23 e
example : tests check_0a61a79d654c_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第三十条（节选）　自治区人大常委会的组成人员不得担任国家行政机关、监察机关、审判机关和检察机关的职务。
适用语境与禁止行为
-/
def check_0a61a79d654c_30 : Rule :=
  ⟨"自治区人大常委会的组成人员", "自治区人大常委会的组成人员", "", "担任国家行政机关、监察机关、审判机关和检察机关的职务", .ban⟩
theorem rule_0a61a79d654c_30 (e : Evidence) :
    review check_0a61a79d654c_30 e = outcome check_0a61a79d654c_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a61a79d654c_30.context = .yes ∧ e.party check_0a61a79d654c_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a61a79d654c_30.action = .yes ∧ qualification check_0a61a79d654c_30 e = .yes :=
  review_iff check_0a61a79d654c_30 e
example : tests check_0a61a79d654c_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ce25b10b74a8
原文节选
第二条（节选）　常委会组成人员应当高举中国特色社会主义伟大旗帜，以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一的根本政治制度，坚定不移地走中国特色社会主义政治发展道路。
适用语境与履行义务
-/
def check_d9ce1acfd9b9_2 : Rule :=
  ⟨"常委会组成人员", "常委会组成人员", "", "高举中国特色社会主义伟大旗帜，以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一的根本政治制度，坚定不移地走中国特色社会主义政治发展道路", .duty⟩
theorem rule_d9ce1acfd9b9_2 (e : Evidence) :
    review check_d9ce1acfd9b9_2 e = outcome check_d9ce1acfd9b9_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9ce1acfd9b9_2.context = .yes ∧ e.party check_d9ce1acfd9b9_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9ce1acfd9b9_2.action = .yes ∧ qualification check_d9ce1acfd9b9_2 e = .yes :=
  review_iff check_d9ce1acfd9b9_2 e
example : tests check_d9ce1acfd9b9_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ce25b10b74a8
原文节选
第三条（节选）　常委会组成人员应当增强政治意识、大局意识、核心意识、看齐意识，坚定坚决维护以习近平同志为核心的党中央权威和集中统一领导。
适用语境与履行义务
-/
def check_d9ce1acfd9b9_3 : Rule :=
  ⟨"常委会组成人员", "常委会组成人员", "", "增强政治意识、大局意识、核心意识、看齐意识，坚定坚决维护以习近平同志为核心的党中央权威和集中统一领导", .duty⟩
theorem rule_d9ce1acfd9b9_3 (e : Evidence) :
    review check_d9ce1acfd9b9_3 e = outcome check_d9ce1acfd9b9_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9ce1acfd9b9_3.context = .yes ∧ e.party check_d9ce1acfd9b9_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9ce1acfd9b9_3.action = .yes ∧ qualification check_d9ce1acfd9b9_3 e = .yes :=
  review_iff check_d9ce1acfd9b9_3 e
example : tests check_d9ce1acfd9b9_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ce25b10b74a8
原文节选
第五条（节选）　常委会组成人员应当认真学习习近平新时代中国特设社会主义思想和党中央治疆方略，学习党的路线方针政策，学习宪法法律和人大业务知识，学习现代经济、管理、科技等行使职权所必备的知识，提高依法履职能力，适应新时代人大工作的需要。
适用语境与履行义务
-/
def check_d9ce1acfd9b9_5 : Rule :=
  ⟨"常委会组成人员", "常委会组成人员", "", "认真学习习近平新时代中国特设社会主义思想和党中央治疆方略，学习党的路线方针政策，学习宪法法律和人大业务知识，学习现代经济、管理、科技等行使职权所必备的知识，提高依法履职能力，适应新时代人大工作的需要", .duty⟩
theorem rule_d9ce1acfd9b9_5 (e : Evidence) :
    review check_d9ce1acfd9b9_5 e = outcome check_d9ce1acfd9b9_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9ce1acfd9b9_5.context = .yes ∧ e.party check_d9ce1acfd9b9_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9ce1acfd9b9_5.action = .yes ∧ qualification check_d9ce1acfd9b9_5 e = .yes :=
  review_iff check_d9ce1acfd9b9_5 e
example : tests check_d9ce1acfd9b9_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ce25b10b74a8
原文节选
第六条（节选）　常委会组成人员应当模范遵守宪法和法律法规，热爱并致力于人大工作，带头践行社会主义核心价值观，自觉运用法治思维和法治方式开展工作，恪尽职守，勤勉工作，忠实履行宪法和法律赋予的职责。
适用语境与履行义务
-/
def check_d9ce1acfd9b9_6 : Rule :=
  ⟨"常委会组成人员", "常委会组成人员", "", "模范遵守宪法和法律法规，热爱并致力于人大工作，带头践行社会主义核心价值观，自觉运用法治思维和法治方式开展工作，恪尽职守，勤勉工作，忠实履行宪法和法律赋予的职责", .duty⟩
theorem rule_d9ce1acfd9b9_6 (e : Evidence) :
    review check_d9ce1acfd9b9_6 e = outcome check_d9ce1acfd9b9_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9ce1acfd9b9_6.context = .yes ∧ e.party check_d9ce1acfd9b9_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9ce1acfd9b9_6.action = .yes ∧ qualification check_d9ce1acfd9b9_6 e = .yes :=
  review_iff check_d9ce1acfd9b9_6 e
example : tests check_d9ce1acfd9b9_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ce25b10b74a8
原文节选
第七条（节选）　常委会组成人员应当坚持以人民为中心，全心全意为人民服务，增强代表人民行使国家权力的政治责任感，密切与人大代表和人民群众的联系，把维护和实现最广大人民的根本利益作为工作的出发点和归宿，自觉接受人大代表和人民群众的监督。
适用语境与履行义务
-/
def check_d9ce1acfd9b9_7 : Rule :=
  ⟨"常委会组成人员", "常委会组成人员", "", "坚持以人民为中心，全心全意为人民服务，增强代表人民行使国家权力的政治责任感，密切与人大代表和人民群众的联系，把维护和实现最广大人民的根本利益作为工作的出发点和归宿，自觉接受人大代表和人民群众的监督", .duty⟩
theorem rule_d9ce1acfd9b9_7 (e : Evidence) :
    review check_d9ce1acfd9b9_7 e = outcome check_d9ce1acfd9b9_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9ce1acfd9b9_7.context = .yes ∧ e.party check_d9ce1acfd9b9_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9ce1acfd9b9_7.action = .yes ∧ qualification check_d9ce1acfd9b9_7 e = .yes :=
  review_iff check_d9ce1acfd9b9_7 e
example : tests check_d9ce1acfd9b9_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ce25b10b74a8
原文节选
第十三条（节选）　在涉外活动中，应当遵守外事纪律，维护国家的尊严和利益。
适用语境与履行义务
-/
def check_d9ce1acfd9b9_13 : Rule :=
  ⟨"在涉外活动中", "在涉外活动中", "", "遵守外事纪律，维护国家的尊严和利益", .duty⟩
theorem rule_d9ce1acfd9b9_13 (e : Evidence) :
    review check_d9ce1acfd9b9_13 e = outcome check_d9ce1acfd9b9_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9ce1acfd9b9_13.context = .yes ∧ e.party check_d9ce1acfd9b9_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9ce1acfd9b9_13.action = .yes ∧ qualification check_d9ce1acfd9b9_13 e = .yes :=
  review_iff check_d9ce1acfd9b9_13 e
example : tests check_d9ce1acfd9b9_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861136b9ee6913
原文节选
第六条（节选）　法律法规规定须先经常务委员会审议的事项，自治区人民政府在报国务院审批前，应当依法先提请常务委员会审议。
限定方式与履行义务
-/
def check_0985764f5aa9_6 : Rule :=
  ⟨"法律法规规定须先经常务委员会审议的事项，自治区人民政府在报国务院审批前", "法律法规规定须先经常务委员会审议的事项，自治区人民政府在报国务院审批前", "依法", "先提请常务委员会审议", .duty⟩
theorem rule_0985764f5aa9_6 (e : Evidence) :
    review check_0985764f5aa9_6 e = outcome check_0985764f5aa9_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_0985764f5aa9_6.context = .yes ∧ e.party check_0985764f5aa9_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0985764f5aa9_6.action = .yes ∧ qualification check_0985764f5aa9_6 e = .yes :=
  review_iff check_0985764f5aa9_6 e
example : tests check_0985764f5aa9_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861136b9ee6913
原文节选
第十七条（节选）　常务委员会审议重大事项的议案或者报告时，提案机关负责人或者提案人应当向常务委员会全体会议作说明，听取意见，回答询问。
适用语境与履行义务
-/
def check_0985764f5aa9_17 : Rule :=
  ⟨"常务委员会审议重大事项的议案或者报告时", "提案机关负责人或者提案人", "", "向常务委员会全体会议作说明，听取意见，回答询问", .duty⟩
theorem rule_0985764f5aa9_17 (e : Evidence) :
    review check_0985764f5aa9_17 e = outcome check_0985764f5aa9_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_0985764f5aa9_17.context = .yes ∧ e.party check_0985764f5aa9_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0985764f5aa9_17.action = .yes ∧ qualification check_0985764f5aa9_17 e = .yes :=
  review_iff check_0985764f5aa9_17 e
example : tests check_0985764f5aa9_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861136b9ee6913
原文节选
第十九条（节选）　常务委员会作出的重大事项决议、决定，有关机关、组织和个人应当贯彻执行，并及时在年度工作报告或者有关专项工作报告中向常务委员会报告贯彻实施情况。
适用语境与履行义务
-/
def check_0985764f5aa9_19 : Rule :=
  ⟨"常务委员会作出的重大事项决议、决定", "有关机关、组织和个人", "", "贯彻执行，并及时在年度工作报告或者有关专项工作报告中向常务委员会报告贯彻实施情况", .duty⟩
theorem rule_0985764f5aa9_19 (e : Evidence) :
    review check_0985764f5aa9_19 e = outcome check_0985764f5aa9_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0985764f5aa9_19.context = .yes ∧ e.party check_0985764f5aa9_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0985764f5aa9_19.action = .yes ∧ qualification check_0985764f5aa9_19 e = .yes :=
  review_iff check_0985764f5aa9_19 e
example : tests check_0985764f5aa9_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第十五条（节选）　根据常务委员会会议的议题及有关单位和人员提出的申请，常务委员会会议可以设立旁听席。
适用语境与选择办理
-/
def check_f9fdba8a2601_15 : Rule :=
  ⟨"根据常务委员会会议的议题及有关单位和人员提出的申请", "常务委员会会议", "", "设立旁听席", .choice⟩
theorem rule_f9fdba8a2601_15 (e : Evidence) :
    review check_f9fdba8a2601_15 e = outcome check_f9fdba8a2601_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9fdba8a2601_15.context = .yes ∧ e.party check_f9fdba8a2601_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9fdba8a2601_15.action = .yes ∧ qualification check_f9fdba8a2601_15 e = .yes :=
  review_iff check_f9fdba8a2601_15 e
example : tests check_f9fdba8a2601_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第二十条（节选）　对列入常务委员会会议议程的议案，提案机关和有关专门委员会、常务委员会有关工作机构应当提供相关资料。
适用语境与履行义务
-/
def check_f9fdba8a2601_20 : Rule :=
  ⟨"对列入常务委员会会议议程的议案", "提案机关和有关专门委员会、常务委员会有关工作机构", "", "提供相关资料", .duty⟩
theorem rule_f9fdba8a2601_20 (e : Evidence) :
    review check_f9fdba8a2601_20 e = outcome check_f9fdba8a2601_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9fdba8a2601_20.context = .yes ∧ e.party check_f9fdba8a2601_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9fdba8a2601_20.action = .yes ∧ qualification check_f9fdba8a2601_20 e = .yes :=
  review_iff check_f9fdba8a2601_20 e
example : tests check_f9fdba8a2601_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第二十三条（节选）　内容相关联的议案可以合并说明。
适用语境与选择办理
-/
def check_f9fdba8a2601_23 : Rule :=
  ⟨"内容相关联的议案", "内容相关联的议案", "", "合并说明", .choice⟩
theorem rule_f9fdba8a2601_23 (e : Evidence) :
    review check_f9fdba8a2601_23 e = outcome check_f9fdba8a2601_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9fdba8a2601_23.context = .yes ∧ e.party check_f9fdba8a2601_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9fdba8a2601_23.action = .yes ∧ qualification check_f9fdba8a2601_23 e = .yes :=
  review_iff check_f9fdba8a2601_23 e
example : tests check_f9fdba8a2601_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第三十六条（节选）　根据专题询问的议题，自治区人民政府及其有关部门和自治区监察委员会、自治区高级人民法院、自治区人民检察院的负责人应当到会，听取意见，回答询问。
适用语境与履行义务
-/
def check_f9fdba8a2601_36 : Rule :=
  ⟨"根据专题询问的议题", "自治区人民政府及其有关部门和自治区监察委员会、自治区高级人民法院、自治区人民检察院的负责人", "", "到会，听取意见，回答询问", .duty⟩
theorem rule_f9fdba8a2601_36 (e : Evidence) :
    review check_f9fdba8a2601_36 e = outcome check_f9fdba8a2601_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9fdba8a2601_36.context = .yes ∧ e.party check_f9fdba8a2601_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9fdba8a2601_36.action = .yes ∧ qualification check_f9fdba8a2601_36 e = .yes :=
  review_iff check_f9fdba8a2601_36 e
example : tests check_f9fdba8a2601_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第三十七条（节选）　根据常务委员会工作安排或者受主任会议委托，专门委员会可以就有关问题开展调研询问，并提交开展调研询问情况的报告。
适用语境与选择办理
-/
def check_f9fdba8a2601_37 : Rule :=
  ⟨"根据常务委员会工作安排或者受主任会议委托", "专门委员会", "", "就有关问题开展调研询问，并提交开展调研询问情况的报告", .choice⟩
theorem rule_f9fdba8a2601_37 (e : Evidence) :
    review check_f9fdba8a2601_37 e = outcome check_f9fdba8a2601_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9fdba8a2601_37.context = .yes ∧ e.party check_f9fdba8a2601_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9fdba8a2601_37.action = .yes ∧ qualification check_f9fdba8a2601_37 e = .yes :=
  review_iff check_f9fdba8a2601_37 e
example : tests check_f9fdba8a2601_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第三十八条（节选）　在常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会书面提出对自治区人民政府及其部门、自治区监察委员会、自治区高级人民法院、自治区人民检察院的质询案。
适用语境与选择办理
-/
def check_f9fdba8a2601_38 : Rule :=
  ⟨"在常务委员会会议期间，常务委员会组成人员五人以上联名", "在常务委员会会议期间，常务委员会组成人员五人以上联名", "", "向常务委员会书面提出对自治区人民政府及其部门、自治区监察委员会、自治区高级人民法院、自治区人民检察院的质询案", .choice⟩
theorem rule_f9fdba8a2601_38 (e : Evidence) :
    review check_f9fdba8a2601_38 e = outcome check_f9fdba8a2601_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9fdba8a2601_38.context = .yes ∧ e.party check_f9fdba8a2601_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9fdba8a2601_38.action = .yes ∧ qualification check_f9fdba8a2601_38 e = .yes :=
  review_iff check_f9fdba8a2601_38 e
example : tests check_f9fdba8a2601_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第四十七条（节选）　出席会议的常务委员会组成人员应当参加表决。
适用语境与履行义务
-/
def check_f9fdba8a2601_47 : Rule :=
  ⟨"出席会议的常务委员会组成人员", "出席会议的常务委员会组成人员", "", "参加表决", .duty⟩
theorem rule_f9fdba8a2601_47 (e : Evidence) :
    review check_f9fdba8a2601_47 e = outcome check_f9fdba8a2601_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9fdba8a2601_47.context = .yes ∧ e.party check_f9fdba8a2601_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9fdba8a2601_47.action = .yes ∧ qualification check_f9fdba8a2601_47 e = .yes :=
  review_iff check_f9fdba8a2601_47 e
example : tests check_f9fdba8a2601_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第五条（节选）　工会、妇女联合会、残疾人联合会和企（事）业单位应当配合人民调解工作。
适用语境与履行义务
-/
def check_9d83558788e6_5 : Rule :=
  ⟨"工会、妇女联合会、残疾人联合会和企（事）业单位", "工会、妇女联合会、残疾人联合会和企（事）业单位", "", "配合人民调解工作", .duty⟩
theorem rule_9d83558788e6_5 (e : Evidence) :
    review check_9d83558788e6_5 e = outcome check_9d83558788e6_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d83558788e6_5.context = .yes ∧ e.party check_9d83558788e6_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d83558788e6_5.action = .yes ∧ qualification check_9d83558788e6_5 e = .yes :=
  review_iff check_9d83558788e6_5 e
example : tests check_9d83558788e6_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第十七条（节选）　制作人民调解协议应当加盖人民调解委员会印章。
适用语境与履行义务
-/
def check_9d83558788e6_17 : Rule :=
  ⟨"制作人民调解协议", "制作人民调解协议", "", "加盖人民调解委员会印章", .duty⟩
theorem rule_9d83558788e6_17 (e : Evidence) :
    review check_9d83558788e6_17 e = outcome check_9d83558788e6_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d83558788e6_17.context = .yes ∧ e.party check_9d83558788e6_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d83558788e6_17.action = .yes ∧ qualification check_9d83558788e6_17 e = .yes :=
  review_iff check_9d83558788e6_17 e
example : tests check_9d83558788e6_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第二十条（节选）　人民调解员应当由遵守法律法规、公道正派、热心人民调解工作，熟悉当地社情民意、群众认可，并具有一定文化水平、政策水平和法律知识的成年公民担任。
适用语境与履行义务
-/
def check_9d83558788e6_20 : Rule :=
  ⟨"人民调解员", "人民调解员", "", "由遵守法律法规、公道正派、热心人民调解工作，熟悉当地社情民意、群众认可，并具有一定文化水平、政策水平和法律知识的成年公民担任", .duty⟩
theorem rule_9d83558788e6_20 (e : Evidence) :
    review check_9d83558788e6_20 e = outcome check_9d83558788e6_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d83558788e6_20.context = .yes ∧ e.party check_9d83558788e6_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d83558788e6_20.action = .yes ∧ qualification check_9d83558788e6_20 e = .yes :=
  review_iff check_9d83558788e6_20 e
example : tests check_9d83558788e6_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第四十七条（节选）　自治区人民政府商务等部门应当推动跨境电子商务、海外仓等对外贸易新业态新模式，鼓励发展数字贸易、服务贸易、绿色贸易和高附加值产品加工贸易，拓展销售渠道、培育自主品牌。
适用语境与履行义务
-/
def check_a23cba3fdac8_47 : Rule :=
  ⟨"自治区人民政府商务等部门", "自治区人民政府商务等部门", "", "推动跨境电子商务、海外仓等对外贸易新业态新模式，鼓励发展数字贸易、服务贸易、绿色贸易和高附加值产品加工贸易，拓展销售渠道、培育自主品牌", .duty⟩
theorem rule_a23cba3fdac8_47 (e : Evidence) :
    review check_a23cba3fdac8_47 e = outcome check_a23cba3fdac8_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_a23cba3fdac8_47.context = .yes ∧ e.party check_a23cba3fdac8_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a23cba3fdac8_47.action = .yes ∧ qualification check_a23cba3fdac8_47 e = .yes :=
  review_iff check_a23cba3fdac8_47 e
example : tests check_a23cba3fdac8_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第五十八条（节选）　人民法院应当畅通涉及经营主体的立案通道，依法公正、高效审理涉及经营主体的各类案件，依法保障胜诉经营主体及时实现胜诉权益。
适用语境与履行义务
-/
def check_a23cba3fdac8_58 : Rule :=
  ⟨"人民法院", "人民法院", "", "畅通涉及经营主体的立案通道，依法公正、高效审理涉及经营主体的各类案件，依法保障胜诉经营主体及时实现胜诉权益", .duty⟩
theorem rule_a23cba3fdac8_58 (e : Evidence) :
    review check_a23cba3fdac8_58 e = outcome check_a23cba3fdac8_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_a23cba3fdac8_58.context = .yes ∧ e.party check_a23cba3fdac8_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a23cba3fdac8_58.action = .yes ∧ qualification check_a23cba3fdac8_58 e = .yes :=
  review_iff check_a23cba3fdac8_58 e
example : tests check_a23cba3fdac8_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第九条（节选）　州、市（地）、县（市、区）可以根据本地实际，举办相应的运动会。
适用语境与选择办理
-/
def check_bd907d978046_9 : Rule :=
  ⟨"州、市（地）、县（市、区）", "州、市（地）、县（市、区）", "", "根据本地实际，举办相应的运动会", .choice⟩
theorem rule_bd907d978046_9 (e : Evidence) :
    review check_bd907d978046_9 e = outcome check_bd907d978046_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd907d978046_9.context = .yes ∧ e.party check_bd907d978046_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd907d978046_9.action = .yes ∧ qualification check_bd907d978046_9 e = .yes :=
  review_iff check_bd907d978046_9 e
example : tests check_bd907d978046_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第二十条（节选）　经注册登记的体育后备人才，其训练单位应当给予训练补贴。
适用语境与履行义务
-/
def check_bd907d978046_20 : Rule :=
  ⟨"经注册登记的体育后备人才", "其训练单位", "", "给予训练补贴", .duty⟩
theorem rule_bd907d978046_20 (e : Evidence) :
    review check_bd907d978046_20 e = outcome check_bd907d978046_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd907d978046_20.context = .yes ∧ e.party check_bd907d978046_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd907d978046_20.action = .yes ∧ qualification check_bd907d978046_20 e = .yes :=
  review_iff check_bd907d978046_20 e
example : tests check_bd907d978046_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第二十七条（节选）　从事体育经营活动，应当配备符合技术和质量标准的体育设施、器材、用品，以及与其经营项目相适应的专业技术人员，保证消费者的人身安全。
适用语境与履行义务
-/
def check_bd907d978046_27 : Rule :=
  ⟨"从事体育经营活动", "从事体育经营活动", "", "配备符合技术和质量标准的体育设施、器材、用品，以及与其经营项目相适应的专业技术人员，保证消费者的人身安全", .duty⟩
theorem rule_bd907d978046_27 (e : Evidence) :
    review check_bd907d978046_27 e = outcome check_bd907d978046_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd907d978046_27.context = .yes ∧ e.party check_bd907d978046_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd907d978046_27.action = .yes ∧ qualification check_bd907d978046_27 e = .yes :=
  review_iff check_bd907d978046_27 e
example : tests check_bd907d978046_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第三十四条（节选）　新建居民区，建设单位应当按照国家和自治区规定的标准同时规划建设公共体育场地，并同时交付使用。
适用语境与履行义务
-/
def check_bd907d978046_34 : Rule :=
  ⟨"新建居民区", "建设单位", "", "按照国家和自治区规定的标准同时规划建设公共体育场地，并同时交付使用", .duty⟩
theorem rule_bd907d978046_34 (e : Evidence) :
    review check_bd907d978046_34 e = outcome check_bd907d978046_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd907d978046_34.context = .yes ∧ e.party check_bd907d978046_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd907d978046_34.action = .yes ∧ qualification check_bd907d978046_34 e = .yes :=
  review_iff check_bd907d978046_34 e
example : tests check_bd907d978046_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第八条（节选）　行政权力事项清单和公共服务事项清单应当明确事项名称、编码、类型、依据和责任主体等基本内容。
适用语境与履行义务
-/
def check_cd4ddf46377b_8 : Rule :=
  ⟨"行政权力事项清单和公共服务事项清单", "行政权力事项清单和公共服务事项清单", "", "明确事项名称、编码、类型、依据和责任主体等基本内容", .duty⟩
theorem rule_cd4ddf46377b_8 (e : Evidence) :
    review check_cd4ddf46377b_8 e = outcome check_cd4ddf46377b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd4ddf46377b_8.context = .yes ∧ e.party check_cd4ddf46377b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd4ddf46377b_8.action = .yes ∧ qualification check_cd4ddf46377b_8 e = .yes :=
  review_iff check_cd4ddf46377b_8 e
example : tests check_cd4ddf46377b_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第十六条（节选）　一体化平台应当提供统一身份认证服务，方便申请人身份认证。
适用语境与履行义务
-/
def check_cd4ddf46377b_16 : Rule :=
  ⟨"一体化平台", "一体化平台", "", "提供统一身份认证服务，方便申请人身份认证", .duty⟩
theorem rule_cd4ddf46377b_16 (e : Evidence) :
    review check_cd4ddf46377b_16 e = outcome check_cd4ddf46377b_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd4ddf46377b_16.context = .yes ∧ e.party check_cd4ddf46377b_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd4ddf46377b_16.action = .yes ∧ qualification check_cd4ddf46377b_16 e = .yes :=
  review_iff check_cd4ddf46377b_16 e
example : tests check_cd4ddf46377b_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第二十一条（节选）　行政机关办理政务服务事项应当按照办事指南载明的收费项目、收费依据和收费标准执行,并出具收费凭证。
适用语境与履行义务
-/
def check_cd4ddf46377b_21 : Rule :=
  ⟨"行政机关办理政务服务事项", "行政机关办理政务服务事项", "", "按照办事指南载明的收费项目、收费依据和收费标准执行,并出具收费凭证", .duty⟩
theorem rule_cd4ddf46377b_21 (e : Evidence) :
    review check_cd4ddf46377b_21 e = outcome check_cd4ddf46377b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd4ddf46377b_21.context = .yes ∧ e.party check_cd4ddf46377b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd4ddf46377b_21.action = .yes ∧ qualification check_cd4ddf46377b_21 e = .yes :=
  review_iff check_cd4ddf46377b_21 e
example : tests check_cd4ddf46377b_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第二十二条（节选）　行政机关办结政务服务事项后,应当将有关文件资料进行归档管理。
适用语境与履行义务
-/
def check_cd4ddf46377b_22 : Rule :=
  ⟨"行政机关办结政务服务事项后,", "行政机关办结政务服务事项后,", "", "将有关文件资料进行归档管理", .duty⟩
theorem rule_cd4ddf46377b_22 (e : Evidence) :
    review check_cd4ddf46377b_22 e = outcome check_cd4ddf46377b_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd4ddf46377b_22.context = .yes ∧ e.party check_cd4ddf46377b_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd4ddf46377b_22.action = .yes ∧ qualification check_cd4ddf46377b_22 e = .yes :=
  review_iff check_cd4ddf46377b_22 e
example : tests check_cd4ddf46377b_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第三十六条（节选）　有条件的乡镇（街道）便民服务中心、村（社区）服务站可以配备服务终端机等自助设备。
适用语境与选择办理
-/
def check_cd4ddf46377b_36 : Rule :=
  ⟨"有条件的乡镇（街道）便民服务中心、村（社区）服务站", "有条件的乡镇（街道）便民服务中心、村（社区）服务站", "", "配备服务终端机等自助设备", .choice⟩
theorem rule_cd4ddf46377b_36 (e : Evidence) :
    review check_cd4ddf46377b_36 e = outcome check_cd4ddf46377b_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd4ddf46377b_36.context = .yes ∧ e.party check_cd4ddf46377b_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd4ddf46377b_36.action = .yes ∧ qualification check_cd4ddf46377b_36 e = .yes :=
  review_iff check_cd4ddf46377b_36 e
example : tests check_cd4ddf46377b_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第四十五条（节选）　新闻媒体应当依法开展政务服务舆论监督。
限定方式与履行义务
-/
def check_cd4ddf46377b_45 : Rule :=
  ⟨"新闻媒体", "新闻媒体", "依法", "开展政务服务舆论监督", .duty⟩
theorem rule_cd4ddf46377b_45 (e : Evidence) :
    review check_cd4ddf46377b_45 e = outcome check_cd4ddf46377b_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd4ddf46377b_45.context = .yes ∧ e.party check_cd4ddf46377b_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd4ddf46377b_45.action = .yes ∧ qualification check_cd4ddf46377b_45 e = .yes :=
  review_iff check_cd4ddf46377b_45 e
example : tests check_cd4ddf46377b_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区促进新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39ef2f2ba2
原文节选
第二条（节选）　在自治区行政区域内，从事新型墙体材料的研究开发、生产、使用和监督管理活动，应当遵守本条例。
适用语境与履行义务
-/
def check_81bfcdd69b4b_2 : Rule :=
  ⟨"在自治区行政区域内，从事新型墙体材料的研究开发、生产、使用和监督管理活动", "在自治区行政区域内，从事新型墙体材料的研究开发、生产、使用和监督管理活动", "", "遵守本条例", .duty⟩
theorem rule_81bfcdd69b4b_2 (e : Evidence) :
    review check_81bfcdd69b4b_2 e = outcome check_81bfcdd69b4b_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_81bfcdd69b4b_2.context = .yes ∧ e.party check_81bfcdd69b4b_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81bfcdd69b4b_2.action = .yes ∧ qualification check_81bfcdd69b4b_2 e = .yes :=
  review_iff check_81bfcdd69b4b_2 e
example : tests check_81bfcdd69b4b_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区促进新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39ef2f2ba2
原文节选
第十五条（节选）　在城市规划区内，已经建立的实心粘土砖生产企业，自然资源主管部门不得批准其新增用地和扩大取土范围。
适用语境与禁止行为
-/
def check_81bfcdd69b4b_15 : Rule :=
  ⟨"在城市规划区内，已经建立的实心粘土砖生产企业", "自然资源主管部门", "", "批准其新增用地和扩大取土范围", .ban⟩
theorem rule_81bfcdd69b4b_15 (e : Evidence) :
    review check_81bfcdd69b4b_15 e = outcome check_81bfcdd69b4b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_81bfcdd69b4b_15.context = .yes ∧ e.party check_81bfcdd69b4b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81bfcdd69b4b_15.action = .yes ∧ qualification check_81bfcdd69b4b_15 e = .yes :=
  review_iff check_81bfcdd69b4b_15 e
example : tests check_81bfcdd69b4b_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第三条（节选）　信息化发展应当遵循统筹规划、资源共享、应用主导、面向市场、有序开发、积极引导、注重效益、保障安全的原则。
适用语境与履行义务
-/
def check_1ac8ba9c4060_3 : Rule :=
  ⟨"信息化发展", "信息化发展", "", "遵循统筹规划、资源共享、应用主导、面向市场、有序开发、积极引导、注重效益、保障安全的原则", .duty⟩
theorem rule_1ac8ba9c4060_3 (e : Evidence) :
    review check_1ac8ba9c4060_3 e = outcome check_1ac8ba9c4060_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac8ba9c4060_3.context = .yes ∧ e.party check_1ac8ba9c4060_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac8ba9c4060_3.action = .yes ∧ qualification check_1ac8ba9c4060_3 e = .yes :=
  review_iff check_1ac8ba9c4060_3 e
example : tests check_1ac8ba9c4060_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第十七条（节选）　政府投资的信息工程建设项目投入使用后，县级以上人民政府信息化主管部门应当会同有关部门定期进行绩效评估。
适用语境与履行义务
-/
def check_1ac8ba9c4060_17 : Rule :=
  ⟨"政府投资的信息工程建设项目投入使用后", "县级以上人民政府信息化主管部门", "", "会同有关部门定期进行绩效评估", .duty⟩
theorem rule_1ac8ba9c4060_17 (e : Evidence) :
    review check_1ac8ba9c4060_17 e = outcome check_1ac8ba9c4060_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac8ba9c4060_17.context = .yes ∧ e.party check_1ac8ba9c4060_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac8ba9c4060_17.action = .yes ∧ qualification check_1ac8ba9c4060_17 e = .yes :=
  review_iff check_1ac8ba9c4060_17 e
example : tests check_1ac8ba9c4060_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第三十四条（节选）　县级以上人民政府及其有关部门应当督促网络与信息系统的运营和使用单位，落实信息安全责任。
适用语境与履行义务
-/
def check_1ac8ba9c4060_34 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "督促网络与信息系统的运营和使用单位，落实信息安全责任", .duty⟩
theorem rule_1ac8ba9c4060_34 (e : Evidence) :
    review check_1ac8ba9c4060_34 e = outcome check_1ac8ba9c4060_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac8ba9c4060_34.context = .yes ∧ e.party check_1ac8ba9c4060_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac8ba9c4060_34.action = .yes ∧ qualification check_1ac8ba9c4060_34 e = .yes :=
  review_iff check_1ac8ba9c4060_34 e
example : tests check_1ac8ba9c4060_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第三十七条（节选）　信息网络和信息系统的建设、使用单位，应当采取措施保障信息系统的安全。
适用语境与履行义务
-/
def check_1ac8ba9c4060_37 : Rule :=
  ⟨"信息网络和信息系统的建设、使用单位", "信息网络和信息系统的建设、使用单位", "", "采取措施保障信息系统的安全", .duty⟩
theorem rule_1ac8ba9c4060_37 (e : Evidence) :
    review check_1ac8ba9c4060_37 e = outcome check_1ac8ba9c4060_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac8ba9c4060_37.context = .yes ∧ e.party check_1ac8ba9c4060_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac8ba9c4060_37.action = .yes ∧ qualification check_1ac8ba9c4060_37 e = .yes :=
  review_iff check_1ac8ba9c4060_37 e
example : tests check_1ac8ba9c4060_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第三十八条（节选）　信息安全系统必须采用依法认证、自主可控的信息安全产品和技术，并与主体工程同步建设，所需经费列入工程预算。
适用语境与履行义务
-/
def check_1ac8ba9c4060_38 : Rule :=
  ⟨"信息安全系统", "信息安全系统", "", "采用依法认证、自主可控的信息安全产品和技术，并与主体工程同步建设，所需经费列入工程预算", .duty⟩
theorem rule_1ac8ba9c4060_38 (e : Evidence) :
    review check_1ac8ba9c4060_38 e = outcome check_1ac8ba9c4060_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac8ba9c4060_38.context = .yes ∧ e.party check_1ac8ba9c4060_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac8ba9c4060_38.action = .yes ∧ qualification check_1ac8ba9c4060_38 e = .yes :=
  review_iff check_1ac8ba9c4060_38 e
example : tests check_1ac8ba9c4060_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第十三条（节选）　乡镇（街道）、村（社区）的图书馆（室）应当根据群众阅读需求，负责提供以时政、农业、教育、科技、法律、文化等为重点的文献借阅服务，开展读书会、法治讲堂、演讲诵读等全民阅读活动，繁荣基层文化。
适用语境与履行义务
-/
def check_31c23086a215_13 : Rule :=
  ⟨"乡镇（街道）、村（社区）的图书馆（室）", "乡镇（街道）、村（社区）的图书馆（室）", "", "根据群众阅读需求，负责提供以时政、农业、教育、科技、法律、文化等为重点的文献借阅服务，开展读书会、法治讲堂、演讲诵读等全民阅读活动，繁荣基层文化", .duty⟩
theorem rule_31c23086a215_13 (e : Evidence) :
    review check_31c23086a215_13 e = outcome check_31c23086a215_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_31c23086a215_13.context = .yes ∧ e.party check_31c23086a215_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31c23086a215_13.action = .yes ∧ qualification check_31c23086a215_13 e = .yes :=
  review_iff check_31c23086a215_13 e
example : tests check_31c23086a215_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第十四条（节选）　公共图书馆的名称、馆址等应当纳入路标、路牌、公共交通等城镇公共标识系统。
适用语境与履行义务
-/
def check_31c23086a215_14 : Rule :=
  ⟨"公共图书馆的名称、馆址等", "公共图书馆的名称、馆址等", "", "纳入路标、路牌、公共交通等城镇公共标识系统", .duty⟩
theorem rule_31c23086a215_14 (e : Evidence) :
    review check_31c23086a215_14 e = outcome check_31c23086a215_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_31c23086a215_14.context = .yes ∧ e.party check_31c23086a215_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31c23086a215_14.action = .yes ∧ qualification check_31c23086a215_14 e = .yes :=
  review_iff check_31c23086a215_14 e
example : tests check_31c23086a215_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第十六条（节选）　政府设立的公共图书馆应当建立和完善理事会等法人治理结构，吸收文化主管部门、有关管理部门、公共图书馆、专业人士、社会公众等有关方面代表参与，负责公共图书馆的章程拟定和修订、发展规划、财务预决算、重要业务等重大决策事项。
适用语境与履行义务
-/
def check_31c23086a215_16 : Rule :=
  ⟨"政府设立的公共图书馆", "政府设立的公共图书馆", "", "建立和完善理事会等法人治理结构，吸收文化主管部门、有关管理部门、公共图书馆、专业人士、社会公众等有关方面代表参与，负责公共图书馆的章程拟定和修订、发展规划、财务预决算、重要业务等重大决策事项", .duty⟩
theorem rule_31c23086a215_16 (e : Evidence) :
    review check_31c23086a215_16 e = outcome check_31c23086a215_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_31c23086a215_16.context = .yes ∧ e.party check_31c23086a215_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31c23086a215_16.action = .yes ∧ qualification check_31c23086a215_16 e = .yes :=
  review_iff check_31c23086a215_16 e
example : tests check_31c23086a215_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第十七条（节选）　政府设立的公共图书馆馆藏文献总量和年人均新增入藏量应当符合国家公布的标准和规范。
适用语境与履行义务
-/
def check_31c23086a215_17 : Rule :=
  ⟨"政府设立的公共图书馆馆藏文献总量和年人均新增入藏量", "政府设立的公共图书馆馆藏文献总量和年人均新增入藏量", "", "符合国家公布的标准和规范", .duty⟩
theorem rule_31c23086a215_17 (e : Evidence) :
    review check_31c23086a215_17 e = outcome check_31c23086a215_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_31c23086a215_17.context = .yes ∧ e.party check_31c23086a215_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31c23086a215_17.action = .yes ∧ qualification check_31c23086a215_17 e = .yes :=
  review_iff check_31c23086a215_17 e
example : tests check_31c23086a215_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第二十四条（节选）　公共图书馆应当根据当地居民的年龄结构、文化程度、就业状况和民族特点等，配置文献信息，提高服务水平。
适用语境与履行义务
-/
def check_31c23086a215_24 : Rule :=
  ⟨"公共图书馆", "公共图书馆", "", "根据当地居民的年龄结构、文化程度、就业状况和民族特点等，配置文献信息，提高服务水平", .duty⟩
theorem rule_31c23086a215_24 (e : Evidence) :
    review check_31c23086a215_24 e = outcome check_31c23086a215_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_31c23086a215_24.context = .yes ∧ e.party check_31c23086a215_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31c23086a215_24.action = .yes ∧ qualification check_31c23086a215_24 e = .yes :=
  review_iff check_31c23086a215_24 e
example : tests check_31c23086a215_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第二十六条（节选）　公共图书馆应当推动、引导、服务全民阅读，围绕世界读书日、全民读书月以及重要文化节庆日，开展阅读指导、读书交流、演讲诵读、图书互换共享等活动，培育和巩固阅读品牌。
适用语境与履行义务
-/
def check_31c23086a215_26 : Rule :=
  ⟨"公共图书馆", "公共图书馆", "", "推动、引导、服务全民阅读，围绕世界读书日、全民读书月以及重要文化节庆日，开展阅读指导、读书交流、演讲诵读、图书互换共享等活动，培育和巩固阅读品牌", .duty⟩
theorem rule_31c23086a215_26 (e : Evidence) :
    review check_31c23086a215_26 e = outcome check_31c23086a215_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_31c23086a215_26.context = .yes ∧ e.party check_31c23086a215_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31c23086a215_26.action = .yes ∧ qualification check_31c23086a215_26 e = .yes :=
  review_iff check_31c23086a215_26 e
example : tests check_31c23086a215_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第二十九条（节选）　政府设立的公共图书馆应当加强数字资源建设，通过门户网站、移动服务终端、自助服务设施、流动服务设施、便携式智能设备以及新媒体平台等，向社会公众提供线上线下相结合的便捷服务。
适用语境与履行义务
-/
def check_31c23086a215_29 : Rule :=
  ⟨"政府设立的公共图书馆", "政府设立的公共图书馆", "", "加强数字资源建设，通过门户网站、移动服务终端、自助服务设施、流动服务设施、便携式智能设备以及新媒体平台等，向社会公众提供线上线下相结合的便捷服务", .duty⟩
theorem rule_31c23086a215_29 (e : Evidence) :
    review check_31c23086a215_29 e = outcome check_31c23086a215_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_31c23086a215_29.context = .yes ∧ e.party check_31c23086a215_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31c23086a215_29.action = .yes ∧ qualification check_31c23086a215_29 e = .yes :=
  review_iff check_31c23086a215_29 e
example : tests check_31c23086a215_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第九条（节选）　建设单位对地质复杂或者结构特殊的桥梁、隧道、高边坡、深基坑、大型临时围堰以及采用新技术、新材料、新工艺、新设备的公路建设工程，应当明确专项质量管理措施和要求，组织做好施工过程的技术控制。
适用语境与履行义务
-/
def check_296239ff5565_9 : Rule :=
  ⟨"建设单位对地质复杂或者结构特殊的桥梁、隧道、高边坡、深基坑、大型临时围堰以及采用新技术、新材料、新工艺、新设备的公路建设工程", "建设单位对地质复杂或者结构特殊的桥梁、隧道、高边坡、深基坑、大型临时围堰以及采用新技术、新材料、新工艺、新设备的公路建设工程", "", "明确专项质量管理措施和要求，组织做好施工过程的技术控制", .duty⟩
theorem rule_296239ff5565_9 (e : Evidence) :
    review check_296239ff5565_9 e = outcome check_296239ff5565_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_296239ff5565_9.context = .yes ∧ e.party check_296239ff5565_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_296239ff5565_9.action = .yes ∧ qualification check_296239ff5565_9 e = .yes :=
  review_iff check_296239ff5565_9 e
example : tests check_296239ff5565_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第二条（节选）　在自治区行政区域内从事农业机械科研推广、质量保障、社会化服务及农业机械化扶持等活动，应当遵守本条例。
适用语境与履行义务
-/
def check_1feeab2ab626_2 : Rule :=
  ⟨"在自治区行政区域内从事农业机械科研推广、质量保障、社会化服务及农业机械化扶持等活动", "在自治区行政区域内从事农业机械科研推广、质量保障、社会化服务及农业机械化扶持等活动", "", "遵守本条例", .duty⟩
theorem rule_1feeab2ab626_2 (e : Evidence) :
    review check_1feeab2ab626_2 e = outcome check_1feeab2ab626_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_1feeab2ab626_2.context = .yes ∧ e.party check_1feeab2ab626_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1feeab2ab626_2.action = .yes ∧ qualification check_1feeab2ab626_2 e = .yes :=
  review_iff check_1feeab2ab626_2 e
example : tests check_1feeab2ab626_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第五条（节选）　县级以上人民政府应当完善农业机械化服务体系和农业机械安全监督管理体系，建立健全农业机械安全生产责任制，将农业机械安全纳入政府安全生产工作考核。
适用语境与履行义务
-/
def check_1feeab2ab626_5 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "完善农业机械化服务体系和农业机械安全监督管理体系，建立健全农业机械安全生产责任制，将农业机械安全纳入政府安全生产工作考核", .duty⟩
theorem rule_1feeab2ab626_5 (e : Evidence) :
    review check_1feeab2ab626_5 e = outcome check_1feeab2ab626_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_1feeab2ab626_5.context = .yes ∧ e.party check_1feeab2ab626_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1feeab2ab626_5.action = .yes ∧ qualification check_1feeab2ab626_5 e = .yes :=
  review_iff check_1feeab2ab626_5 e
example : tests check_1feeab2ab626_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第七条（节选）　县级以上人民政府农业机械化主管部门应当按照安全生产、预防为主的方针，组织开展农业机械应用技术、安全生产知识和法律、法规等的宣传教育。
适用语境与履行义务
-/
def check_1feeab2ab626_7 : Rule :=
  ⟨"县级以上人民政府农业机械化主管部门", "县级以上人民政府农业机械化主管部门", "", "按照安全生产、预防为主的方针，组织开展农业机械应用技术、安全生产知识和法律、法规等的宣传教育", .duty⟩
theorem rule_1feeab2ab626_7 (e : Evidence) :
    review check_1feeab2ab626_7 e = outcome check_1feeab2ab626_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_1feeab2ab626_7.context = .yes ∧ e.party check_1feeab2ab626_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1feeab2ab626_7.action = .yes ∧ qualification check_1feeab2ab626_7 e = .yes :=
  review_iff check_1feeab2ab626_7 e
example : tests check_1feeab2ab626_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第二十九条（节选）　县级以上人民政府农业机械化主管部门应当组织、协调农业机械跨区作业，提供有关技术和信息服务，并实施安全监督管理。
适用语境与履行义务
-/
def check_1feeab2ab626_29 : Rule :=
  ⟨"县级以上人民政府农业机械化主管部门", "县级以上人民政府农业机械化主管部门", "", "组织、协调农业机械跨区作业，提供有关技术和信息服务，并实施安全监督管理", .duty⟩
theorem rule_1feeab2ab626_29 (e : Evidence) :
    review check_1feeab2ab626_29 e = outcome check_1feeab2ab626_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_1feeab2ab626_29.context = .yes ∧ e.party check_1feeab2ab626_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1feeab2ab626_29.action = .yes ∧ qualification check_1feeab2ab626_29 e = .yes :=
  review_iff check_1feeab2ab626_29 e
example : tests check_1feeab2ab626_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第十四条（节选）　拖拉机、联合收割机驾驶证超过有效期的，不得驾驶拖拉机、联合收割机。
适用语境与禁止行为
-/
def check_b1ab13f06661_14 : Rule :=
  ⟨"拖拉机、联合收割机驾驶证超过有效期的", "拖拉机、联合收割机驾驶证超过有效期的", "", "驾驶拖拉机、联合收割机", .ban⟩
theorem rule_b1ab13f06661_14 (e : Evidence) :
    review check_b1ab13f06661_14 e = outcome check_b1ab13f06661_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1ab13f06661_14.context = .yes ∧ e.party check_b1ab13f06661_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1ab13f06661_14.action = .yes ∧ qualification check_b1ab13f06661_14 e = .yes :=
  review_iff check_b1ab13f06661_14 e
example : tests check_b1ab13f06661_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第三十三条（节选）　交通、水利等大型基础设施建设项目需要利用农村公路作为施工便道使用的，建设单位应当征求有关村（居）民委员会的意见，并与有关县（市、区）人民政府交通运输主管部门、乡（镇）人民政府签订协议，落实公路安全保护、环境保护措施。
适用语境与履行义务
-/
def check_2cee74f49287_33 : Rule :=
  ⟨"交通、水利等大型基础设施建设项目需要利用农村公路作为施工便道使用的", "建设单位", "", "征求有关村（居）民委员会的意见，并与有关县（市、区）人民政府交通运输主管部门、乡（镇）人民政府签订协议，落实公路安全保护、环境保护措施", .duty⟩
theorem rule_2cee74f49287_33 (e : Evidence) :
    review check_2cee74f49287_33 e = outcome check_2cee74f49287_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_2cee74f49287_33.context = .yes ∧ e.party check_2cee74f49287_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2cee74f49287_33.action = .yes ∧ qualification check_2cee74f49287_33 e = .yes :=
  review_iff check_2cee74f49287_33 e
example : tests check_2cee74f49287_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第三十五条（节选）　限高、限宽设施应当有明显标志和夜间反光标志。
适用语境与履行义务
-/
def check_2cee74f49287_35 : Rule :=
  ⟨"限高、限宽设施", "限高、限宽设施", "", "有明显标志和夜间反光标志", .duty⟩
theorem rule_2cee74f49287_35 (e : Evidence) :
    review check_2cee74f49287_35 e = outcome check_2cee74f49287_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_2cee74f49287_35.context = .yes ∧ e.party check_2cee74f49287_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2cee74f49287_35.action = .yes ∧ qualification check_2cee74f49287_35 e = .yes :=
  review_iff check_2cee74f49287_35 e
example : tests check_2cee74f49287_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第四十一条（节选）　开通农村客运班线的，应当在确保安全的前提下，依照便民原则，合理设置停靠站点。
适用语境与履行义务
-/
def check_2cee74f49287_41 : Rule :=
  ⟨"开通农村客运班线的", "开通农村客运班线的", "", "在确保安全的前提下，依照便民原则，合理设置停靠站点", .duty⟩
theorem rule_2cee74f49287_41 (e : Evidence) :
    review check_2cee74f49287_41 e = outcome check_2cee74f49287_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_2cee74f49287_41.context = .yes ∧ e.party check_2cee74f49287_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2cee74f49287_41.action = .yes ∧ qualification check_2cee74f49287_41 e = .yes :=
  review_iff check_2cee74f49287_41 e
example : tests check_2cee74f49287_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第四十三条（节选）　农村客运可以根据出行需求、公路通行条件、财政保障能力等因素，采取城市公交延伸、农村客运公交化运营、农村客运班线、区域经营、预约响应等形式组织运营。
适用语境与选择办理
-/
def check_2cee74f49287_43 : Rule :=
  ⟨"农村客运", "农村客运", "", "根据出行需求、公路通行条件、财政保障能力等因素，采取城市公交延伸、农村客运公交化运营、农村客运班线、区域经营、预约响应等形式组织运营", .choice⟩
theorem rule_2cee74f49287_43 (e : Evidence) :
    review check_2cee74f49287_43 e = outcome check_2cee74f49287_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_2cee74f49287_43.context = .yes ∧ e.party check_2cee74f49287_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2cee74f49287_43.action = .yes ∧ qualification check_2cee74f49287_43 e = .yes :=
  review_iff check_2cee74f49287_43 e
example : tests check_2cee74f49287_43 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区农村集体经济组织资产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb
原文节选
第八条（节选）　经营和使用农村集体经济组织资产，应当遵循保值和增值的原则。
适用语境与履行义务
-/
def check_381786643e01_8 : Rule :=
  ⟨"经营和使用农村集体经济组织资产", "经营和使用农村集体经济组织资产", "", "遵循保值和增值的原则", .duty⟩
theorem rule_381786643e01_8 (e : Evidence) :
    review check_381786643e01_8 e = outcome check_381786643e01_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_381786643e01_8.context = .yes ∧ e.party check_381786643e01_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_381786643e01_8.action = .yes ∧ qualification check_381786643e01_8 e = .yes :=
  review_iff check_381786643e01_8 e
example : tests check_381786643e01_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区农村集体经济组织资产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb
原文节选
第二十一条（节选）　农村集体经济组织编制年终财务决算时，必须结清全年的收入和支出，清理债权、债务，兑现承包、租赁合同。
适用语境与履行义务
-/
def check_381786643e01_21 : Rule :=
  ⟨"农村集体经济组织编制年终财务决算时", "农村集体经济组织编制年终财务决算时", "", "结清全年的收入和支出，清理债权、债务，兑现承包、租赁合同", .duty⟩
theorem rule_381786643e01_21 (e : Evidence) :
    review check_381786643e01_21 e = outcome check_381786643e01_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_381786643e01_21.context = .yes ∧ e.party check_381786643e01_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_381786643e01_21.action = .yes ∧ qualification check_381786643e01_21 e = .yes :=
  review_iff check_381786643e01_21 e
example : tests check_381786643e01_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区农田地膜管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14d546b3036
原文节选
第三条（节选）　生产、销售、使用的聚乙烯吹塑农用地面覆盖薄膜应当符合强制性国家标准。
适用语境与履行义务
-/
def check_dc94de050e7d_3 : Rule :=
  ⟨"生产、销售、使用的聚乙烯吹塑农用地面覆盖薄膜", "生产、销售、使用的聚乙烯吹塑农用地面覆盖薄膜", "", "符合强制性国家标准", .duty⟩
theorem rule_dc94de050e7d_3 (e : Evidence) :
    review check_dc94de050e7d_3 e = outcome check_dc94de050e7d_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc94de050e7d_3.context = .yes ∧ e.party check_dc94de050e7d_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc94de050e7d_3.action = .yes ∧ qualification check_dc94de050e7d_3 e = .yes :=
  review_iff check_dc94de050e7d_3 e
example : tests check_dc94de050e7d_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区农田地膜管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14d546b3036
原文节选
第七条（节选）　县级以上人民政府农业农村主管部门及其农业技术推广服务机构、农业技术人员应当定期开展农田地膜污染防治宣传工作，引导农田地膜使用者采用有利于回收的覆膜方式以及适期揭膜等新技术，科学降低农田地膜覆盖度，提高废旧农田地膜回收率，降低农业生态环境污染。
适用语境与履行义务
-/
def check_dc94de050e7d_7 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门及其农业技术推广服务机构、农业技术人员", "县级以上人民政府农业农村主管部门及其农业技术推广服务机构、农业技术人员", "", "定期开展农田地膜污染防治宣传工作，引导农田地膜使用者采用有利于回收的覆膜方式以及适期揭膜等新技术，科学降低农田地膜覆盖度，提高废旧农田地膜回收率，降低农业生态环境污染", .duty⟩
theorem rule_dc94de050e7d_7 (e : Evidence) :
    review check_dc94de050e7d_7 e = outcome check_dc94de050e7d_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc94de050e7d_7.context = .yes ∧ e.party check_dc94de050e7d_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc94de050e7d_7.action = .yes ∧ qualification check_dc94de050e7d_7 e = .yes :=
  review_iff check_dc94de050e7d_7 e
example : tests check_dc94de050e7d_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区农田地膜管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14d546b3036
原文节选
第九条（节选）　农田地膜生产者应当在每卷地膜上标注可辨识的企业标识，便于产品追溯和市场监管。
适用语境与履行义务
-/
def check_dc94de050e7d_9 : Rule :=
  ⟨"农田地膜生产者", "农田地膜生产者", "", "在每卷地膜上标注可辨识的企业标识，便于产品追溯和市场监管", .duty⟩
theorem rule_dc94de050e7d_9 (e : Evidence) :
    review check_dc94de050e7d_9 e = outcome check_dc94de050e7d_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc94de050e7d_9.context = .yes ∧ e.party check_dc94de050e7d_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc94de050e7d_9.action = .yes ∧ qualification check_dc94de050e7d_9 e = .yes :=
  review_iff check_dc94de050e7d_9 e
example : tests check_dc94de050e7d_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区农田水利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
原文节选
第十一条（节选）　农田水利工程建设项目应当按照有关技术标准设置计量、监测、信息控制等管理设施以及巡检道路、管理用房等附属设施，并与主体工程同时设计、同时施工、同时投入使用。
适用语境与履行义务
-/
def check_9c89897a85b7_11 : Rule :=
  ⟨"农田水利工程建设项目", "农田水利工程建设项目", "", "按照有关技术标准设置计量、监测、信息控制等管理设施以及巡检道路、管理用房等附属设施，并与主体工程同时设计、同时施工、同时投入使用", .duty⟩
theorem rule_9c89897a85b7_11 (e : Evidence) :
    review check_9c89897a85b7_11 e = outcome check_9c89897a85b7_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c89897a85b7_11.context = .yes ∧ e.party check_9c89897a85b7_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c89897a85b7_11.action = .yes ∧ qualification check_9c89897a85b7_11 e = .yes :=
  review_iff check_9c89897a85b7_11 e
example : tests check_9c89897a85b7_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区农田水利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
原文节选
第十二条（节选）　农田水利工程经依法验收合格后，县级以上人民政府水行政、农业农村等部门应当按照职责组织造册存档、移交相关工程资料，落实管护责任主体。
适用语境与履行义务
-/
def check_9c89897a85b7_12 : Rule :=
  ⟨"农田水利工程经依法验收合格后", "县级以上人民政府水行政、农业农村等部门", "", "按照职责组织造册存档、移交相关工程资料，落实管护责任主体", .duty⟩
theorem rule_9c89897a85b7_12 (e : Evidence) :
    review check_9c89897a85b7_12 e = outcome check_9c89897a85b7_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c89897a85b7_12.context = .yes ∧ e.party check_9c89897a85b7_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c89897a85b7_12.action = .yes ∧ qualification check_9c89897a85b7_12 e = .yes :=
  review_iff check_9c89897a85b7_12 e
example : tests check_9c89897a85b7_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第三条（节选）　凡具有南疆地区户籍或者以南疆地区为经常居住地，并已完成九年义务教育的适龄初中毕业生（以下统称适龄学生），应当接受高中阶段教育。
适用语境与履行义务
-/
def check_b0c8c12349de_3 : Rule :=
  ⟨"凡具有南疆地区户籍或者以南疆地区为经常居住地，并已完成九年义务教育的适龄初中毕业生（以下统称适龄学生）", "凡具有南疆地区户籍或者以南疆地区为经常居住地，并已完成九年义务教育的适龄初中毕业生（以下统称适龄学生）", "", "接受高中阶段教育", .duty⟩
theorem rule_b0c8c12349de_3 (e : Evidence) :
    review check_b0c8c12349de_3 e = outcome check_b0c8c12349de_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_b0c8c12349de_3.context = .yes ∧ e.party check_b0c8c12349de_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b0c8c12349de_3.action = .yes ∧ qualification check_b0c8c12349de_3 e = .yes :=
  review_iff check_b0c8c12349de_3 e
example : tests check_b0c8c12349de_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第十九条（节选）　学校应当尊重和维护适龄学生平等接受教育的权利，公平公正对待学生，做好适龄学生入学和防止辍学工作，保障适龄学生的入学率、巩固率。
适用语境与履行义务
-/
def check_b0c8c12349de_19 : Rule :=
  ⟨"学校", "学校", "", "尊重和维护适龄学生平等接受教育的权利，公平公正对待学生，做好适龄学生入学和防止辍学工作，保障适龄学生的入学率、巩固率", .duty⟩
theorem rule_b0c8c12349de_19 (e : Evidence) :
    review check_b0c8c12349de_19 e = outcome check_b0c8c12349de_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b0c8c12349de_19.context = .yes ∧ e.party check_b0c8c12349de_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b0c8c12349de_19.action = .yes ∧ qualification check_b0c8c12349de_19 e = .yes :=
  review_iff check_b0c8c12349de_19 e
example : tests check_b0c8c12349de_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71dcacd16281
原文节选
第十二条（节选）　厂务公开工作每年至少向职工（代表）大会报告一次，职工（代表）大会对厂务公开工作进行民主评议，根据评议意见，相关部门应当制定整改措施，并对提出的问题给予答复或者说明。
适用语境与履行义务
-/
def check_fcf4b47e77f3_12 : Rule :=
  ⟨"厂务公开工作每年至少向职工（代表）大会报告一次，职工（代表）大会对厂务公开工作进行民主评议，根据评议意见", "相关部门", "", "制定整改措施，并对提出的问题给予答复或者说明", .duty⟩
theorem rule_fcf4b47e77f3_12 (e : Evidence) :
    review check_fcf4b47e77f3_12 e = outcome check_fcf4b47e77f3_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_fcf4b47e77f3_12.context = .yes ∧ e.party check_fcf4b47e77f3_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fcf4b47e77f3_12.action = .yes ∧ qualification check_fcf4b47e77f3_12 e = .yes :=
  review_iff check_fcf4b47e77f3_12 e
example : tests check_fcf4b47e77f3_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
