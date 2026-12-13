import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第五十七条（节选）　教育费附加和城市建设配套费中用于义务教育部分，应当按照规定用于改善义务教育学校办学条件，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_309203bf7c3a_57 : Rule :=
  ⟨"教育费附加和城市建设配套费中用于义务教育部分，", "本分句依上下文确定的适用主体", "", "按照规定用于改善义务教育学校办学条件", .duty⟩
theorem rule_309203bf7c3a_57 (e : Evidence) :
    review check_309203bf7c3a_57 e = outcome check_309203bf7c3a_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_309203bf7c3a_57.context = .yes ∧ e.party check_309203bf7c3a_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_309203bf7c3a_57.action = .yes ∧ qualification check_309203bf7c3a_57 e = .yes :=
  review_iff check_309203bf7c3a_57 e
example : tests check_309203bf7c3a_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第六条（节选）　乡、民族乡、镇人民代表大会设主席，并可以设副主席一至二人。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2469a33f4d6e_6 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会设主席，并", "本分句依上下文确定的适用主体", "", "设副主席一至二人", .choice⟩
theorem rule_2469a33f4d6e_6 (e : Evidence) :
    review check_2469a33f4d6e_6 e = outcome check_2469a33f4d6e_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_2469a33f4d6e_6.context = .yes ∧ e.party check_2469a33f4d6e_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2469a33f4d6e_6.action = .yes ∧ qualification check_2469a33f4d6e_6 e = .yes :=
  review_iff check_2469a33f4d6e_6 e
example : tests check_2469a33f4d6e_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第十条（节选）　市场主体依法享有经营自主权，有权拒绝任何形式的摊派。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f5a18c8da102_10 : Rule :=
  ⟨"市场主体依法享有经营自主权，", "本分句依上下文确定的适用主体", "", "拒绝任何形式的摊派", .right⟩
theorem rule_f5a18c8da102_10 (e : Evidence) :
    review check_f5a18c8da102_10 e = outcome check_f5a18c8da102_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5a18c8da102_10.context = .yes ∧ e.party check_f5a18c8da102_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5a18c8da102_10.action = .yes ∧ qualification check_f5a18c8da102_10 e = .yes :=
  review_iff check_f5a18c8da102_10 e
example : tests check_f5a18c8da102_10 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《重庆市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751405a559c6
原文节选
第十一条（节选）　农村公路规划应当以建好、管好、护好、运营好农村公路为目标，与国道、省道、城市道路规划衔接协调，与优化村镇布局、促进农村经济社会发展、方便人民群众出行的需求相适应，构建布局合理、安全便捷的农村公路网络，促进城乡交通运输一体化，满足乡村振兴、防灾减灾和国防建设的要求。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ad3359e67892_11 : Rule :=
  ⟨"本条适用范围与共同条件", "农村公路规划", "", "以建好、管好、护好、运营好农村公路为目标，与国道、省道、城市道路规划衔接协调，与优化村镇布局、促进农村经济社会发展、方便人民群众出行的需求相适应，构建布局合理、安全便捷的农村公路网络，促进城乡交通运输一体化，满足乡村振兴、防灾减灾和国防建设的要求", .duty⟩
theorem rule_ad3359e67892_11 (e : Evidence) :
    review check_ad3359e67892_11 e = outcome check_ad3359e67892_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad3359e67892_11.context = .yes ∧ e.party check_ad3359e67892_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad3359e67892_11.action = .yes ∧ qualification check_ad3359e67892_11 e = .yes :=
  review_iff check_ad3359e67892_11 e
example : tests check_ad3359e67892_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第四十九条（节选）　鼓励和支持对历史文化名镇、名村、街区，传统风貌区，历史建筑和传统风貌建筑进行保护传承、合理利用，推动旅游和文化产业发展，但不得破坏当地自然景观、人文景观和历史文化资源。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ddf2fb5a196c_49 : Rule :=
  ⟨"鼓励和支持对历史文化名镇、名村、街区，传统风貌区，历史建筑和传统风貌建筑进行保护传承、合理利用，推动旅游和文化产业发展，但", "本分句依上下文确定的适用主体", "", "破坏当地自然景观、人文景观和历史文化资源", .ban⟩
theorem rule_ddf2fb5a196c_49 (e : Evidence) :
    review check_ddf2fb5a196c_49 e = outcome check_ddf2fb5a196c_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_ddf2fb5a196c_49.context = .yes ∧ e.party check_ddf2fb5a196c_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ddf2fb5a196c_49.action = .yes ∧ qualification check_ddf2fb5a196c_49 e = .yes :=
  review_iff check_ddf2fb5a196c_49 e
