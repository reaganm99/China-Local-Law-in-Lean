import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184172cb17335c7
原文节选
第十条（节选）　献血者完成献血后，血站应当按照规定及时向献血者颁发全国统一的无偿献血证书。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_470db5baf8b0_10 : Rule :=
  ⟨"献血者完成献血后，血站", "本分句依上下文确定的适用主体", "", "按照规定及时向献血者颁发全国统一的无偿献血证书", .duty⟩
theorem rule_470db5baf8b0_10 (e : Evidence) :
    review check_470db5baf8b0_10 e = outcome check_470db5baf8b0_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_470db5baf8b0_10.context = .yes ∧ e.party check_470db5baf8b0_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_470db5baf8b0_10.action = .yes ∧ qualification check_470db5baf8b0_10 e = .yes :=
  review_iff check_470db5baf8b0_10 e
example : tests check_470db5baf8b0_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第三十九条（节选）　技术调查官对涉案信息负有保密义务，与案件有利害关系的，应当回避。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ac3a896e93af_39 : Rule :=
  ⟨"技术调查官对涉案信息负有保密义务，与案件有利害关系的，", "本分句依上下文确定的适用主体", "", "回避", .duty⟩
theorem rule_ac3a896e93af_39 (e : Evidence) :
    review check_ac3a896e93af_39 e = outcome check_ac3a896e93af_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac3a896e93af_39.context = .yes ∧ e.party check_ac3a896e93af_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac3a896e93af_39.action = .yes ∧ qualification check_ac3a896e93af_39 e = .yes :=
  review_iff check_ac3a896e93af_39 e
example : tests check_ac3a896e93af_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第十三条（节选）　对尚未列入国家规定管制的、具有成瘾性的物质，省级公安机关应当会同卫生健康、药品监督管理等部门组织专家进行风险评估；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d544f69c1a05_13 : Rule :=
  ⟨"对尚未列入国家规定管制的、具有成瘾性的物质", "省级公安机关", "", "会同卫生健康、药品监督管理等部门组织专家进行风险评估", .duty⟩
theorem rule_d544f69c1a05_13 (e : Evidence) :
    review check_d544f69c1a05_13 e = outcome check_d544f69c1a05_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_d544f69c1a05_13.context = .yes ∧ e.party check_d544f69c1a05_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d544f69c1a05_13.action = .yes ∧ qualification check_d544f69c1a05_13 e = .yes :=
  review_iff check_d544f69c1a05_13 e
example : tests check_d544f69c1a05_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第三十六条（节选）　省人民政府应当统筹规划本省科学技术研究开发机构布局，优化科技资源配置，建立和完善科学技术研究开发体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_513a1b55672b_36 : Rule :=
  ⟨"省人民政府", "省人民政府", "", "统筹规划本省科学技术研究开发机构布局，优化科技资源配置，建立和完善科学技术研究开发体系", .duty⟩
theorem rule_513a1b55672b_36 (e : Evidence) :
    review check_513a1b55672b_36 e = outcome check_513a1b55672b_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_513a1b55672b_36.context = .yes ∧ e.party check_513a1b55672b_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_513a1b55672b_36.action = .yes ∧ qualification check_513a1b55672b_36 e = .yes :=
  review_iff check_513a1b55672b_36 e
example : tests check_513a1b55672b_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第十五条（节选）　正常储存年限内的粮食，在销售出库前应当由粮食储存企业自行或者委托粮食质量安全检验机构进行质量安全检验；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_48e77c1b2f4f_15 : Rule :=
  ⟨"正常储存年限内的粮食，在销售出库前", "本分句依上下文确定的适用主体", "", "由粮食储存企业自行或者委托粮食质量安全检验机构进行质量安全检验", .duty⟩
theorem rule_48e77c1b2f4f_15 (e : Evidence) :
    review check_48e77c1b2f4f_15 e = outcome check_48e77c1b2f4f_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_48e77c1b2f4f_15.context = .yes ∧ e.party check_48e77c1b2f4f_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48e77c1b2f4f_15.action = .yes ∧ qualification check_48e77c1b2f4f_15 e = .yes :=
  review_iff check_48e77c1b2f4f_15 e
example : tests check_48e77c1b2f4f_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第四条（节选）　县级以上宣传、社会工作、发展和改革、教育、公安、民政、财政、自然资源、交通运输、卫生健康、应急管理等有关部门以及工会、共产主义青年团、妇女联合会等人民团体和有关社会组织应当在各自职责范围内，支持红十字会依法开展工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bdbe34b4f9a2_4 : Rule :=
  ⟨"县级以上宣传、社会工作、发展和改革、教育、公安、民政、财政、自然资源、交通运输、卫生健康、应急管理等有关部门以及工会、共产主义青年团、妇女联合会等人民团体和有关社会组织", "县级以上宣传、社会工作、发展和改革、教育、公安、民政、财政、自然资源、交通运输、卫生健康、应急管理等有关部门以及工会、共产主义青年团、妇女联合会等人民团体和有关社会组织", "", "在各自职责范围内，支持红十字会依法开展工作", .duty⟩
