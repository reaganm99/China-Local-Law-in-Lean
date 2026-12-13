import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第八条（节选）　乡村水域应当按照河（湖、库）长制进行保护管理。
适用语境与履行义务
-/
def check_d069bc92b48a_8 : Rule :=
  ⟨"乡村水域", "乡村水域", "", "按照河（湖、库）长制进行保护管理", .duty⟩
theorem rule_d069bc92b48a_8 (e : Evidence) :
    review check_d069bc92b48a_8 e = outcome check_d069bc92b48a_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_d069bc92b48a_8.context = .yes ∧ e.party check_d069bc92b48a_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d069bc92b48a_8.action = .yes ∧ qualification check_d069bc92b48a_8 e = .yes :=
  review_iff check_d069bc92b48a_8 e
example : tests check_d069bc92b48a_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第十五条（节选）　自治州各级人民政府应当推行生活垃圾分类收集、集中转运处置，逐步实现垃圾无害化、减量化、资源化处理。
适用语境与履行义务
-/
def check_d069bc92b48a_15 : Rule :=
  ⟨"自治州各级人民政府", "自治州各级人民政府", "", "推行生活垃圾分类收集、集中转运处置，逐步实现垃圾无害化、减量化、资源化处理", .duty⟩
theorem rule_d069bc92b48a_15 (e : Evidence) :
    review check_d069bc92b48a_15 e = outcome check_d069bc92b48a_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d069bc92b48a_15.context = .yes ∧ e.party check_d069bc92b48a_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d069bc92b48a_15.action = .yes ∧ qualification check_d069bc92b48a_15 e = .yes :=
  review_iff check_d069bc92b48a_15 e
example : tests check_d069bc92b48a_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第二十条（节选）　县（市）人民政府应当制定并组织实施乡村卫生厕所的规划和建设，逐步达到卫生厕所标准。
适用语境与履行义务
-/
def check_d069bc92b48a_20 : Rule :=
  ⟨"县（市）人民政府", "县（市）人民政府", "", "制定并组织实施乡村卫生厕所的规划和建设，逐步达到卫生厕所标准", .duty⟩
theorem rule_d069bc92b48a_20 (e : Evidence) :
    review check_d069bc92b48a_20 e = outcome check_d069bc92b48a_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d069bc92b48a_20.context = .yes ∧ e.party check_d069bc92b48a_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d069bc92b48a_20.action = .yes ∧ qualification check_d069bc92b48a_20 e = .yes :=
  review_iff check_d069bc92b48a_20 e
example : tests check_d069bc92b48a_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第二十五条（节选）　村民应当对住宅庭院、房前屋后进行清洁，柴草、粪肥在指定地点堆放。
适用语境与履行义务
-/
def check_d069bc92b48a_25 : Rule :=
  ⟨"村民", "村民", "", "对住宅庭院、房前屋后进行清洁，柴草、粪肥在指定地点堆放", .duty⟩
theorem rule_d069bc92b48a_25 (e : Evidence) :
    review check_d069bc92b48a_25 e = outcome check_d069bc92b48a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_d069bc92b48a_25.context = .yes ∧ e.party check_d069bc92b48a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d069bc92b48a_25.action = .yes ∧ qualification check_d069bc92b48a_25 e = .yes :=
  review_iff check_d069bc92b48a_25 e
example : tests check_d069bc92b48a_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州伊犁马保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d6b89173021c
原文节选
第十一条（节选）　涉马行业协会应当推动制定和实施伊犁马及其产品的团体标准，开展伊犁马品种登记，建立伊犁马系谱档案，健全赛事、行业服务等自律性管理制度，推动行业诚信建设。
适用语境与履行义务
-/
def check_9a4910c22a0c_11 : Rule :=
  ⟨"涉马行业协会", "涉马行业协会", "", "推动制定和实施伊犁马及其产品的团体标准，开展伊犁马品种登记，建立伊犁马系谱档案，健全赛事、行业服务等自律性管理制度，推动行业诚信建设", .duty⟩
theorem rule_9a4910c22a0c_11 (e : Evidence) :
    review check_9a4910c22a0c_11 e = outcome check_9a4910c22a0c_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a4910c22a0c_11.context = .yes ∧ e.party check_9a4910c22a0c_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a4910c22a0c_11.action = .yes ∧ qualification check_9a4910c22a0c_11 e = .yes :=
  review_iff check_9a4910c22a0c_11 e
example : tests check_9a4910c22a0c_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州伊犁马保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d6b89173021c
原文节选
第十四条（节选）　自治州人民政府，地区行政公署，优势产区县（市）人民政府应当加强对马配种站的监督管理。
适用语境与履行义务
-/
def check_9a4910c22a0c_14 : Rule :=
  ⟨"自治州人民政府，地区行政公署", "优势产区县（市）人民政府", "", "加强对马配种站的监督管理", .duty⟩
theorem rule_9a4910c22a0c_14 (e : Evidence) :
    review check_9a4910c22a0c_14 e = outcome check_9a4910c22a0c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a4910c22a0c_14.context = .yes ∧ e.party check_9a4910c22a0c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a4910c22a0c_14.action = .yes ∧ qualification check_9a4910c22a0c_14 e = .yes :=
  review_iff check_9a4910c22a0c_14 e