example : tests check_ddf2fb5a196c_49 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第二十六条（节选）　地方金融管理部门、协助监督检查的专业机构和配合监督检查的其他组织及其工作人员，对监督检查过程中知悉的国家秘密、商业秘密和个人隐私，应当予以保密，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c676c9272f7e_26 : Rule :=
  ⟨"地方金融管理部门、协助监督检查的专业机构和配合监督检查的其他组织及其工作人员，对监督检查过程中知悉的国家秘密、商业秘密和个人隐私，", "本分句依上下文确定的适用主体", "", "予以保密", .duty⟩
theorem rule_c676c9272f7e_26 (e : Evidence) :
    review check_c676c9272f7e_26 e = outcome check_c676c9272f7e_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_c676c9272f7e_26.context = .yes ∧ e.party check_c676c9272f7e_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c676c9272f7e_26.action = .yes ∧ qualification check_c676c9272f7e_26 e = .yes :=
  review_iff check_c676c9272f7e_26 e
example : tests check_c676c9272f7e_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第三十八条（节选）　生产经营单位应当保障从业人员依法享有安全生产权利，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a76a38920ba6_38 : Rule :=
  ⟨"本条适用范围与共同条件", "生产经营单位", "", "保障从业人员依法享有安全生产权利", .duty⟩
theorem rule_a76a38920ba6_38 (e : Evidence) :
    review check_a76a38920ba6_38 e = outcome check_a76a38920ba6_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_a76a38920ba6_38.context = .yes ∧ e.party check_a76a38920ba6_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a76a38920ba6_38.action = .yes ∧ qualification check_a76a38920ba6_38 e = .yes :=
  review_iff check_a76a38920ba6_38 e
example : tests check_a76a38920ba6_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第二十五条（节选）　代表参加本级人民代表大会表决，可以表示赞成，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a75e051f3c19_25 : Rule :=
  ⟨"代表参加本级人民代表大会表决，", "本分句依上下文确定的适用主体", "", "表示赞成", .choice⟩
theorem rule_a75e051f3c19_25 (e : Evidence) :
    review check_a75e051f3c19_25 e = outcome check_a75e051f3c19_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_a75e051f3c19_25.context = .yes ∧ e.party check_a75e051f3c19_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a75e051f3c19_25.action = .yes ∧ qualification check_a75e051f3c19_25 e = .yes :=
  review_iff check_a75e051f3c19_25 e
example : tests check_a75e051f3c19_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第二十九条（节选）　国家农业技术推广机构依照国家规定经营化肥、农膜、农药及其他农业生产资料，有权从生产企业直接购货，或在农业生产资料经营单位进货，并按国家规定的价格销售。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_103868b70616_29 : Rule :=
  ⟨"国家农业技术推广机构依照国家规定经营化肥、农膜、农药及其他农业生产资料，", "本分句依上下文确定的适用主体", "", "从生产企业直接购货，或在农业生产资料经营单位进货，并按国家规定的价格销售", .right⟩
theorem rule_103868b70616_29 (e : Evidence) :
    review check_103868b70616_29 e = outcome check_103868b70616_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_103868b70616_29.context = .yes ∧ e.party check_103868b70616_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_103868b70616_29.action = .yes ∧ qualification check_103868b70616_29 e = .yes :=
  review_iff check_103868b70616_29 e
example : tests check_103868b70616_29 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第八十二条（节选）　审判机关、检察机关对已办结案件依法作出答复但信访人仍然不服的，信访人可以向人大常委会有关工作机构反映，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5da8a2c44507_82 : Rule :=
  ⟨"审判机关、检察机关对已办结案件依法作出答复但信访人仍然不服的，信访人", "本分句依上下文确定的适用主体", "", "向人大常委会有关工作机构反映", .choice⟩
theorem rule_5da8a2c44507_82 (e : Evidence) :
    review check_5da8a2c44507_82 e = outcome check_5da8a2c44507_82.mode true ↔ e.sameEvent = true ∧
    e.applies check_5da8a2c44507_82.context = .yes ∧ e.party check_5da8a2c44507_82.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5da8a2c44507_82.action = .yes ∧ qualification check_5da8a2c44507_82 e = .yes :=
  review_iff check_5da8a2c44507_82 e
example : tests check_5da8a2c44507_82 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第十三条（节选）　禁止在城市市政设施以及高速公路建筑控制区范围内设置面积五十平方米以下的户外广告。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_48c03fe9e630_13 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在城市市政设施以及高速公路建筑控制区范围内设置面积五十平方米以下的户外广告", .ban⟩
theorem rule_48c03fe9e630_13 (e : Evidence) :
    review check_48c03fe9e630_13 e = outcome check_48c03fe9e630_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_48c03fe9e630_13.context = .yes ∧ e.party check_48c03fe9e630_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48c03fe9e630_13.action = .yes ∧ qualification check_48c03fe9e630_13 e = .yes :=
  review_iff check_48c03fe9e630_13 e