theorem rule_bdbe34b4f9a2_4 (e : Evidence) :
    review check_bdbe34b4f9a2_4 e = outcome check_bdbe34b4f9a2_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_bdbe34b4f9a2_4.context = .yes ∧ e.party check_bdbe34b4f9a2_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bdbe34b4f9a2_4.action = .yes ∧ qualification check_bdbe34b4f9a2_4 e = .yes :=
  review_iff check_bdbe34b4f9a2_4 e
example : tests check_bdbe34b4f9a2_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第十八条（节选）　建设工程选址，应当尽可能避开不可移动红色资源；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_72d025b3457e_18 : Rule :=
  ⟨"建设工程选址，", "本分句依上下文确定的适用主体", "", "尽可能避开不可移动红色资源", .duty⟩
theorem rule_72d025b3457e_18 (e : Evidence) :
    review check_72d025b3457e_18 e = outcome check_72d025b3457e_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_72d025b3457e_18.context = .yes ∧ e.party check_72d025b3457e_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72d025b3457e_18.action = .yes ∧ qualification check_72d025b3457e_18 e = .yes :=
  review_iff check_72d025b3457e_18 e
example : tests check_72d025b3457e_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第三十条（节选）　收藏研究单位应当尊重捐赠人或者出借人意愿，对捐赠或者出借的物品妥善收藏、保管和展示。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_72d025b3457e_30 : Rule :=
  ⟨"收藏研究单位", "收藏研究单位", "", "尊重捐赠人或者出借人意愿，对捐赠或者出借的物品妥善收藏、保管和展示", .duty⟩
theorem rule_72d025b3457e_30 (e : Evidence) :
    review check_72d025b3457e_30 e = outcome check_72d025b3457e_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_72d025b3457e_30.context = .yes ∧ e.party check_72d025b3457e_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72d025b3457e_30.action = .yes ∧ qualification check_72d025b3457e_30 e = .yes :=
  review_iff check_72d025b3457e_30 e
example : tests check_72d025b3457e_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第九条（节选）　农村绿化规划，应以绿化宜林荒山、荒地、营造农田防护林、牧场防护林，绿化村旁、宅旁、路旁、水旁及其它可以植树、种花、种草的空隙地，以及低质低产林、灌丛地改造等为主，并将植树造林与当地农民兴林致富相结合。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7d0bac280339_9 : Rule :=
  ⟨"农村绿化规划，应以绿化宜林荒山、荒地、营造农田防护林、牧场防护林，绿化村旁、宅旁、路旁、水旁及其它", "本分句依上下文确定的适用主体", "", "植树、种花、种草的空隙地，以及低质低产林、灌丛地改造等为主，并将植树造林与当地农民兴林致富相结合", .choice⟩
theorem rule_7d0bac280339_9 (e : Evidence) :
    review check_7d0bac280339_9 e = outcome check_7d0bac280339_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d0bac280339_9.context = .yes ∧ e.party check_7d0bac280339_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d0bac280339_9.action = .yes ∧ qualification check_7d0bac280339_9 e = .yes :=
  review_iff check_7d0bac280339_9 e
example : tests check_7d0bac280339_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文节选
第十条（节选）　学校与企业开展合作，应当平等协商，签订合作协议，明确合作的目标任务、内容形式、权利义务、合作期限、违约责任等事项。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0cf2fb8e93ea_10 : Rule :=
  ⟨"学校与企业开展合作，", "本分句依上下文确定的适用主体", "", "平等协商，签订合作协议，明确合作的目标任务、内容形式、权利义务、合作期限、违约责任等事项", .duty⟩
theorem rule_0cf2fb8e93ea_10 (e : Evidence) :
    review check_0cf2fb8e93ea_10 e = outcome check_0cf2fb8e93ea_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_0cf2fb8e93ea_10.context = .yes ∧ e.party check_0cf2fb8e93ea_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0cf2fb8e93ea_10.action = .yes ∧ qualification check_0cf2fb8e93ea_10 e = .yes :=
  review_iff check_0cf2fb8e93ea_10 e
example : tests check_0cf2fb8e93ea_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
原文节选
第十二条（节选）　普通中学应当因地制宜地开设职业教育课程，或者根据实际需要采取多种形式实施职业教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_828c7e744b38_12 : Rule :=
  ⟨"普通中学", "本分句依上下文确定的适用主体", "", "因地制宜地开设职业教育课程，或者根据实际需要采取多种形式实施职业教育", .duty⟩
theorem rule_828c7e744b38_12 (e : Evidence) :
    review check_828c7e744b38_12 e = outcome check_828c7e744b38_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_828c7e744b38_12.context = .yes ∧ e.party check_828c7e744b38_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_828c7e744b38_12.action = .yes ∧ qualification check_828c7e744b38_12 e = .yes :=
  review_iff check_828c7e744b38_12 e