example : tests check_9a4910c22a0c_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州伊犁马保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d6b89173021c
原文节选
第十七条（节选）　自治州人民政府，地区行政公署，优势产区县（市）人民政府应当将伊犁马骑乘纳入全民健身服务体系，建设赛马赛事基地，建立健全区域联赛制度，打造伊犁马赛马赛事平台，开展凸显伊犁马优势性能的专项赛事和马文化特色赛事活动，推进伊犁马赛事专业化、多元化。
适用语境与履行义务
-/
def check_9a4910c22a0c_17 : Rule :=
  ⟨"自治州人民政府，地区行政公署", "优势产区县（市）人民政府", "", "将伊犁马骑乘纳入全民健身服务体系，建设赛马赛事基地，建立健全区域联赛制度，打造伊犁马赛马赛事平台，开展凸显伊犁马优势性能的专项赛事和马文化特色赛事活动，推进伊犁马赛事专业化、多元化", .duty⟩
theorem rule_9a4910c22a0c_17 (e : Evidence) :
    review check_9a4910c22a0c_17 e = outcome check_9a4910c22a0c_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a4910c22a0c_17.context = .yes ∧ e.party check_9a4910c22a0c_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a4910c22a0c_17.action = .yes ∧ qualification check_9a4910c22a0c_17 e = .yes :=
  review_iff check_9a4910c22a0c_17 e
example : tests check_9a4910c22a0c_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州伊犁马保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d6b89173021c
原文节选
第二十一条（节选）　自治州人民政府，地区行政公署，优势产区县（市）人民政府应当建立“昭苏天马”农产品地理标志证明商标的运行、管理和保护等相关制度，支持申请“伊犁马”地理标志证明商标，利用广播、电视、报刊、互联网等多种形式宣传伊犁马文化，实施品牌营销策划，讲好伊犁马故事，提升品牌知名度。
适用语境与履行义务
-/
def check_9a4910c22a0c_21 : Rule :=
  ⟨"自治州人民政府，地区行政公署", "优势产区县（市）人民政府", "", "建立“昭苏天马”农产品地理标志证明商标的运行、管理和保护等相关制度，支持申请“伊犁马”地理标志证明商标，利用广播、电视、报刊、互联网等多种形式宣传伊犁马文化，实施品牌营销策划，讲好伊犁马故事，提升品牌知名度", .duty⟩
theorem rule_9a4910c22a0c_21 (e : Evidence) :
    review check_9a4910c22a0c_21 e = outcome check_9a4910c22a0c_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a4910c22a0c_21.context = .yes ∧ e.party check_9a4910c22a0c_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a4910c22a0c_21.action = .yes ∧ qualification check_9a4910c22a0c_21 e = .yes :=
  review_iff check_9a4910c22a0c_21 e
example : tests check_9a4910c22a0c_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第六条（节选）　州、地区、县（市）人民政府（行政公署）应当建立健全全域旅游产业发展协调机制，协调本区域全域旅游工作，研究解决全域旅游发展中的重大问题，并与周边地区建立联动机制，推动区域旅游业开放、畅通、融合、协同发展。
适用语境与履行义务
-/
def check_9fa4ed44f19b_6 : Rule :=
  ⟨"州、地区、县（市）人民政府（行政公署）", "州、地区、县（市）人民政府（行政公署）", "", "建立健全全域旅游产业发展协调机制，协调本区域全域旅游工作，研究解决全域旅游发展中的重大问题，并与周边地区建立联动机制，推动区域旅游业开放、畅通、融合、协同发展", .duty⟩
theorem rule_9fa4ed44f19b_6 (e : Evidence) :
    review check_9fa4ed44f19b_6 e = outcome check_9fa4ed44f19b_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fa4ed44f19b_6.context = .yes ∧ e.party check_9fa4ed44f19b_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fa4ed44f19b_6.action = .yes ∧ qualification check_9fa4ed44f19b_6 e = .yes :=
  review_iff check_9fa4ed44f19b_6 e
example : tests check_9fa4ed44f19b_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第十六条（节选）　全域旅游发展规划应当纳入国土空间规划，并与生态保护红线，林地、草原、湿地保护利用规划，饮用水水源地保护区规划及水岸线保护规划等相衔接。
适用语境与履行义务
-/
def check_9fa4ed44f19b_16 : Rule :=
  ⟨"全域旅游发展规划", "全域旅游发展规划", "", "纳入国土空间规划，并与生态保护红线，林地、草原、湿地保护利用规划，饮用水水源地保护区规划及水岸线保护规划等相衔接", .duty⟩
theorem rule_9fa4ed44f19b_16 (e : Evidence) :
    review check_9fa4ed44f19b_16 e = outcome check_9fa4ed44f19b_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fa4ed44f19b_16.context = .yes ∧ e.party check_9fa4ed44f19b_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fa4ed44f19b_16.action = .yes ∧ qualification check_9fa4ed44f19b_16 e = .yes :=
  review_iff check_9fa4ed44f19b_16 e