example : tests check_48c03fe9e630_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第十二条（节选）　父母或者其他监护人应当结合未成年人的生理发育、心理发展状况，进行生理健康教育和心理健康指导，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3319b6f498f7_12 : Rule :=
  ⟨"父母或者其他监护人", "本分句依上下文确定的适用主体", "", "结合未成年人的生理发育、心理发展状况，进行生理健康教育和心理健康指导", .duty⟩
theorem rule_3319b6f498f7_12 (e : Evidence) :
    review check_3319b6f498f7_12 e = outcome check_3319b6f498f7_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_3319b6f498f7_12.context = .yes ∧ e.party check_3319b6f498f7_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3319b6f498f7_12.action = .yes ∧ qualification check_3319b6f498f7_12 e = .yes :=
  review_iff check_3319b6f498f7_12 e
example : tests check_3319b6f498f7_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第二十七条（节选）　限额以下村镇建设工程的建设档案由建设单位或者个人自行保管，并可以向乡（镇）人民政府备案。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1130839cb8ba_27 : Rule :=
  ⟨"限额以下村镇建设工程的建设档案由建设单位或者个人自行保管，并", "本分句依上下文确定的适用主体", "", "向乡（镇）人民政府备案", .choice⟩
theorem rule_1130839cb8ba_27 (e : Evidence) :
    review check_1130839cb8ba_27 e = outcome check_1130839cb8ba_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1130839cb8ba_27.context = .yes ∧ e.party check_1130839cb8ba_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1130839cb8ba_27.action = .yes ∧ qualification check_1130839cb8ba_27 e = .yes :=
  review_iff check_1130839cb8ba_27 e
example : tests check_1130839cb8ba_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第二十七条（节选）　公安机关应当加强水域治安常态化巡逻，在治安情况复杂和船舶集中的水域，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_52985f94780a_27 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关", "", "加强水域治安常态化巡逻，在治安情况复杂和船舶集中的水域", .duty⟩
theorem rule_52985f94780a_27 (e : Evidence) :
    review check_52985f94780a_27 e = outcome check_52985f94780a_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_52985f94780a_27.context = .yes ∧ e.party check_52985f94780a_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52985f94780a_27.action = .yes ∧ qualification check_52985f94780a_27 e = .yes :=
  review_iff check_52985f94780a_27 e
example : tests check_52985f94780a_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第十八条（节选）　经营者与消费者有约定期限的，应当按照约定办理，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_04601ef9c3f2_18 : Rule :=
  ⟨"经营者与消费者有约定期限的，", "本分句依上下文确定的适用主体", "", "按照约定办理", .duty⟩
theorem rule_04601ef9c3f2_18 (e : Evidence) :
    review check_04601ef9c3f2_18 e = outcome check_04601ef9c3f2_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_04601ef9c3f2_18.context = .yes ∧ e.party check_04601ef9c3f2_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04601ef9c3f2_18.action = .yes ∧ qualification check_04601ef9c3f2_18 e = .yes :=
  review_iff check_04601ef9c3f2_18 e
example : tests check_04601ef9c3f2_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第二十六条（节选）　从事旅游业的经营者应当按照旅游合同的约定提供服务，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_04601ef9c3f2_26 : Rule :=
  ⟨"本条适用范围与共同条件", "从事旅游业的经营者", "", "按照旅游合同的约定提供服务", .duty⟩
theorem rule_04601ef9c3f2_26 (e : Evidence) :
    review check_04601ef9c3f2_26 e = outcome check_04601ef9c3f2_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_04601ef9c3f2_26.context = .yes ∧ e.party check_04601ef9c3f2_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04601ef9c3f2_26.action = .yes ∧ qualification check_04601ef9c3f2_26 e = .yes :=
  review_iff check_04601ef9c3f2_26 e
example : tests check_04601ef9c3f2_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文节选
第十九条（节选）　禁止单位和个人生产、销售、使用剧毒急性鼠药。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bd80839530a4_19 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "单位和个人生产、销售、使用剧毒急性鼠药", .ban⟩
theorem rule_bd80839530a4_19 (e : Evidence) :
    review check_bd80839530a4_19 e = outcome check_bd80839530a4_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd80839530a4_19.context = .yes ∧ e.party check_bd80839530a4_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd80839530a4_19.action = .yes ∧ qualification check_bd80839530a4_19 e = .yes :=
  review_iff check_bd80839530a4_19 e