example : tests check_828c7e744b38_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省肉牛种业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975ddc64ae02b1
原文节选
第十一条（节选）　县级以上畜牧兽医技术推广机构应当定期对其进行检查指导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e6a6128832ef_11 : Rule :=
  ⟨"县级以上畜牧兽医技术推广机构", "县级以上畜牧兽医技术推广机构", "定期", "对其进行检查指导", .duty⟩
theorem rule_e6a6128832ef_11 (e : Evidence) :
    review check_e6a6128832ef_11 e = outcome check_e6a6128832ef_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6a6128832ef_11.context = .yes ∧ e.party check_e6a6128832ef_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6a6128832ef_11.action = .yes ∧ qualification check_e6a6128832ef_11 e = .yes :=
  review_iff check_e6a6128832ef_11 e
example : tests check_e6a6128832ef_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第三十七条（节选）　疾病预防控制机构应当为其提供医学指导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5bf8b144e547_37 : Rule :=
  ⟨"疾病预防控制机构", "疾病预防控制机构", "", "为其提供医学指导", .duty⟩
theorem rule_5bf8b144e547_37 (e : Evidence) :
    review check_5bf8b144e547_37 e = outcome check_5bf8b144e547_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_5bf8b144e547_37.context = .yes ∧ e.party check_5bf8b144e547_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5bf8b144e547_37.action = .yes ∧ qualification check_5bf8b144e547_37 e = .yes :=
  review_iff check_5bf8b144e547_37 e
example : tests check_5bf8b144e547_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第三十八条（节选）　集体所有的草原、依法确定给集体经济组织使用的国家所有的草原，可以由所有权人或使用权人依法发包。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85509be71e2d_38 : Rule :=
  ⟨"集体所有的草原、依法确定给集体经济组织使用的国家所有的草原，", "本分句依上下文确定的适用主体", "", "由所有权人或使用权人依法发包", .choice⟩
theorem rule_85509be71e2d_38 (e : Evidence) :
    review check_85509be71e2d_38 e = outcome check_85509be71e2d_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_85509be71e2d_38.context = .yes ∧ e.party check_85509be71e2d_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85509be71e2d_38.action = .yes ∧ qualification check_85509be71e2d_38 e = .yes :=
  review_iff check_85509be71e2d_38 e
example : tests check_85509be71e2d_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第三条（节选）　药品管理应当以人民健康为中心，遵循风险管理、全程管控、社会共治的原则，建立科学、严格的监督管理制度，全面提升药品质量，保障药品的安全、有效、可及。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ec210b2fe84_3 : Rule :=
  ⟨"药品管理", "药品管理", "", "以人民健康为中心，遵循风险管理、全程管控、社会共治的原则，建立科学、严格的监督管理制度，全面提升药品质量，保障药品的安全、有效、可及", .duty⟩
theorem rule_2ec210b2fe84_3 (e : Evidence) :
    review check_2ec210b2fe84_3 e = outcome check_2ec210b2fe84_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ec210b2fe84_3.context = .yes ∧ e.party check_2ec210b2fe84_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ec210b2fe84_3.action = .yes ∧ qualification check_2ec210b2fe84_3 e = .yes :=
  review_iff check_2ec210b2fe84_3 e
example : tests check_2ec210b2fe84_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第八条（节选）　从事药品生产活动，应当依法取得药品生产许可证，遵守药品生产质量管理规范，建立健全药品生产质量管理体系，保证药品生产全过程持续符合法定要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ec210b2fe84_8 : Rule :=
  ⟨"从事药品生产活动，", "本分句依上下文确定的适用主体", "依法", "取得药品生产许可证，遵守药品生产质量管理规范，建立健全药品生产质量管理体系，保证药品生产全过程持续符合法定要求", .duty⟩
theorem rule_2ec210b2fe84_8 (e : Evidence) :
    review check_2ec210b2fe84_8 e = outcome check_2ec210b2fe84_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ec210b2fe84_8.context = .yes ∧ e.party check_2ec210b2fe84_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ec210b2fe84_8.action = .yes ∧ qualification check_2ec210b2fe84_8 e = .yes :=
  review_iff check_2ec210b2fe84_8 e
example : tests check_2ec210b2fe84_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第十二条（节选）　从事药品经营活动，应当依法取得药品经营许可证，遵守药品经营质量管理规范，建立健全药品经营质量管理体系，保证药品经营全过程持续符合法定要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ec210b2fe84_12 : Rule :=
  ⟨"从事药品经营活动，", "本分句依上下文确定的适用主体", "依法", "取得药品经营许可证，遵守药品经营质量管理规范，建立健全药品经营质量管理体系，保证药品经营全过程持续符合法定要求", .duty⟩
theorem rule_2ec210b2fe84_12 (e : Evidence) :
    review check_2ec210b2fe84_12 e = outcome check_2ec210b2fe84_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ec210b2fe84_12.context = .yes ∧ e.party check_2ec210b2fe84_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ec210b2fe84_12.action = .yes ∧ qualification check_2ec210b2fe84_12 e = .yes :=
  review_iff check_2ec210b2fe84_12 e