example : tests check_9fa4ed44f19b_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第十九条（节选）　州、地区、县(市)人民政府（行政公署）应当支持具有地方特色的旅游商品创意研发，打造体现本土特色的旅游商品和文创产品，促进旅游商品的生产和销售。
适用语境与履行义务
-/
def check_9fa4ed44f19b_19 : Rule :=
  ⟨"州、地区、县(市)人民政府（行政公署）", "州、地区、县(市)人民政府（行政公署）", "", "支持具有地方特色的旅游商品创意研发，打造体现本土特色的旅游商品和文创产品，促进旅游商品的生产和销售", .duty⟩
theorem rule_9fa4ed44f19b_19 (e : Evidence) :
    review check_9fa4ed44f19b_19 e = outcome check_9fa4ed44f19b_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fa4ed44f19b_19.context = .yes ∧ e.party check_9fa4ed44f19b_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fa4ed44f19b_19.action = .yes ∧ qualification check_9fa4ed44f19b_19 e = .yes :=
  review_iff check_9fa4ed44f19b_19 e
example : tests check_9fa4ed44f19b_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第二十条（节选）　州、地区人民政府（行政公署）应当统筹推进区域全域旅游交通设施建设，构建便捷畅通的跨地区、县市之间的立体交通网络。
适用语境与履行义务
-/
def check_9fa4ed44f19b_20 : Rule :=
  ⟨"州、地区人民政府（行政公署）", "州、地区人民政府（行政公署）", "", "统筹推进区域全域旅游交通设施建设，构建便捷畅通的跨地区、县市之间的立体交通网络", .duty⟩
theorem rule_9fa4ed44f19b_20 (e : Evidence) :
    review check_9fa4ed44f19b_20 e = outcome check_9fa4ed44f19b_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fa4ed44f19b_20.context = .yes ∧ e.party check_9fa4ed44f19b_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fa4ed44f19b_20.action = .yes ∧ qualification check_9fa4ed44f19b_20 e = .yes :=
  review_iff check_9fa4ed44f19b_20 e
example : tests check_9fa4ed44f19b_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第二十七条（节选）　旅游景区、游客接待中心、旅游线路沿线、交通集散点、旅游饭店、旅游娱乐场所、休闲街道、自驾车营地、旅游乡村、加油（气）站、超市商场等地点应当建设环保节能、清洁卫生的旅游厕所。
适用语境与履行义务
-/
def check_9fa4ed44f19b_27 : Rule :=
  ⟨"旅游景区、游客接待中心、旅游线路沿线、交通集散点、旅游饭店、旅游娱乐场所、休闲街道、自驾车营地、旅游乡村、加油（气）站、超市商场等地点", "旅游景区、游客接待中心、旅游线路沿线、交通集散点、旅游饭店、旅游娱乐场所、休闲街道、自驾车营地、旅游乡村、加油（气）站、超市商场等地点", "", "建设环保节能、清洁卫生的旅游厕所", .duty⟩
theorem rule_9fa4ed44f19b_27 (e : Evidence) :
    review check_9fa4ed44f19b_27 e = outcome check_9fa4ed44f19b_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fa4ed44f19b_27.context = .yes ∧ e.party check_9fa4ed44f19b_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fa4ed44f19b_27.action = .yes ∧ qualification check_9fa4ed44f19b_27 e = .yes :=
  review_iff check_9fa4ed44f19b_27 e
example : tests check_9fa4ed44f19b_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第二十八条（节选）　旅游资源开发利用应当遵循保护优先、科学规划、合理开发、永续利用的原则，任何单位和个人都有保护旅游资源的义务。
适用语境与履行义务
-/
def check_9fa4ed44f19b_28 : Rule :=
  ⟨"旅游资源开发利用", "旅游资源开发利用", "", "遵循保护优先、科学规划、合理开发、永续利用的原则，任何单位和个人都有保护旅游资源的义务", .duty⟩
theorem rule_9fa4ed44f19b_28 (e : Evidence) :
    review check_9fa4ed44f19b_28 e = outcome check_9fa4ed44f19b_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fa4ed44f19b_28.context = .yes ∧ e.party check_9fa4ed44f19b_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fa4ed44f19b_28.action = .yes ∧ qualification check_9fa4ed44f19b_28 e = .yes :=
  review_iff check_9fa4ed44f19b_28 e
example : tests check_9fa4ed44f19b_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第三十条（节选）　旅游资源开发利用应当依法实行立项审批、环境影响评价、社会稳定和安全生产风险评估等制度。
适用语境与履行义务
-/
def check_9fa4ed44f19b_30 : Rule :=
  ⟨"旅游资源开发利用", "旅游资源开发利用", "", "依法实行立项审批、环境影响评价、社会稳定和安全生产风险评估等制度", .duty⟩
theorem rule_9fa4ed44f19b_30 (e : Evidence) :
    review check_9fa4ed44f19b_30 e = outcome check_9fa4ed44f19b_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fa4ed44f19b_30.context = .yes ∧ e.party check_9fa4ed44f19b_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fa4ed44f19b_30.action = .yes ∧ qualification check_9fa4ed44f19b_30 e = .yes :=
  review_iff check_9fa4ed44f19b_30 e