example : tests check_bd80839530a4_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文节选
第十六条（节选）　公民可以参加所在单位或者村（居）民委员会组织的献血，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fb96d22bf72a_16 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "参加所在单位或者村（居）民委员会组织的献血", .choice⟩
theorem rule_fb96d22bf72a_16 (e : Evidence) :
    review check_fb96d22bf72a_16 e = outcome check_fb96d22bf72a_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_fb96d22bf72a_16.context = .yes ∧ e.party check_fb96d22bf72a_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fb96d22bf72a_16.action = .yes ∧ qualification check_fb96d22bf72a_16 e = .yes :=
  review_iff check_fb96d22bf72a_16 e
example : tests check_fb96d22bf72a_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第七条（节选）　国家机关、企业事业单位和其他组织以及个体工商户和个人等统计调查对象，应当依照统计法律法规和统计调查制度的规定，真实、准确、完整、及时提供统计调查所需的统计资料，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_842985b7e795_7 : Rule :=
  ⟨"国家机关、企业事业单位和其他组织以及个体工商户和个人等统计调查对象，", "本分句依上下文确定的适用主体", "", "依照统计法律法规和统计调查制度的规定，真实、准确、完整、及时提供统计调查所需的统计资料", .duty⟩
theorem rule_842985b7e795_7 (e : Evidence) :
    review check_842985b7e795_7 e = outcome check_842985b7e795_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_842985b7e795_7.context = .yes ∧ e.party check_842985b7e795_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_842985b7e795_7.action = .yes ∧ qualification check_842985b7e795_7 e = .yes :=
  review_iff check_842985b7e795_7 e
example : tests check_842985b7e795_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第五条（节选）　禁止歧视、侮辱、诽谤或者虐待、遗弃老年人，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_829fc067c267_5 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "歧视、侮辱、诽谤或者虐待、遗弃老年人", .ban⟩
theorem rule_829fc067c267_5 (e : Evidence) :
    review check_829fc067c267_5 e = outcome check_829fc067c267_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_829fc067c267_5.context = .yes ∧ e.party check_829fc067c267_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_829fc067c267_5.action = .yes ∧ qualification check_829fc067c267_5 e = .yes :=
  review_iff check_829fc067c267_5 e
example : tests check_829fc067c267_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第二十条（节选）　村（居）民委员会以及有关单位发现有上述可能危及人员生命安全情形之一的，应当立即组织开展自救、互救、避险等先期处置工作，并同时向乡镇人民政府、街道办事处或者有关主管部门报告。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7204e72cd1df_20 : Rule :=
  ⟨"村（居）民委员会以及有关单位发现有上述可能危及人员生命安全情形之一的，", "本分句依上下文确定的适用主体", "立即", "组织开展自救、互救、避险等先期处置工作，并同时向乡镇人民政府、街道办事处或者有关主管部门报告", .duty⟩
theorem rule_7204e72cd1df_20 (e : Evidence) :
    review check_7204e72cd1df_20 e = outcome check_7204e72cd1df_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_7204e72cd1df_20.context = .yes ∧ e.party check_7204e72cd1df_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7204e72cd1df_20.action = .yes ∧ qualification check_7204e72cd1df_20 e = .yes :=
  review_iff check_7204e72cd1df_20 e
example : tests check_7204e72cd1df_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第三十五条（节选）　道路货物运输站（场）经营者应当公平对待进入站（场）经营货物运输、货物运输相关业务的经营者，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_054a00526d21_35 : Rule :=
  ⟨"本条适用范围与共同条件", "道路货物运输站（场）经营者", "", "公平对待进入站（场）经营货物运输、货物运输相关业务的经营者", .duty⟩
theorem rule_054a00526d21_35 (e : Evidence) :
    review check_054a00526d21_35 e = outcome check_054a00526d21_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_054a00526d21_35.context = .yes ∧ e.party check_054a00526d21_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_054a00526d21_35.action = .yes ∧ qualification check_054a00526d21_35 e = .yes :=
  review_iff check_054a00526d21_35 e
example : tests check_054a00526d21_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第四十八条（节选）　公安机关、人民检察院、人民法院依法开展未成年人社会观护工作，并可以依托符合观护条件的有关社会组织、机构建立社会观护基地。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_da9d7d22325c_48 : Rule :=
  ⟨"公安机关、人民检察院、人民法院依法开展未成年人社会观护工作，并", "本分句依上下文确定的适用主体", "", "依托符合观护条件的有关社会组织、机构建立社会观护基地", .choice⟩
theorem rule_da9d7d22325c_48 (e : Evidence) :
    review check_da9d7d22325c_48 e = outcome check_da9d7d22325c_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_da9d7d22325c_48.context = .yes ∧ e.party check_da9d7d22325c_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da9d7d22325c_48.action = .yes ∧ qualification check_da9d7d22325c_48 e = .yes :=
  review_iff check_da9d7d22325c_48 e
example : tests check_da9d7d22325c_48 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