example : tests check_2ec210b2fe84_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第二十二条（节选）　医疗机构设置药房或者药柜，应当符合有关药品购进、验收、保管、储存的规定，制定和执行药品保管、储存制度，保证药品质量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ec210b2fe84_22 : Rule :=
  ⟨"医疗机构设置药房或者药柜，", "本分句依上下文确定的适用主体", "", "符合有关药品购进、验收、保管、储存的规定，制定和执行药品保管、储存制度，保证药品质量", .duty⟩
theorem rule_2ec210b2fe84_22 (e : Evidence) :
    review check_2ec210b2fe84_22 e = outcome check_2ec210b2fe84_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ec210b2fe84_22.context = .yes ∧ e.party check_2ec210b2fe84_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ec210b2fe84_22.action = .yes ∧ qualification check_2ec210b2fe84_22 e = .yes :=
  review_iff check_2ec210b2fe84_22 e
example : tests check_2ec210b2fe84_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第二十四条（节选）　医疗机构、医务人员不得以任何方式限制。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ec210b2fe84_24 : Rule :=
  ⟨"医疗机构、医务人员", "医疗机构、医务人员", "", "以任何方式限制", .ban⟩
theorem rule_2ec210b2fe84_24 (e : Evidence) :
    review check_2ec210b2fe84_24 e = outcome check_2ec210b2fe84_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ec210b2fe84_24.context = .yes ∧ e.party check_2ec210b2fe84_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ec210b2fe84_24.action = .yes ∧ qualification check_2ec210b2fe84_24 e = .yes :=
  review_iff check_2ec210b2fe84_24 e
example : tests check_2ec210b2fe84_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175a85bbf4ead
原文节选
第八条（节选）　发现国家机关、企业事业单位和其他组织有财务造假等违法行为，损害国家利益、社会公众利益的，应当及时向财政部门、有关部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1dc403572e10_8 : Rule :=
  ⟨"发现国家机关、企业事业单位和其他组织有财务造假等违法行为，损害国家利益、社会公众利益的，", "本分句依上下文确定的适用主体", "及时", "向财政部门、有关部门报告", .duty⟩
theorem rule_1dc403572e10_8 (e : Evidence) :
    review check_1dc403572e10_8 e = outcome check_1dc403572e10_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_1dc403572e10_8.context = .yes ∧ e.party check_1dc403572e10_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1dc403572e10_8.action = .yes ∧ qualification check_1dc403572e10_8 e = .yes :=
  review_iff check_1dc403572e10_8 e
example : tests check_1dc403572e10_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第六条（节选）　省环境保护行政主管部门可以委托所属的辐射环境监督管理机构负责辐射环境监督管理的具体工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_480a04fad682_6 : Rule :=
  ⟨"省环境保护行政主管部门", "省环境保护行政主管部门", "", "委托所属的辐射环境监督管理机构负责辐射环境监督管理的具体工作", .choice⟩
theorem rule_480a04fad682_6 (e : Evidence) :
    review check_480a04fad682_6 e = outcome check_480a04fad682_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_480a04fad682_6.context = .yes ∧ e.party check_480a04fad682_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_480a04fad682_6.action = .yes ∧ qualification check_480a04fad682_6 e = .yes :=
  review_iff check_480a04fad682_6 e
example : tests check_480a04fad682_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第十二条（节选）　与辐射项目配套建设的辐射防护设施，必须与主体工程同时设计、同时施工、同时投入使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_480a04fad682_12 : Rule :=
  ⟨"与辐射项目配套建设的辐射防护设施，", "本分句依上下文确定的适用主体", "", "与主体工程同时设计、同时施工、同时投入使用", .duty⟩
theorem rule_480a04fad682_12 (e : Evidence) :
    review check_480a04fad682_12 e = outcome check_480a04fad682_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_480a04fad682_12.context = .yes ∧ e.party check_480a04fad682_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_480a04fad682_12.action = .yes ∧ qualification check_480a04fad682_12 e = .yes :=
  review_iff check_480a04fad682_12 e
example : tests check_480a04fad682_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第十六条（节选）　流动使用放射源或者含有放射源的射线装置的，应当事先到使用地的环境保护行政主管部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_480a04fad682_16 : Rule :=
  ⟨"流动使用放射源或者含有放射源的射线装置的，", "本分句依上下文确定的适用主体", "事先", "到使用地的环境保护行政主管部门备案", .duty⟩
theorem rule_480a04fad682_16 (e : Evidence) :
    review check_480a04fad682_16 e = outcome check_480a04fad682_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_480a04fad682_16.context = .yes ∧ e.party check_480a04fad682_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_480a04fad682_16.action = .yes ∧ qualification check_480a04fad682_16 e = .yes :=
  review_iff check_480a04fad682_16 e
example : tests check_480a04fad682_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第十七条（节选）　许可证颁发机关应当将有关情况通告其所在地县级以上人民政府环境保护行政主管部门、公安或者卫生部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_480a04fad682_17 : Rule :=
  ⟨"许可证颁发机关", "许可证颁发机关", "", "将有关情况通告其所在地县级以上人民政府环境保护行政主管部门、公安或者卫生部门", .duty⟩