example : tests check_9fa4ed44f19b_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第三十五条（节选）　州、地区、县(市)人民政府（行政公署）应当在对外宣传、重大文化、经贸、体育等活动中统一使用自治州或者地区旅游形象标识和宣传语。
适用语境与履行义务
-/
def check_9fa4ed44f19b_35 : Rule :=
  ⟨"州、地区、县(市)人民政府（行政公署）", "州、地区、县(市)人民政府（行政公署）", "", "在对外宣传、重大文化、经贸、体育等活动中统一使用自治州或者地区旅游形象标识和宣传语", .duty⟩
theorem rule_9fa4ed44f19b_35 (e : Evidence) :
    review check_9fa4ed44f19b_35 e = outcome check_9fa4ed44f19b_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fa4ed44f19b_35.context = .yes ∧ e.party check_9fa4ed44f19b_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fa4ed44f19b_35.action = .yes ∧ qualification check_9fa4ed44f19b_35 e = .yes :=
  review_iff check_9fa4ed44f19b_35 e
example : tests check_9fa4ed44f19b_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第三十六条（节选）　州人民政府、地区行政公署应当统筹协调周边州、市（地区），外省（区）、市人民政府以及社会组织，建立全域旅游营销宣传推介联动机制，形成宣传推介联盟合作平台和旅游宣传网络合作平台。
适用语境与履行义务
-/
def check_9fa4ed44f19b_36 : Rule :=
  ⟨"州人民政府、地区行政公署", "州人民政府、地区行政公署", "", "统筹协调周边州、市（地区），外省（区）、市人民政府以及社会组织，建立全域旅游营销宣传推介联动机制，形成宣传推介联盟合作平台和旅游宣传网络合作平台", .duty⟩
theorem rule_9fa4ed44f19b_36 (e : Evidence) :
    review check_9fa4ed44f19b_36 e = outcome check_9fa4ed44f19b_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fa4ed44f19b_36.context = .yes ∧ e.party check_9fa4ed44f19b_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fa4ed44f19b_36.action = .yes ∧ qualification check_9fa4ed44f19b_36 e = .yes :=
  review_iff check_9fa4ed44f19b_36 e
example : tests check_9fa4ed44f19b_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第三十七条（节选）　州、地区、县(市)人民政府（行政公署）应当建立政府部门、行业、企业、媒体、公众等参与的全域旅游营销机制，宣传旅游产品、推介旅游品牌、提升全域旅游整体吸引力。
适用语境与履行义务
-/
def check_9fa4ed44f19b_37 : Rule :=
  ⟨"州、地区、县(市)人民政府（行政公署）", "州、地区、县(市)人民政府（行政公署）", "", "建立政府部门、行业、企业、媒体、公众等参与的全域旅游营销机制，宣传旅游产品、推介旅游品牌、提升全域旅游整体吸引力", .duty⟩
theorem rule_9fa4ed44f19b_37 (e : Evidence) :
    review check_9fa4ed44f19b_37 e = outcome check_9fa4ed44f19b_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fa4ed44f19b_37.context = .yes ∧ e.party check_9fa4ed44f19b_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fa4ed44f19b_37.action = .yes ∧ qualification check_9fa4ed44f19b_37 e = .yes :=
  review_iff check_9fa4ed44f19b_37 e
example : tests check_9fa4ed44f19b_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第三十八条（节选）　州、地区、县(市)人民政府（行政公署）应当根据资源特点，开发春、冬季旅游潜力，开展特色鲜明、内涵丰富的淡季主题旅游活动，推动四季宜游发展。
适用语境与履行义务
-/
def check_9fa4ed44f19b_38 : Rule :=
  ⟨"州、地区、县(市)人民政府（行政公署）", "州、地区、县(市)人民政府（行政公署）", "", "根据资源特点，开发春、冬季旅游潜力，开展特色鲜明、内涵丰富的淡季主题旅游活动，推动四季宜游发展", .duty⟩
theorem rule_9fa4ed44f19b_38 (e : Evidence) :
    review check_9fa4ed44f19b_38 e = outcome check_9fa4ed44f19b_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fa4ed44f19b_38.context = .yes ∧ e.party check_9fa4ed44f19b_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fa4ed44f19b_38.action = .yes ∧ qualification check_9fa4ed44f19b_38 e = .yes :=
  review_iff check_9fa4ed44f19b_38 e
example : tests check_9fa4ed44f19b_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第三十九条（节选）　州、地区、县(市)人民政府（行政公署）应当突出地域元素、体现区域风格，加快风情县城、民俗街区、滨水空间、城市绿道、骑行公园建设，支持旅游综合体、主题功能区、中央游憩区等建设，培育特色节庆和夜游项目，开发城市休闲旅游产品。
适用语境与履行义务
-/
def check_9fa4ed44f19b_39 : Rule :=
  ⟨"州、地区、县(市)人民政府（行政公署）", "州、地区、县(市)人民政府（行政公署）", "", "突出地域元素、体现区域风格，加快风情县城、民俗街区、滨水空间、城市绿道、骑行公园建设，支持旅游综合体、主题功能区、中央游憩区等建设，培育特色节庆和夜游项目，开发城市休闲旅游产品", .duty⟩
theorem rule_9fa4ed44f19b_39 (e : Evidence) :
    review check_9fa4ed44f19b_39 e = outcome check_9fa4ed44f19b_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fa4ed44f19b_39.context = .yes ∧ e.party check_9fa4ed44f19b_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fa4ed44f19b_39.action = .yes ∧ qualification check_9fa4ed44f19b_39 e = .yes :=
  review_iff check_9fa4ed44f19b_39 e
example : tests check_9fa4ed44f19b_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第五十八条（节选）　旅游者流量可能达到核定的景区游客最大承载量时，旅游景区应当提前发布公告，并向当地人民政府报告。
适用语境与履行义务
-/
def check_9fa4ed44f19b_58 : Rule :=
  ⟨"旅游者流量可能达到核定的景区游客最大承载量时", "旅游景区", "", "提前发布公告，并向当地人民政府报告", .duty⟩
theorem rule_9fa4ed44f19b_58 (e : Evidence) :
    review check_9fa4ed44f19b_58 e = outcome check_9fa4ed44f19b_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fa4ed44f19b_58.context = .yes ∧ e.party check_9fa4ed44f19b_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fa4ed44f19b_58.action = .yes ∧ qualification check_9fa4ed44f19b_58 e = .yes :=
  review_iff check_9fa4ed44f19b_58 e
example : tests check_9fa4ed44f19b_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州民宿管理与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437
原文节选
第四条（节选）　民宿的管理与促进应当坚持生态优先、文化为根、以人为本、融合发展、规范有序的原则。
适用语境与履行义务
-/
def check_524ed0691548_4 : Rule :=
  ⟨"民宿的管理与促进", "民宿的管理与促进", "", "坚持生态优先、文化为根、以人为本、融合发展、规范有序的原则", .duty⟩
theorem rule_524ed0691548_4 (e : Evidence) :
    review check_524ed0691548_4 e = outcome check_524ed0691548_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_524ed0691548_4.context = .yes ∧ e.party check_524ed0691548_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_524ed0691548_4.action = .yes ∧ qualification check_524ed0691548_4 e = .yes :=
  review_iff check_524ed0691548_4 e
example : tests check_524ed0691548_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州民宿管理与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437
原文节选
第十二条（节选）　民宿经营者经营旅拍、汽车租赁、定制游、健康养生等项目的，应当依法取得相关经营许可。
限定方式与履行义务
-/
def check_524ed0691548_12 : Rule :=
  ⟨"民宿经营者经营旅拍、汽车租赁、定制游、健康养生等项目的", "民宿经营者经营旅拍、汽车租赁、定制游、健康养生等项目的", "依法", "取得相关经营许可", .duty⟩
theorem rule_524ed0691548_12 (e : Evidence) :
    review check_524ed0691548_12 e = outcome check_524ed0691548_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_524ed0691548_12.context = .yes ∧ e.party check_524ed0691548_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_524ed0691548_12.action = .yes ∧ qualification check_524ed0691548_12 e = .yes :=
  review_iff check_524ed0691548_12 e
example : tests check_524ed0691548_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第十四条（节选）　河道型水库的建设者、管理使用者应当按照当地人民政府下达的增殖放流计划实施放流。
适用语境与履行义务
-/
def check_44a28eeead2a_14 : Rule :=
  ⟨"河道型水库的建设者、管理使用者", "河道型水库的建设者、管理使用者", "", "按照当地人民政府下达的增殖放流计划实施放流", .duty⟩
theorem rule_44a28eeead2a_14 (e : Evidence) :
    review check_44a28eeead2a_14 e = outcome check_44a28eeead2a_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_44a28eeead2a_14.context = .yes ∧ e.party check_44a28eeead2a_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44a28eeead2a_14.action = .yes ∧ qualification check_44a28eeead2a_14 e = .yes :=
  review_iff check_44a28eeead2a_14 e
example : tests check_44a28eeead2a_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第二十七条（节选）　养殖水体的水质应当符合渔业水质标准。
适用语境与履行义务
-/
def check_44a28eeead2a_27 : Rule :=
  ⟨"养殖水体的水质", "养殖水体的水质", "", "符合渔业水质标准", .duty⟩
theorem rule_44a28eeead2a_27 (e : Evidence) :
    review check_44a28eeead2a_27 e = outcome check_44a28eeead2a_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_44a28eeead2a_27.context = .yes ∧ e.party check_44a28eeead2a_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44a28eeead2a_27.action = .yes ∧ qualification check_44a28eeead2a_27 e = .yes :=
  review_iff check_44a28eeead2a_27 e
example : tests check_44a28eeead2a_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第九条（节选）　州、地区、县（市）人民政府（行政公署）应当根据绿化事业发展，组织自然资源、城市绿化、林业和草原、水利等主管部门编制城市绿地系统规划、农村植树造林规划等专项规划，并与国土空间规划相衔接。
适用语境与履行义务
-/
def check_8b92641bdabe_9 : Rule :=
  ⟨"州、地区、县（市）人民政府（行政公署）", "州、地区、县（市）人民政府（行政公署）", "", "根据绿化事业发展，组织自然资源、城市绿化、林业和草原、水利等主管部门编制城市绿地系统规划、农村植树造林规划等专项规划，并与国土空间规划相衔接", .duty⟩