theorem rule_480a04fad682_17 (e : Evidence) :
    review check_480a04fad682_17 e = outcome check_480a04fad682_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_480a04fad682_17.context = .yes ∧ e.party check_480a04fad682_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_480a04fad682_17.action = .yes ∧ qualification check_480a04fad682_17 e = .yes :=
  review_iff check_480a04fad682_17 e
example : tests check_480a04fad682_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第二十五条（节选）　对超出国家规定标准的，不得入炉冶炼，并立即向县级以上人民政府环境保护行政主管部门报告。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_480a04fad682_25 : Rule :=
  ⟨"对超出国家规定标准的，", "本分句依上下文确定的适用主体", "", "入炉冶炼，并立即向县级以上人民政府环境保护行政主管部门报告", .ban⟩
theorem rule_480a04fad682_25 (e : Evidence) :
    review check_480a04fad682_25 e = outcome check_480a04fad682_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_480a04fad682_25.context = .yes ∧ e.party check_480a04fad682_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_480a04fad682_25.action = .yes ∧ qualification check_480a04fad682_25 e = .yes :=
  review_iff check_480a04fad682_25 e
example : tests check_480a04fad682_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第三十三条（节选）　当地有关部门接到事故报告后，应当立即向本级人民政府和省环境保护行政主管部门、公安、卫生部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_480a04fad682_33 : Rule :=
  ⟨"当地有关部门接到事故报告后，", "本分句依上下文确定的适用主体", "立即", "向本级人民政府和省环境保护行政主管部门、公安、卫生部门报告", .duty⟩
theorem rule_480a04fad682_33 (e : Evidence) :
    review check_480a04fad682_33 e = outcome check_480a04fad682_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_480a04fad682_33.context = .yes ∧ e.party check_480a04fad682_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_480a04fad682_33.action = .yes ∧ qualification check_480a04fad682_33 e = .yes :=
  review_iff check_480a04fad682_33 e
example : tests check_480a04fad682_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第三十四条（节选）　省环境保护行政主管部门应当将事故处理结果报省人民政府，并按照有关规定报国务院环境保护行政主管部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_480a04fad682_34 : Rule :=
  ⟨"省环境保护行政主管部门", "省环境保护行政主管部门", "", "将事故处理结果报省人民政府，并按照有关规定报国务院环境保护行政主管部门", .duty⟩
theorem rule_480a04fad682_34 (e : Evidence) :
    review check_480a04fad682_34 e = outcome check_480a04fad682_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_480a04fad682_34.context = .yes ∧ e.party check_480a04fad682_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_480a04fad682_34.action = .yes ∧ qualification check_480a04fad682_34 e = .yes :=
  review_iff check_480a04fad682_34 e
example : tests check_480a04fad682_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
原文节选
第五条（节选）　边境地区乡镇人民政府、街道办事处，村（居）民委员会以及企事业单位应当配合有关部门开展边境管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_002ece5ef011_5 : Rule :=
  ⟨"边境地区乡镇人民政府、街道办事处", "村（居）民委员会以及企事业单位", "", "配合有关部门开展边境管理工作", .duty⟩
theorem rule_002ece5ef011_5 (e : Evidence) :
    review check_002ece5ef011_5 e = outcome check_002ece5ef011_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_002ece5ef011_5.context = .yes ∧ e.party check_002ece5ef011_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_002ece5ef011_5.action = .yes ∧ qualification check_002ece5ef011_5 e = .yes :=
  review_iff check_002ece5ef011_5 e
example : tests check_002ece5ef011_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第七条（节选）　通信主管部门、县级以上人民政府有关部门、电信业务经营者、新闻媒体等应当通过多种形式，向社会公众宣传、普及通信设施建设与保护的法律、法规和通信设施安全、电磁辐射等方面的知识，增强社会公众对通信设施的保护意识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9868d94c22d_7 : Rule :=
  ⟨"通信主管部门、县级以上人民政府有关部门、电信业务经营者、新闻媒体等", "本分句依上下文确定的适用主体", "", "通过多种形式，向社会公众宣传、普及通信设施建设与保护的法律、法规和通信设施安全、电磁辐射等方面的知识，增强社会公众对通信设施的保护意识", .duty⟩
theorem rule_f9868d94c22d_7 (e : Evidence) :
    review check_f9868d94c22d_7 e = outcome check_f9868d94c22d_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9868d94c22d_7.context = .yes ∧ e.party check_f9868d94c22d_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9868d94c22d_7.action = .yes ∧ qualification check_f9868d94c22d_7 e = .yes :=
  review_iff check_f9868d94c22d_7 e
example : tests check_f9868d94c22d_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第八条（节选）　对危害通信设施安全的行为，可以向公安机关或者通信主管部门报案或者举报。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9868d94c22d_8 : Rule :=
  ⟨"对危害通信设施安全的行为，", "本分句依上下文确定的适用主体", "", "向公安机关或者通信主管部门报案或者举报", .choice⟩