theorem rule_8b92641bdabe_9 (e : Evidence) :
    review check_8b92641bdabe_9 e = outcome check_8b92641bdabe_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b92641bdabe_9.context = .yes ∧ e.party check_8b92641bdabe_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b92641bdabe_9.action = .yes ∧ qualification check_8b92641bdabe_9 e = .yes :=
  review_iff check_8b92641bdabe_9 e
example : tests check_8b92641bdabe_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第十五条（节选）　州、地区城市绿化、林业和草原或者自然资源主管部门应当制定绿化与造林技术规程。
适用语境与履行义务
-/
def check_8b92641bdabe_15 : Rule :=
  ⟨"州、地区城市绿化、林业和草原或者自然资源主管部门", "州、地区城市绿化、林业和草原或者自然资源主管部门", "", "制定绿化与造林技术规程", .duty⟩
theorem rule_8b92641bdabe_15 (e : Evidence) :
    review check_8b92641bdabe_15 e = outcome check_8b92641bdabe_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b92641bdabe_15.context = .yes ∧ e.party check_8b92641bdabe_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b92641bdabe_15.action = .yes ∧ qualification check_8b92641bdabe_15 e = .yes :=
  review_iff check_8b92641bdabe_15 e
example : tests check_8b92641bdabe_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州野生果林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e186383341
原文节选
第四条（节选）　野生果林资源保护与利用应当坚持尊重自然、保护优先、政府主导、多方参与、统筹规划、分级推进、持续利用、共建共享、谁保护谁收益的原则。
适用语境与履行义务
-/
def check_11aac358acc0_4 : Rule :=
  ⟨"野生果林资源保护与利用", "野生果林资源保护与利用", "", "坚持尊重自然、保护优先、政府主导、多方参与、统筹规划、分级推进、持续利用、共建共享、谁保护谁收益的原则", .duty⟩
theorem rule_11aac358acc0_4 (e : Evidence) :
    review check_11aac358acc0_4 e = outcome check_11aac358acc0_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_11aac358acc0_4.context = .yes ∧ e.party check_11aac358acc0_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11aac358acc0_4.action = .yes ∧ qualification check_11aac358acc0_4 e = .yes :=
  review_iff check_11aac358acc0_4 e
example : tests check_11aac358acc0_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州野生果林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e186383341
原文节选
第九条（节选）　自治州人民政府、地区行署、县（市）人民政府水行政主管部门应当保障具备灌溉条件的野生果林生长区域的灌溉用水。
适用语境与履行义务
-/
def check_11aac358acc0_9 : Rule :=
  ⟨"自治州人民政府、地区行署、县（市）人民政府水行政主管部门", "自治州人民政府、地区行署、县（市）人民政府水行政主管部门", "", "保障具备灌溉条件的野生果林生长区域的灌溉用水", .duty⟩
theorem rule_11aac358acc0_9 (e : Evidence) :
    review check_11aac358acc0_9 e = outcome check_11aac358acc0_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_11aac358acc0_9.context = .yes ∧ e.party check_11aac358acc0_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11aac358acc0_9.action = .yes ∧ qualification check_11aac358acc0_9 e = .yes :=
  review_iff check_11aac358acc0_9 e
example : tests check_11aac358acc0_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州野生果林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e186383341
原文节选
第十九条（节选）　从事野生果林人工培育、驯化的单位和个人培育的新品种或者产品，符合法定条件的，可以通过市场化运营获取收益。
适用语境与选择办理
-/
def check_11aac358acc0_19 : Rule :=
  ⟨"从事野生果林人工培育、驯化的单位和个人培育的新品种或者产品，符合法定条件的", "从事野生果林人工培育、驯化的单位和个人培育的新品种或者产品，符合法定条件的", "", "通过市场化运营获取收益", .choice⟩
theorem rule_11aac358acc0_19 (e : Evidence) :
    review check_11aac358acc0_19 e = outcome check_11aac358acc0_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_11aac358acc0_19.context = .yes ∧ e.party check_11aac358acc0_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11aac358acc0_19.action = .yes ∧ qualification check_11aac358acc0_19 e = .yes :=
  review_iff check_11aac358acc0_19 e
example : tests check_11aac358acc0_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《伊犁哈萨克自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb94c151743b
原文节选
第八条（节选）　在饮用水水源一级保护区实行封闭式管理，禁止一切与水源建设和保护无关的活动。
适用语境与禁止行为
-/
def check_89277aa35227_8 : Rule :=
  ⟨"在饮用水水源一级保护区实行封闭式管理", "在饮用水水源一级保护区实行封闭式管理", "", "一切与水源建设和保护无关的活动", .ban⟩
theorem rule_89277aa35227_8 (e : Evidence) :
    review check_89277aa35227_8 e = outcome check_89277aa35227_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_89277aa35227_8.context = .yes ∧ e.party check_89277aa35227_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89277aa35227_8.action = .yes ∧ qualification check_89277aa35227_8 e = .yes :=
  review_iff check_89277aa35227_8 e
example : tests check_89277aa35227_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《伊犁哈萨克自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb94c151743b
原文节选
第十一条（节选）　利用地下水作为饮用水水源的，应当遵守国家和自治区有关地下水保护和开采的规定，防止水体污染、水源枯竭和地面沉降、地面塌陷等地质灾害的发生。
适用语境与履行义务
-/
def check_89277aa35227_11 : Rule :=
  ⟨"利用地下水作为饮用水水源的", "利用地下水作为饮用水水源的", "", "遵守国家和自治区有关地下水保护和开采的规定，防止水体污染、水源枯竭和地面沉降、地面塌陷等地质灾害的发生", .duty⟩
theorem rule_89277aa35227_11 (e : Evidence) :
    review check_89277aa35227_11 e = outcome check_89277aa35227_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_89277aa35227_11.context = .yes ∧ e.party check_89277aa35227_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89277aa35227_11.action = .yes ∧ qualification check_89277aa35227_11 e = .yes :=
  review_iff check_89277aa35227_11 e
example : tests check_89277aa35227_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁哈萨克自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb94c151743b
原文节选
第十五条（节选）　县级以上人民政府应当建立健全饮用水水源水质监测、监测信息分析和信息公开制度，完善监测信息系统和共享机制，定期向社会公开饮用水安全状况信息。
适用语境与履行义务
-/
def check_89277aa35227_15 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立健全饮用水水源水质监测、监测信息分析和信息公开制度，完善监测信息系统和共享机制，定期向社会公开饮用水安全状况信息", .duty⟩
theorem rule_89277aa35227_15 (e : Evidence) :
    review check_89277aa35227_15 e = outcome check_89277aa35227_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_89277aa35227_15.context = .yes ∧ e.party check_89277aa35227_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89277aa35227_15.action = .yes ∧ qualification check_89277aa35227_15 e = .yes :=
  review_iff check_89277aa35227_15 e
example : tests check_89277aa35227_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第三条（节选）　河谷生态环境保护应当坚持保护优先、预防为主、科学规划、永续利用、严格管理、公众参与、协调发展的原则。
适用语境与履行义务
-/
def check_b9019dab9155_3 : Rule :=
  ⟨"河谷生态环境保护", "河谷生态环境保护", "", "坚持保护优先、预防为主、科学规划、永续利用、严格管理、公众参与、协调发展的原则", .duty⟩
theorem rule_b9019dab9155_3 (e : Evidence) :
    review check_b9019dab9155_3 e = outcome check_b9019dab9155_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9019dab9155_3.context = .yes ∧ e.party check_b9019dab9155_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9019dab9155_3.action = .yes ∧ qualification check_b9019dab9155_3 e = .yes :=
  review_iff check_b9019dab9155_3 e
example : tests check_b9019dab9155_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第六条（节选）　自治州、河谷内县（市）人民政府及兵团四师（可克达拉市人民政府）生态环境保护部门应当建立健全生态环境质量公告制度，及时发布辖区内的环境质量、重点污染源监测、重大环境事件及其他重大环境信息。
适用语境与履行义务
-/
def check_b9019dab9155_6 : Rule :=
  ⟨"自治州、河谷内县（市）人民政府及兵团四师（可克达拉市人民政府）生态环境保护部门", "自治州、河谷内县（市）人民政府及兵团四师（可克达拉市人民政府）生态环境保护部门", "", "建立健全生态环境质量公告制度，及时发布辖区内的环境质量、重点污染源监测、重大环境事件及其他重大环境信息", .duty⟩
theorem rule_b9019dab9155_6 (e : Evidence) :
    review check_b9019dab9155_6 e = outcome check_b9019dab9155_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9019dab9155_6.context = .yes ∧ e.party check_b9019dab9155_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9019dab9155_6.action = .yes ∧ qualification check_b9019dab9155_6 e = .yes :=
  review_iff check_b9019dab9155_6 e
example : tests check_b9019dab9155_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第十六条（节选）　自治州生态环境监测机构及河谷内各县（市）人民政府有关部门应当定期组织河流断面水质监测，编制水环境质量报告，建立水质监测档案，定期向本级人民政府报告水质监测结果，并依法向社会公布。
适用语境与履行义务
-/
def check_b9019dab9155_16 : Rule :=
  ⟨"自治州生态环境监测机构及河谷内各县（市）人民政府有关部门", "自治州生态环境监测机构及河谷内各县（市）人民政府有关部门", "", "定期组织河流断面水质监测，编制水环境质量报告，建立水质监测档案，定期向本级人民政府报告水质监测结果，并依法向社会公布", .duty⟩
theorem rule_b9019dab9155_16 (e : Evidence) :
    review check_b9019dab9155_16 e = outcome check_b9019dab9155_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9019dab9155_16.context = .yes ∧ e.party check_b9019dab9155_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9019dab9155_16.action = .yes ∧ qualification check_b9019dab9155_16 e = .yes :=
  review_iff check_b9019dab9155_16 e