theorem rule_f9868d94c22d_8 (e : Evidence) :
    review check_f9868d94c22d_8 e = outcome check_f9868d94c22d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9868d94c22d_8.context = .yes ∧ e.party check_f9868d94c22d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9868d94c22d_8.action = .yes ∧ qualification check_f9868d94c22d_8 e = .yes :=
  review_iff check_f9868d94c22d_8 e
example : tests check_f9868d94c22d_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第九条（节选）　通信设施建设应当坚持统一规划、合理布局、资源共享，执行国家通信工程建设强制性标准，符合安全生产、环境保护等要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9868d94c22d_9 : Rule :=
  ⟨"通信设施建设", "通信设施建设", "", "坚持统一规划、合理布局、资源共享，执行国家通信工程建设强制性标准，符合安全生产、环境保护等要求", .duty⟩
theorem rule_f9868d94c22d_9 (e : Evidence) :
    review check_f9868d94c22d_9 e = outcome check_f9868d94c22d_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9868d94c22d_9.context = .yes ∧ e.party check_f9868d94c22d_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9868d94c22d_9.action = .yes ∧ qualification check_f9868d94c22d_9 e = .yes :=
  review_iff check_f9868d94c22d_9 e
example : tests check_f9868d94c22d_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第十四条（节选）　普通货运经营者不得承运夹带国家规定的危险物品的货物。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_116a26f32e0c_14 : Rule :=
  ⟨"普通货运经营者", "普通货运经营者", "", "承运夹带国家规定的危险物品的货物", .ban⟩
theorem rule_116a26f32e0c_14 (e : Evidence) :
    review check_116a26f32e0c_14 e = outcome check_116a26f32e0c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_116a26f32e0c_14.context = .yes ∧ e.party check_116a26f32e0c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_116a26f32e0c_14.action = .yes ∧ qualification check_116a26f32e0c_14 e = .yes :=
  review_iff check_116a26f32e0c_14 e
example : tests check_116a26f32e0c_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第三十六条（节选）　县级以上人民政府及邮政管理部门应当加快培育数字快递新业态和新模式，支持经营快递业务的企业在快件收寄、分拣、运输、投递等环节应用数字化技术，促进快递业数字化发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_efd5e265efff_36 : Rule :=
  ⟨"县级以上人民政府及邮政管理部门", "县级以上人民政府及邮政管理部门", "", "加快培育数字快递新业态和新模式，支持经营快递业务的企业在快件收寄、分拣、运输、投递等环节应用数字化技术，促进快递业数字化发展", .duty⟩
theorem rule_efd5e265efff_36 (e : Evidence) :
    review check_efd5e265efff_36 e = outcome check_efd5e265efff_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_efd5e265efff_36.context = .yes ∧ e.party check_efd5e265efff_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_efd5e265efff_36.action = .yes ∧ qualification check_efd5e265efff_36 e = .yes :=
  review_iff check_efd5e265efff_36 e
example : tests check_efd5e265efff_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第十四条（节选）　铁路线路安全保护区内既有建筑物、构筑物、植物的所有权人、管理人或者使用权人，应当加强经常性巡查维护，及时排除安全隐患，防止影响铁路运输安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_72b5d14dd88c_14 : Rule :=
  ⟨"铁路线路安全保护区内既有建筑物、构筑物、植物的所有权人、管理人或者使用权人，", "本分句依上下文确定的适用主体", "", "加强经常性巡查维护，及时排除安全隐患，防止影响铁路运输安全", .duty⟩
theorem rule_72b5d14dd88c_14 (e : Evidence) :
    review check_72b5d14dd88c_14 e = outcome check_72b5d14dd88c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_72b5d14dd88c_14.context = .yes ∧ e.party check_72b5d14dd88c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72b5d14dd88c_14.action = .yes ∧ qualification check_72b5d14dd88c_14 e = .yes :=
  review_iff check_72b5d14dd88c_14 e
example : tests check_72b5d14dd88c_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第二十七条（节选）　在铁路电力线路导线两侧升放无人机的，应当遵守国家有关规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_72b5d14dd88c_27 : Rule :=
  ⟨"在铁路电力线路导线两侧升放无人机的，", "本分句依上下文确定的适用主体", "", "遵守国家有关规定", .duty⟩
theorem rule_72b5d14dd88c_27 (e : Evidence) :
    review check_72b5d14dd88c_27 e = outcome check_72b5d14dd88c_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_72b5d14dd88c_27.context = .yes ∧ e.party check_72b5d14dd88c_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72b5d14dd88c_27.action = .yes ∧ qualification check_72b5d14dd88c_27 e = .yes :=
  review_iff check_72b5d14dd88c_27 e
example : tests check_72b5d14dd88c_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第三十一条（节选）　铁路车站应当有严密的安全保卫措施，实行封闭式管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_72b5d14dd88c_31 : Rule :=
  ⟨"铁路车站", "本分句依上下文确定的适用主体", "", "有严密的安全保卫措施，实行封闭式管理", .duty⟩
theorem rule_72b5d14dd88c_31 (e : Evidence) :
    review check_72b5d14dd88c_31 e = outcome check_72b5d14dd88c_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_72b5d14dd88c_31.context = .yes ∧ e.party check_72b5d14dd88c_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72b5d14dd88c_31.action = .yes ∧ qualification check_72b5d14dd88c_31 e = .yes :=
  review_iff check_72b5d14dd88c_31 e
example : tests check_72b5d14dd88c_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第十一条（节选）　受洪水威胁的单位应组织成立防汛抢险队伍，每年必须在汛期前将防汛抢险队伍组成人员登记造册，明确各自的任务和责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b7f3355d82a7_11 : Rule :=
  ⟨"受洪水威胁的单位应组织成立防汛抢险队伍，每年", "本分句依上下文确定的适用主体", "", "在汛期前将防汛抢险队伍组成人员登记造册，明确各自的任务和责任", .duty⟩
theorem rule_b7f3355d82a7_11 (e : Evidence) :
    review check_b7f3355d82a7_11 e = outcome check_b7f3355d82a7_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7f3355d82a7_11.context = .yes ∧ e.party check_b7f3355d82a7_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7f3355d82a7_11.action = .yes ∧ qualification check_b7f3355d82a7_11 e = .yes :=
  review_iff check_b7f3355d82a7_11 e
example : tests check_b7f3355d82a7_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第二十二条（节选）　各级人民政府防汛指挥机构在汛期前应当向有关单位和当地驻军介绍防御洪水方案，组织交流防汛抢险经验，并及时通报水情。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b7f3355d82a7_22 : Rule :=
  ⟨"各级人民政府防汛指挥机构在汛期前", "本分句依上下文确定的适用主体", "", "向有关单位和当地驻军介绍防御洪水方案，组织交流防汛抢险经验，并及时通报水情", .duty⟩
theorem rule_b7f3355d82a7_22 (e : Evidence) :
    review check_b7f3355d82a7_22 e = outcome check_b7f3355d82a7_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7f3355d82a7_22.context = .yes ∧ e.party check_b7f3355d82a7_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7f3355d82a7_22.action = .yes ∧ qualification check_b7f3355d82a7_22 e = .yes :=
  review_iff check_b7f3355d82a7_22 e
example : tests check_b7f3355d82a7_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第三十七条（节选）　在发生洪水灾害的地区，物资、贸易、供销、农业、公路、铁路、航运、民航等部门应当做好抢险救灾物资的供应和运输；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b7f3355d82a7_37 : Rule :=
  ⟨"在发生洪水灾害的地区", "物资、贸易、供销、农业、公路、铁路、航运、民航等部门", "", "做好抢险救灾物资的供应和运输", .duty⟩
theorem rule_b7f3355d82a7_37 (e : Evidence) :
    review check_b7f3355d82a7_37 e = outcome check_b7f3355d82a7_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7f3355d82a7_37.context = .yes ∧ e.party check_b7f3355d82a7_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7f3355d82a7_37.action = .yes ∧ qualification check_b7f3355d82a7_37 e = .yes :=
  review_iff check_b7f3355d82a7_37 e
example : tests check_b7f3355d82a7_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第二十五条（节选）　新建、改建、扩建建设工程，应当达到抗震设防要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d817a16367d_25 : Rule :=
  ⟨"新建、改建、扩建建设工程，", "本分句依上下文确定的适用主体", "", "达到抗震设防要求", .duty⟩
theorem rule_2d817a16367d_25 (e : Evidence) :
    review check_2d817a16367d_25 e = outcome check_2d817a16367d_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d817a16367d_25.context = .yes ∧ e.party check_2d817a16367d_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d817a16367d_25.action = .yes ∧ qualification check_2d817a16367d_25 e = .yes :=
  review_iff check_2d817a16367d_25 e
example : tests check_2d817a16367d_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第四十五条（节选）　地震、火山灾区受灾群众需要过渡性安置的，灾区各级人民政府应当组织应急管理、民政、公安、卫生、住房城乡建设、交通、水利、电力、通信和农业等有关部门，根据灾区的实际情况，在确保安全的前提下，采取灵活多样的方式进行安置，并且组织受灾群众和企业开展生产自救。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d817a16367d_45 : Rule :=
  ⟨"地震、火山灾区受灾群众需要过渡性安置的", "灾区各级人民政府", "", "组织应急管理、民政、公安、卫生、住房城乡建设、交通、水利、电力、通信和农业等有关部门，根据灾区的实际情况，在确保安全的前提下，采取灵活多样的方式进行安置，并且组织受灾群众和企业开展生产自救", .duty⟩
theorem rule_2d817a16367d_45 (e : Evidence) :
    review check_2d817a16367d_45 e = outcome check_2d817a16367d_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d817a16367d_45.context = .yes ∧ e.party check_2d817a16367d_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d817a16367d_45.action = .yes ∧ qualification check_2d817a16367d_45 e = .yes :=
  review_iff check_2d817a16367d_45 e