example : tests check_b9019dab9155_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第二十八条（节选）　河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）应当采取有利于农牧业生态保护的政策和措施，加快农牧业生产方式转变，发展生态农牧业，促进农牧业生产可持续发展。
适用语境与履行义务
-/
def check_b9019dab9155_28 : Rule :=
  ⟨"河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）", "河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）", "", "采取有利于农牧业生态保护的政策和措施，加快农牧业生产方式转变，发展生态农牧业，促进农牧业生产可持续发展", .duty⟩
theorem rule_b9019dab9155_28 (e : Evidence) :
    review check_b9019dab9155_28 e = outcome check_b9019dab9155_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9019dab9155_28.context = .yes ∧ e.party check_b9019dab9155_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9019dab9155_28.action = .yes ∧ qualification check_b9019dab9155_28 e = .yes :=
  review_iff check_b9019dab9155_28 e
example : tests check_b9019dab9155_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第三十二条（节选）　在伊犁河两岸从事农作物和经济作物种植等生产活动，应当采取水土保持措施。
适用语境与履行义务
-/
def check_b9019dab9155_32 : Rule :=
  ⟨"在伊犁河两岸从事农作物和经济作物种植等生产活动", "在伊犁河两岸从事农作物和经济作物种植等生产活动", "", "采取水土保持措施", .duty⟩
theorem rule_b9019dab9155_32 (e : Evidence) :
    review check_b9019dab9155_32 e = outcome check_b9019dab9155_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9019dab9155_32.context = .yes ∧ e.party check_b9019dab9155_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9019dab9155_32.action = .yes ∧ qualification check_b9019dab9155_32 e = .yes :=
  review_iff check_b9019dab9155_32 e
example : tests check_b9019dab9155_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第三十四条（节选）　河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）应当根据河谷生态环境保护总体规划，结合环境承载能力和资源分布，编制河谷工业中长期发展规划，发展绿色新型工业。
适用语境与履行义务
-/
def check_b9019dab9155_34 : Rule :=
  ⟨"河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）", "河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）", "", "根据河谷生态环境保护总体规划，结合环境承载能力和资源分布，编制河谷工业中长期发展规划，发展绿色新型工业", .duty⟩
theorem rule_b9019dab9155_34 (e : Evidence) :
    review check_b9019dab9155_34 e = outcome check_b9019dab9155_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9019dab9155_34.context = .yes ∧ e.party check_b9019dab9155_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9019dab9155_34.action = .yes ∧ qualification check_b9019dab9155_34 e = .yes :=
  review_iff check_b9019dab9155_34 e
example : tests check_b9019dab9155_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第三十五条（节选）　河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）应当按照国家产业结构调整指导目录和河谷工业中长期发展规划，引进符合生态要求的项目。
适用语境与履行义务
-/
def check_b9019dab9155_35 : Rule :=
  ⟨"河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）", "河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）", "", "按照国家产业结构调整指导目录和河谷工业中长期发展规划，引进符合生态要求的项目", .duty⟩
theorem rule_b9019dab9155_35 (e : Evidence) :
    review check_b9019dab9155_35 e = outcome check_b9019dab9155_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9019dab9155_35.context = .yes ∧ e.party check_b9019dab9155_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9019dab9155_35.action = .yes ∧ qualification check_b9019dab9155_35 e = .yes :=
  review_iff check_b9019dab9155_35 e
example : tests check_b9019dab9155_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第四十四条（节选）　河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）应当帮助和指导伊犁河沿岸的乡镇（连队）、村庄、居民集中区建设符合相关标准的生活垃圾分类收集、集中转运、无害化处置设施和污水处理设施。
适用语境与履行义务
-/
def check_b9019dab9155_44 : Rule :=
  ⟨"河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）", "河谷内县（市）人民政府、兵团四师（可克达拉市人民政府）", "", "帮助和指导伊犁河沿岸的乡镇（连队）、村庄、居民集中区建设符合相关标准的生活垃圾分类收集、集中转运、无害化处置设施和污水处理设施", .duty⟩
theorem rule_b9019dab9155_44 (e : Evidence) :
    review check_b9019dab9155_44 e = outcome check_b9019dab9155_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9019dab9155_44.context = .yes ∧ e.party check_b9019dab9155_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9019dab9155_44.action = .yes ∧ qualification check_b9019dab9155_44 e = .yes :=
  review_iff check_b9019dab9155_44 e
example : tests check_b9019dab9155_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第五十一条（节选）　河谷内的水利水电开发建设项目应当维持河流的生态流量和湖泊、水库以及地下水体的生态水位，保障基本生态用水，维持水体生态功能。
适用语境与履行义务
-/
def check_b9019dab9155_51 : Rule :=
  ⟨"河谷内的水利水电开发建设项目", "河谷内的水利水电开发建设项目", "", "维持河流的生态流量和湖泊、水库以及地下水体的生态水位，保障基本生态用水，维持水体生态功能", .duty⟩
theorem rule_b9019dab9155_51 (e : Evidence) :
    review check_b9019dab9155_51 e = outcome check_b9019dab9155_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9019dab9155_51.context = .yes ∧ e.party check_b9019dab9155_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9019dab9155_51.action = .yes ∧ qualification check_b9019dab9155_51 e = .yes :=
  review_iff check_b9019dab9155_51 e
example : tests check_b9019dab9155_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