example : tests check_2d817a16367d_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a20791f51e6
原文节选
第十条（节选）　国有林业企业应当在职责范围内配合陆生野生动物保护主管部门做好陆生野生动物保护相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_47e0ed5558c2_10 : Rule :=
  ⟨"国有林业企业", "国有林业企业", "", "在职责范围内配合陆生野生动物保护主管部门做好陆生野生动物保护相关工作", .duty⟩
theorem rule_47e0ed5558c2_10 (e : Evidence) :
    review check_47e0ed5558c2_10 e = outcome check_47e0ed5558c2_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_47e0ed5558c2_10.context = .yes ∧ e.party check_47e0ed5558c2_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47e0ed5558c2_10.action = .yes ∧ qualification check_47e0ed5558c2_10 e = .yes :=
  review_iff check_47e0ed5558c2_10 e
example : tests check_47e0ed5558c2_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285683c715da
原文节选
第二十六条（节选）　非国有公司、企业、事业单位、社会团体可以参照本条例，开展与职务犯罪有关的预防工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8459f33416d3_26 : Rule :=
  ⟨"非国有公司、企业、事业单位、社会团体", "本分句依上下文确定的适用主体", "", "参照本条例，开展与职务犯罪有关的预防工作", .choice⟩
theorem rule_8459f33416d3_26 (e : Evidence) :
    review check_8459f33416d3_26 e = outcome check_8459f33416d3_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_8459f33416d3_26.context = .yes ∧ e.party check_8459f33416d3_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8459f33416d3_26.action = .yes ∧ qualification check_8459f33416d3_26 e = .yes :=
  review_iff check_8459f33416d3_26 e
example : tests check_8459f33416d3_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第十八条（节选）　矿泉水产品标识标注的化学成分及含量等内容，应当与鉴定证书内容一致。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c29aecaf7aab_18 : Rule :=
  ⟨"矿泉水产品标识标注的化学成分及含量等内容，", "本分句依上下文确定的适用主体", "", "与鉴定证书内容一致", .duty⟩
theorem rule_c29aecaf7aab_18 (e : Evidence) :
    review check_c29aecaf7aab_18 e = outcome check_c29aecaf7aab_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_c29aecaf7aab_18.context = .yes ∧ e.party check_c29aecaf7aab_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c29aecaf7aab_18.action = .yes ∧ qualification check_c29aecaf7aab_18 e = .yes :=
  review_iff check_c29aecaf7aab_18 e
example : tests check_c29aecaf7aab_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第十六条（节选）　文物保护工程应当依法进行环境影响评价和地震安全性评价。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_37f9f0266aea_16 : Rule :=
  ⟨"文物保护工程", "本分句依上下文确定的适用主体", "依法", "进行环境影响评价和地震安全性评价", .duty⟩
theorem rule_37f9f0266aea_16 (e : Evidence) :
    review check_37f9f0266aea_16 e = outcome check_37f9f0266aea_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_37f9f0266aea_16.context = .yes ∧ e.party check_37f9f0266aea_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37f9f0266aea_16.action = .yes ∧ qualification check_37f9f0266aea_16 e = .yes :=
  review_iff check_37f9f0266aea_16 e
example : tests check_37f9f0266aea_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第三十一条（节选）　发生重、特大交通事故以及其他重大、突发事件，需要通行高速公路时，收费站应当为执行现场抢险、救护任务的车辆开辟紧急通行车道。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b7611b55c640_31 : Rule :=
  ⟨"发生重、特大交通事故以及其他重大、突发事件，需要通行高速公路时，收费站", "本分句依上下文确定的适用主体", "", "为执行现场抢险、救护任务的车辆开辟紧急通行车道", .duty⟩
theorem rule_b7611b55c640_31 (e : Evidence) :
    review check_b7611b55c640_31 e = outcome check_b7611b55c640_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7611b55c640_31.context = .yes ∧ e.party check_b7611b55c640_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7611b55c640_31.action = .yes ∧ qualification check_b7611b55c640_31 e = .yes :=
  review_iff check_b7611b55c640_31 e
example : tests check_b7611b55c640_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第四十五条（节选）　高速公路收费单位对采用强行通过或欺骗手段逃交车辆通行费的，除补收车辆通行费外，可以加收一倍的车辆通行费。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b7611b55c640_45 : Rule :=
  ⟨"高速公路收费单位对采用强行通过或欺骗手段逃交车辆通行费的，除补收车辆通行费外，", "本分句依上下文确定的适用主体", "", "加收一倍的车辆通行费", .choice⟩
theorem rule_b7611b55c640_45 (e : Evidence) :
    review check_b7611b55c640_45 e = outcome check_b7611b55c640_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7611b55c640_45.context = .yes ∧ e.party check_b7611b55c640_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7611b55c640_45.action = .yes ∧ qualification check_b7611b55c640_45 e = .yes :=
  review_iff check_b7611b55c640_45 e
example : tests check_b7611b55c640_45 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
