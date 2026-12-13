import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第三十条（节选）　代表活动形成的执法检查报告、视察报告或者专题调研报告以及代表在闭会期间向乡、民族乡、镇人民代表大会主席团提出的对各方面工作的建议、批评和意见，应当由主席团及时向本级人民政府和有关单位、组织转交、跟踪督办，并向代表反馈研究办理情况。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6407868738d0_30 : Rule :=
  ⟨"代表活动形成的执法检查报告、视察报告或者专题调研报告以及代表在闭会期间向乡、民族乡、镇人民代表大会主席团提出的对各方面工作的建议、批评和意见，", "本分句依上下文确定的适用主体", "", "由主席团及时向本级人民政府和有关单位、组织转交、跟踪督办，并向代表反馈研究办理情况", .duty⟩
theorem rule_6407868738d0_30 (e : Evidence) :
    review check_6407868738d0_30 e = outcome check_6407868738d0_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_6407868738d0_30.context = .yes ∧ e.party check_6407868738d0_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6407868738d0_30.action = .yes ∧ qualification check_6407868738d0_30 e = .yes :=
  review_iff check_6407868738d0_30 e
example : tests check_6407868738d0_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第二十四条（节选）　体育竞赛的组织者和运动员、教练员、裁判员，应当遵守法律、法规和体育道德，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bd907d978046_24 : Rule :=
  ⟨"体育竞赛的组织者和运动员、教练员、裁判员，", "本分句依上下文确定的适用主体", "", "遵守法律、法规和体育道德", .duty⟩
theorem rule_bd907d978046_24 (e : Evidence) :
    review check_bd907d978046_24 e = outcome check_bd907d978046_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd907d978046_24.context = .yes ∧ e.party check_bd907d978046_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd907d978046_24.action = .yes ∧ qualification check_bd907d978046_24 e = .yes :=
  review_iff check_bd907d978046_24 e
example : tests check_bd907d978046_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第三十二条（节选）　脱密期结束后，应当遵守国家保密规定，对知悉的国家秘密继续履行保密义务。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9e7a6b658a8c_32 : Rule :=
  ⟨"脱密期结束后，", "本分句依上下文确定的适用主体", "", "遵守国家保密规定，对知悉的国家秘密继续履行保密义务", .duty⟩
theorem rule_9e7a6b658a8c_32 (e : Evidence) :
    review check_9e7a6b658a8c_32 e = outcome check_9e7a6b658a8c_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e7a6b658a8c_32.context = .yes ∧ e.party check_9e7a6b658a8c_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e7a6b658a8c_32.action = .yes ∧ qualification check_9e7a6b658a8c_32 e = .yes :=
  review_iff check_9e7a6b658a8c_32 e
example : tests check_9e7a6b658a8c_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区信访条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353e482af1251
原文节选
第七条（节选）　任何组织和个人不得干预、阻挠信访人依法进行的信访活动，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8e0f9d24a332_7 : Rule :=
  ⟨"本条适用范围与共同条件", "任何组织和个人", "", "干预、阻挠信访人依法进行的信访活动", .ban⟩
theorem rule_8e0f9d24a332_7 (e : Evidence) :
    review check_8e0f9d24a332_7 e = outcome check_8e0f9d24a332_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e0f9d24a332_7.context = .yes ∧ e.party check_8e0f9d24a332_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e0f9d24a332_7.action = .yes ∧ qualification check_8e0f9d24a332_7 e = .yes :=
  review_iff check_8e0f9d24a332_7 e
example : tests check_8e0f9d24a332_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第三十五条（节选）　经检测不合格的，应当同时抄送管理该工程的交通运输主管部门。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_296239ff5565_35 : Rule :=
  ⟨"经检测不合格的，", "本分句依上下文确定的适用主体", "", "同时抄送管理该工程的交通运输主管部门", .duty⟩
theorem rule_296239ff5565_35 (e : Evidence) :
    review check_296239ff5565_35 e = outcome check_296239ff5565_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_296239ff5565_35.context = .yes ∧ e.party check_296239ff5565_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_296239ff5565_35.action = .yes ∧ qualification check_296239ff5565_35 e = .yes :=
  review_iff check_296239ff5565_35 e
example : tests check_296239ff5565_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区农村集体经济组织资产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb
原文节选
第十五条（节选）　原大队、生产队提留的公积金、生产费基金以及实行家庭联产承包责任制时的机具、牲畜、林木等集体财产折价款，必须用于发展生产。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_381786643e01_15 : Rule :=
  ⟨"原大队、生产队提留的公积金、生产费基金以及实行家庭联产承包责任制时的机具、牲畜、林木等集体财产折价款，", "本分句依上下文确定的适用主体", "", "用于发展生产", .duty⟩
theorem rule_381786643e01_15 (e : Evidence) :
    review check_381786643e01_15 e = outcome check_381786643e01_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_381786643e01_15.context = .yes ∧ e.party check_381786643e01_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_381786643e01_15.action = .yes ∧ qualification check_381786643e01_15 e = .yes :=
  review_iff check_381786643e01_15 e
example : tests check_381786643e01_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第十九条（节选）　自治县实行区域自治的民族的代表，如达不到县人民代表大会代表总数三分之一的，或者虽然达到三分之一，但比上一届所占比例数下降较多的，可以报经自治区人民代表大会常务委员会批准，适当减少实行区域自治的民族每一代表所代表的人口数。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2661f2031802_19 : Rule :=
  ⟨"自治县实行区域自治的民族的代表，如达不到县人民代表大会代表总数三分之一的，或者虽然达到三分之一，但比上一届所占比例数下降较多的，", "本分句依上下文确定的适用主体", "", "报经自治区人民代表大会常务委员会批准，适当减少实行区域自治的民族每一代表所代表的人口数", .choice⟩
theorem rule_2661f2031802_19 (e : Evidence) :
    review check_2661f2031802_19 e = outcome check_2661f2031802_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_2661f2031802_19.context = .yes ∧ e.party check_2661f2031802_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2661f2031802_19.action = .yes ∧ qualification check_2661f2031802_19 e = .yes :=
  review_iff check_2661f2031802_19 e
example : tests check_2661f2031802_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第四十条（节选）　选举时应当设秘密写票处。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2661f2031802_40 : Rule :=
  ⟨"选举时", "本分句依上下文确定的适用主体", "", "设秘密写票处", .duty⟩
theorem rule_2661f2031802_40 (e : Evidence) :
    review check_2661f2031802_40 e = outcome check_2661f2031802_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_2661f2031802_40.context = .yes ∧ e.party check_2661f2031802_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2661f2031802_40.action = .yes ∧ qualification check_2661f2031802_40 e = .yes :=
  review_iff check_2661f2031802_40 e
example : tests check_2661f2031802_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第四十一条（节选）　被判处拘役、拘留处罚的人，可以在选举日回原选区参加选举。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2661f2031802_41 : Rule :=
  ⟨"被判处拘役、拘留处罚的人，", "本分句依上下文确定的适用主体", "", "在选举日回原选区参加选举", .choice⟩
theorem rule_2661f2031802_41 (e : Evidence) :
    review check_2661f2031802_41 e = outcome check_2661f2031802_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_2661f2031802_41.context = .yes ∧ e.party check_2661f2031802_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2661f2031802_41.action = .yes ∧ qualification check_2661f2031802_41 e = .yes :=
  review_iff check_2661f2031802_41 e
example : tests check_2661f2031802_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d712d373661e5
原文节选
第九条（节选）　在交河故城遗址保护范围和建设控制地带内进行旅游活动，应当按照《吐鲁番地区文物保护与旅游发展总体规划》执行，确保交河故城遗址不受损坏。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_06d78f834f30_9 : Rule :=
  ⟨"在交河故城遗址保护范围和建设控制地带内进行旅游活动，", "本分句依上下文确定的适用主体", "", "按照《吐鲁番地区文物保护与旅游发展总体规划》执行，确保交河故城遗址不受损坏", .duty⟩
theorem rule_06d78f834f30_9 (e : Evidence) :
    review check_06d78f834f30_9 e = outcome check_06d78f834f30_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_06d78f834f30_9.context = .yes ∧ e.party check_06d78f834f30_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06d78f834f30_9.action = .yes ∧ qualification check_06d78f834f30_9 e = .yes :=
  review_iff check_06d78f834f30_9 e
example : tests check_06d78f834f30_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第二十二条（节选）　市场开办者和市场服务管理机构应当积极协助有关行政执法部门查处市场内的违法行为，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d1a373923578_22 : Rule :=
  ⟨"本条适用范围与共同条件", "市场开办者和市场服务管理机构", "", "积极协助有关行政执法部门查处市场内的违法行为", .duty⟩
theorem rule_d1a373923578_22 (e : Evidence) :
    review check_d1a373923578_22 e = outcome check_d1a373923578_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1a373923578_22.context = .yes ∧ e.party check_d1a373923578_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1a373923578_22.action = .yes ∧ qualification check_d1a373923578_22 e = .yes :=
  review_iff check_d1a373923578_22 e
example : tests check_d1a373923578_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第三十八条（节选）　经土地承包经营权证书权利人申请可以换发新证。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1a0bd231b1a7_38 : Rule :=
  ⟨"本条适用范围与共同条件", "经土地承包经营权证书权利人申请", "", "换发新证", .choice⟩
theorem rule_1a0bd231b1a7_38 (e : Evidence) :
    review check_1a0bd231b1a7_38 e = outcome check_1a0bd231b1a7_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a0bd231b1a7_38.context = .yes ∧ e.party check_1a0bd231b1a7_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a0bd231b1a7_38.action = .yes ∧ qualification check_1a0bd231b1a7_38 e = .yes :=
  review_iff check_1a0bd231b1a7_38 e
example : tests check_1a0bd231b1a7_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第三十三条（节选）　尚不构成犯罪的，公安机关应当根据《中华人民共和国治安管理处罚法》予以处罚。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_52977c5b15ff_33 : Rule :=
  ⟨"尚不构成犯罪的", "公安机关", "", "根据《中华人民共和国治安管理处罚法》予以处罚", .duty⟩
theorem rule_52977c5b15ff_33 (e : Evidence) :
    review check_52977c5b15ff_33 e = outcome check_52977c5b15ff_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_52977c5b15ff_33.context = .yes ∧ e.party check_52977c5b15ff_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52977c5b15ff_33.action = .yes ∧ qualification check_52977c5b15ff_33 e = .yes :=
  review_iff check_52977c5b15ff_33 e
example : tests check_52977c5b15ff_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第五十六条（节选）　受质询机关不能在本次常务委员会会议期间答复的，经主任会议决定，可以在下一次常务委员会会议期间答复。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6b08f83b555a_56 : Rule :=
  ⟨"受质询机关不能在本次常务委员会会议期间答复的，经主任会议决定，", "本分句依上下文确定的适用主体", "", "在下一次常务委员会会议期间答复", .choice⟩
theorem rule_6b08f83b555a_56 (e : Evidence) :
    review check_6b08f83b555a_56 e = outcome check_6b08f83b555a_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b08f83b555a_56.context = .yes ∧ e.party check_6b08f83b555a_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b08f83b555a_56.action = .yes ∧ qualification check_6b08f83b555a_56 e = .yes :=
  review_iff check_6b08f83b555a_56 e
example : tests check_6b08f83b555a_56 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第十七条（节选）　禁止非法开垦、开发等活动，严格保护植被、沙壳、结皮等具有水土保持功能的原生地貌，防止水土流失。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8e3612cdba1d_17 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "非法开垦、开发等活动，严格保护植被、沙壳、结皮等具有水土保持功能的原生地貌，防止水土流失", .ban⟩
theorem rule_8e3612cdba1d_17 (e : Evidence) :
    review check_8e3612cdba1d_17 e = outcome check_8e3612cdba1d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e3612cdba1d_17.context = .yes ∧ e.party check_8e3612cdba1d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e3612cdba1d_17.action = .yes ∧ qualification check_8e3612cdba1d_17 e = .yes :=
  review_iff check_8e3612cdba1d_17 e
example : tests check_8e3612cdba1d_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第五条（节选）　不得涉及国家秘密和危害国家安全。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4b95d4548d2d_5 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "涉及国家秘密和危害国家安全", .ban⟩
theorem rule_4b95d4548d2d_5 (e : Evidence) :
    review check_4b95d4548d2d_5 e = outcome check_4b95d4548d2d_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b95d4548d2d_5.context = .yes ∧ e.party check_4b95d4548d2d_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b95d4548d2d_5.action = .yes ∧ qualification check_4b95d4548d2d_5 e = .yes :=
  review_iff check_4b95d4548d2d_5 e
example : tests check_4b95d4548d2d_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e
原文节选
第十一条（节选）　禁止使用无产品质量标准，无生产许可证的饲料、饲料添加剂。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_671a464ead47_11 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "使用无产品质量标准，无生产许可证的饲料、饲料添加剂", .ban⟩
theorem rule_671a464ead47_11 (e : Evidence) :
    review check_671a464ead47_11 e = outcome check_671a464ead47_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_671a464ead47_11.context = .yes ∧ e.party check_671a464ead47_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_671a464ead47_11.action = .yes ∧ qualification check_671a464ead47_11 e = .yes :=
  review_iff check_671a464ead47_11 e
example : tests check_671a464ead47_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e
原文节选
第十九条（节选）　禁止捕捞有重要经济价值的水生动物苗种和怀卵亲体。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_671a464ead47_19 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "捕捞有重要经济价值的水生动物苗种和怀卵亲体", .ban⟩
theorem rule_671a464ead47_19 (e : Evidence) :
    review check_671a464ead47_19 e = outcome check_671a464ead47_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_671a464ead47_19.context = .yes ∧ e.party check_671a464ead47_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_671a464ead47_19.action = .yes ∧ qualification check_671a464ead47_19 e = .yes :=
  review_iff check_671a464ead47_19 e
example : tests check_671a464ead47_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331
原文节选
第二十二条（节选）　禁止违章指挥、违章作业。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c204dc3959b8_22 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "违章指挥、违章作业", .ban⟩
theorem rule_c204dc3959b8_22 (e : Evidence) :
    review check_c204dc3959b8_22 e = outcome check_c204dc3959b8_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_c204dc3959b8_22.context = .yes ∧ e.party check_c204dc3959b8_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c204dc3959b8_22.action = .yes ∧ qualification check_c204dc3959b8_22 e = .yes :=
  review_iff check_c204dc3959b8_22 e
example : tests check_c204dc3959b8_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第六十二条（节选）　任何单位不得给公安机关交通管理部门下达罚款任务和返还比例；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bed1f4886268_62 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位", "", "给公安机关交通管理部门下达罚款任务和返还比例", .ban⟩
theorem rule_bed1f4886268_62 (e : Evidence) :
    review check_bed1f4886268_62 e = outcome check_bed1f4886268_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_62.context = .yes ∧ e.party check_bed1f4886268_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_62.action = .yes ∧ qualification check_bed1f4886268_62 e = .yes :=
  review_iff check_bed1f4886268_62 e
example : tests check_bed1f4886268_62 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第八十七条（节选）　超过限定时速50%的，处500元罚款，每多超5公里，加处200元罚款，但最高不得超过2000元。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bed1f4886268_87 : Rule :=
  ⟨"超过限定时速50%的，处500元罚款，每多超5公里，加处200元罚款，但最高", "本分句依上下文确定的适用主体", "", "超过2000元", .ban⟩
theorem rule_bed1f4886268_87 (e : Evidence) :
    review check_bed1f4886268_87 e = outcome check_bed1f4886268_87.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed1f4886268_87.context = .yes ∧ e.party check_bed1f4886268_87.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed1f4886268_87.action = .yes ∧ qualification check_bed1f4886268_87 e = .yes :=
  review_iff check_bed1f4886268_87 e
example : tests check_bed1f4886268_87 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd
原文节选
第二十一条（节选）　禁止食用国家重点保护野生动物和国家保护的有重要生态、科学、社会价值的陆生野生动物以及其他陆生野生动物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_305ee87dcfeb_21 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "食用国家重点保护野生动物和国家保护的有重要生态、科学、社会价值的陆生野生动物以及其他陆生野生动物", .ban⟩
theorem rule_305ee87dcfeb_21 (e : Evidence) :
    review check_305ee87dcfeb_21 e = outcome check_305ee87dcfeb_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_305ee87dcfeb_21.context = .yes ∧ e.party check_305ee87dcfeb_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_305ee87dcfeb_21.action = .yes ∧ qualification check_305ee87dcfeb_21 e = .yes :=
  review_iff check_305ee87dcfeb_21 e
example : tests check_305ee87dcfeb_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区执行中华人民共和国婚姻法的补充规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6bb20f612c55
原文节选
第三条（节选）　依照中华人民共和国婚姻法的规定，禁止三代以内的旁系血亲结婚。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_886bbaeca13d_3 : Rule :=
  ⟨"依照中华人民共和国婚姻法的规定，", "本分句依上下文确定的适用主体", "", "三代以内的旁系血亲结婚", .ban⟩
theorem rule_886bbaeca13d_3 (e : Evidence) :
    review check_886bbaeca13d_3 e = outcome check_886bbaeca13d_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_886bbaeca13d_3.context = .yes ∧ e.party check_886bbaeca13d_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_886bbaeca13d_3.action = .yes ∧ qualification check_886bbaeca13d_3 e = .yes :=
  review_iff check_886bbaeca13d_3 e
example : tests check_886bbaeca13d_3 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第八条（节选）　未成年人的父母或者其他监护人应当提高对未成年人的户外安全保护意识，防止未成年人前往河道、水库等危险水域游泳、戏水或者实施其他危险行为，避免未成年人发生溺水、动物伤害、走失等事故。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5206f77c34a1_8 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "提高对未成年人的户外安全保护意识，防止未成年人前往河道、水库等危险水域游泳、戏水或者实施其他危险行为，避免未成年人发生溺水、动物伤害、走失等事故", .duty⟩
theorem rule_5206f77c34a1_8 (e : Evidence) :
    review check_5206f77c34a1_8 e = outcome check_5206f77c34a1_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_5206f77c34a1_8.context = .yes ∧ e.party check_5206f77c34a1_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5206f77c34a1_8.action = .yes ∧ qualification check_5206f77c34a1_8 e = .yes :=
  review_iff check_5206f77c34a1_8 e
example : tests check_5206f77c34a1_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第三十三条（节选）　在河道管理范围内，未经批准或者不按批准的作业范围和方式采砂、取土、采石、淘金的，县级以上河道主管机关除责令其恢复河道原状外，可以视情节轻重分别给予3000元以下罚款、没收违法所得的处罚。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4345d7e6c99b_33 : Rule :=
  ⟨"在河道管理范围内，未经批准或者不按批准的作业范围和方式采砂、取土、采石、淘金的，县级以上河道主管机关除责令其恢复河道原状外，", "本分句依上下文确定的适用主体", "", "视情节轻重分别给予3000元以下罚款、没收违法所得的处罚", .choice⟩
theorem rule_4345d7e6c99b_33 (e : Evidence) :
    review check_4345d7e6c99b_33 e = outcome check_4345d7e6c99b_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_4345d7e6c99b_33.context = .yes ∧ e.party check_4345d7e6c99b_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4345d7e6c99b_33.action = .yes ∧ qualification check_4345d7e6c99b_33 e = .yes :=
  review_iff check_4345d7e6c99b_33 e
example : tests check_4345d7e6c99b_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第十四条（节选）　涉及消防业务的行业协会应当加强行业自律管理，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a2e0db76f97d_14 : Rule :=
  ⟨"本条适用范围与共同条件", "涉及消防业务的行业协会", "", "加强行业自律管理", .duty⟩
theorem rule_a2e0db76f97d_14 (e : Evidence) :
    review check_a2e0db76f97d_14 e = outcome check_a2e0db76f97d_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_14.context = .yes ∧ e.party check_a2e0db76f97d_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_14.action = .yes ∧ qualification check_a2e0db76f97d_14 e = .yes :=
  review_iff check_a2e0db76f97d_14 e
example : tests check_a2e0db76f97d_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第二十八条（节选）　不得在尚未竣工的建筑物内设置员工宿舍。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a2e0db76f97d_28 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在尚未竣工的建筑物内设置员工宿舍", .ban⟩
theorem rule_a2e0db76f97d_28 (e : Evidence) :
    review check_a2e0db76f97d_28 e = outcome check_a2e0db76f97d_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_28.context = .yes ∧ e.party check_a2e0db76f97d_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_28.action = .yes ∧ qualification check_a2e0db76f97d_28 e = .yes :=
  review_iff check_a2e0db76f97d_28 e
example : tests check_a2e0db76f97d_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第四十一条（节选）　禁止在建筑的公共门厅、疏散通道、电梯间、楼梯间、安全出口和消防车通道等公共区域停放电动自行车或者为其充电。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a2e0db76f97d_41 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在建筑的公共门厅、疏散通道、电梯间、楼梯间、安全出口和消防车通道等公共区域停放电动自行车或者为其充电", .ban⟩
theorem rule_a2e0db76f97d_41 (e : Evidence) :
    review check_a2e0db76f97d_41 e = outcome check_a2e0db76f97d_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2e0db76f97d_41.context = .yes ∧ e.party check_a2e0db76f97d_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2e0db76f97d_41.action = .yes ∧ qualification check_a2e0db76f97d_41 e = .yes :=
  review_iff check_a2e0db76f97d_41 e
example : tests check_a2e0db76f97d_41 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第十八条（节选）　禁止将未经无害化处理的废弃物混入生活垃圾或者其他废弃物中堆放及清运。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a50b22545b23_18 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "将未经无害化处理的废弃物混入生活垃圾或者其他废弃物中堆放及清运", .ban⟩
theorem rule_a50b22545b23_18 (e : Evidence) :
    review check_a50b22545b23_18 e = outcome check_a50b22545b23_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a50b22545b23_18.context = .yes ∧ e.party check_a50b22545b23_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a50b22545b23_18.action = .yes ∧ qualification check_a50b22545b23_18 e = .yes :=
  review_iff check_a50b22545b23_18 e
example : tests check_a50b22545b23_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区矿产资源勘查投入监督管理规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b4a7cb472999
原文节选
第八条（节选）　县级以上人民政府自然资源主管部门开展勘查投入监督检查工作，探矿权人应当予以配合并如实提供有关材料，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_55eebc574f1b_8 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门开展勘查投入监督检查工作，探矿权人", "本分句依上下文确定的适用主体", "", "予以配合并如实提供有关材料", .duty⟩
theorem rule_55eebc574f1b_8 (e : Evidence) :
    review check_55eebc574f1b_8 e = outcome check_55eebc574f1b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_55eebc574f1b_8.context = .yes ∧ e.party check_55eebc574f1b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_55eebc574f1b_8.action = .yes ∧ qualification check_55eebc574f1b_8 e = .yes :=
  review_iff check_55eebc574f1b_8 e
example : tests check_55eebc574f1b_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第二十九条（节选）　户籍所在地与现居住地不一致的，由现居住地公安机关负责动态管控，户籍所在地公安机关应当予以配合。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2931ddd6b3a4_29 : Rule :=
  ⟨"户籍所在地与现居住地不一致的，由现居住地公安机关负责动态管控", "户籍所在地公安机关", "", "予以配合", .duty⟩
theorem rule_2931ddd6b3a4_29 (e : Evidence) :
    review check_2931ddd6b3a4_29 e = outcome check_2931ddd6b3a4_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_2931ddd6b3a4_29.context = .yes ∧ e.party check_2931ddd6b3a4_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2931ddd6b3a4_29.action = .yes ∧ qualification check_2931ddd6b3a4_29 e = .yes :=
  review_iff check_2931ddd6b3a4_29 e
example : tests check_2931ddd6b3a4_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第五条（节选）　科普工作应当坚持科学精神，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_48693efb5448_5 : Rule :=
  ⟨"本条适用范围与共同条件", "科普工作", "", "坚持科学精神", .duty⟩
theorem rule_48693efb5448_5 (e : Evidence) :
    review check_48693efb5448_5 e = outcome check_48693efb5448_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_48693efb5448_5.context = .yes ∧ e.party check_48693efb5448_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48693efb5448_5.action = .yes ∧ qualification check_48693efb5448_5 e = .yes :=
  review_iff check_48693efb5448_5 e
example : tests check_48693efb5448_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第二十九条（节选）　拒不改正的，向本级人民政府报告，本级人民政府应当作出处理。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_48693efb5448_29 : Rule :=
  ⟨"拒不改正的，向本级人民政府报告", "本级人民政府", "", "作出处理", .duty⟩
theorem rule_48693efb5448_29 (e : Evidence) :
    review check_48693efb5448_29 e = outcome check_48693efb5448_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_48693efb5448_29.context = .yes ∧ e.party check_48693efb5448_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48693efb5448_29.action = .yes ∧ qualification check_48693efb5448_29 e = .yes :=
  review_iff check_48693efb5448_29 e
example : tests check_48693efb5448_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第十二条（节选）　未成年人的父母或者其他监护人应当合理使用并指导未成年人使用网络保护软件、智能终端产品等，防范未成年人接触危害或者可能影响其身心健康的网络信息，预防和干预未成年人沉迷网络。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d5b18d4c8fee_12 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "合理使用并指导未成年人使用网络保护软件、智能终端产品等，防范未成年人接触危害或者可能影响其身心健康的网络信息，预防和干预未成年人沉迷网络", .duty⟩
theorem rule_d5b18d4c8fee_12 (e : Evidence) :
    review check_d5b18d4c8fee_12 e = outcome check_d5b18d4c8fee_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5b18d4c8fee_12.context = .yes ∧ e.party check_d5b18d4c8fee_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5b18d4c8fee_12.action = .yes ∧ qualification check_d5b18d4c8fee_12 e = .yes :=
  review_iff check_d5b18d4c8fee_12 e
example : tests check_d5b18d4c8fee_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第二十三条（节选）　县级以上人民政府卫生健康行政部门指定的医疗机构、疾病预防控制机构、妇幼健康和计划生育技术服务机构，应当为自愿接受艾滋病咨询、检测的人员免费提供咨询、筛查检测服务，并向社会公布服务地址和联系方式。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ff72401dd178_23 : Rule :=
  ⟨"县级以上人民政府卫生健康行政部门指定的医疗机构、疾病预防控制机构、妇幼健康和计划生育技术服务机构，", "本分句依上下文确定的适用主体", "", "为自愿接受艾滋病咨询、检测的人员免费提供咨询、筛查检测服务，并向社会公布服务地址和联系方式", .duty⟩
theorem rule_ff72401dd178_23 (e : Evidence) :
    review check_ff72401dd178_23 e = outcome check_ff72401dd178_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff72401dd178_23.context = .yes ∧ e.party check_ff72401dd178_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff72401dd178_23.action = .yes ∧ qualification check_ff72401dd178_23 e = .yes :=
  review_iff check_ff72401dd178_23 e
example : tests check_ff72401dd178_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第二十六条（节选）　从事住宿、娱乐、休闲保健、美容美发等服务业的经营者，应当每年定期组织直接为顾客服务的工作人员进行包括艾滋病检测项目的健康检查，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ff72401dd178_26 : Rule :=
  ⟨"从事住宿、娱乐、休闲保健、美容美发等服务业的经营者，", "本分句依上下文确定的适用主体", "", "每年定期组织直接为顾客服务的工作人员进行包括艾滋病检测项目的健康检查", .duty⟩
theorem rule_ff72401dd178_26 (e : Evidence) :
    review check_ff72401dd178_26 e = outcome check_ff72401dd178_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff72401dd178_26.context = .yes ∧ e.party check_ff72401dd178_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff72401dd178_26.action = .yes ∧ qualification check_ff72401dd178_26 e = .yes :=
  review_iff check_ff72401dd178_26 e
example : tests check_ff72401dd178_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第三十五条（节选）　未经艾滋病检测或者艾滋病检测阳性的血浆，不得作为原料血浆投料生产。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ff72401dd178_35 : Rule :=
  ⟨"未经艾滋病检测或者艾滋病检测阳性的血浆，", "本分句依上下文确定的适用主体", "", "作为原料血浆投料生产", .ban⟩
theorem rule_ff72401dd178_35 (e : Evidence) :
    review check_ff72401dd178_35 e = outcome check_ff72401dd178_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff72401dd178_35.context = .yes ∧ e.party check_ff72401dd178_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff72401dd178_35.action = .yes ∧ qualification check_ff72401dd178_35 e = .yes :=
  review_iff check_ff72401dd178_35 e
example : tests check_ff72401dd178_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第二十条（节选）　不得在铁路线路管制空域内，擅自升放无人机等低空、慢速、小型航空器；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4dbc59060259_20 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在铁路线路管制空域内，擅自升放无人机等低空、慢速、小型航空器", .ban⟩
theorem rule_4dbc59060259_20 (e : Evidence) :
    review check_4dbc59060259_20 e = outcome check_4dbc59060259_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_4dbc59060259_20.context = .yes ∧ e.party check_4dbc59060259_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4dbc59060259_20.action = .yes ∧ qualification check_4dbc59060259_20 e = .yes :=
  review_iff check_4dbc59060259_20 e
example : tests check_4dbc59060259_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区防范和惩治网络传播虚假信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282664f268ed
原文节选
第七条（节选）　未经备案或者许可不得提供互联网信息服务。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9f36dea8153e_7 : Rule :=
  ⟨"未经备案或者许可", "本分句依上下文确定的适用主体", "", "提供互联网信息服务", .ban⟩
theorem rule_9f36dea8153e_7 (e : Evidence) :
    review check_9f36dea8153e_7 e = outcome check_9f36dea8153e_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f36dea8153e_7.context = .yes ∧ e.party check_9f36dea8153e_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f36dea8153e_7.action = .yes ∧ qualification check_9f36dea8153e_7 e = .yes :=
  review_iff check_9f36dea8153e_7 e
example : tests check_9f36dea8153e_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第二十条（节选）　贮存食品应当符合保证食品安全所需的温度、湿度等特殊要求。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_60dd0b435128_20 : Rule :=
  ⟨"贮存食品", "本分句依上下文确定的适用主体", "", "符合保证食品安全所需的温度、湿度等特殊要求", .duty⟩
theorem rule_60dd0b435128_20 (e : Evidence) :
    review check_60dd0b435128_20 e = outcome check_60dd0b435128_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_60dd0b435128_20.context = .yes ∧ e.party check_60dd0b435128_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60dd0b435128_20.action = .yes ∧ qualification check_60dd0b435128_20 e = .yes :=
  review_iff check_60dd0b435128_20 e
example : tests check_60dd0b435128_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第四十五条（节选）　在高速公路出口应当根据收费站货车通行量等因素，合理布设检测设备，对货运车辆进行抽查和复核。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_da3c012ad40b_45 : Rule :=
  ⟨"在高速公路出口", "本分句依上下文确定的适用主体", "", "根据收费站货车通行量等因素，合理布设检测设备，对货运车辆进行抽查和复核", .duty⟩
theorem rule_da3c012ad40b_45 (e : Evidence) :
    review check_da3c012ad40b_45 e = outcome check_da3c012ad40b_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_da3c012ad40b_45.context = .yes ∧ e.party check_da3c012ad40b_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da3c012ad40b_45.action = .yes ∧ qualification check_da3c012ad40b_45 e = .yes :=
  review_iff check_da3c012ad40b_45 e
example : tests check_da3c012ad40b_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第十五条（节选）　开发区管委会所属的工作机构受市人民政府有关部门委托，可以对管理中发现的违法行为依法予以行政处罚。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a07bc7351f03_15 : Rule :=
  ⟨"开发区管委会所属的工作机构受市人民政府有关部门委托，", "本分句依上下文确定的适用主体", "", "对管理中发现的违法行为依法予以行政处罚", .choice⟩
theorem rule_a07bc7351f03_15 (e : Evidence) :
    review check_a07bc7351f03_15 e = outcome check_a07bc7351f03_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_a07bc7351f03_15.context = .yes ∧ e.party check_a07bc7351f03_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a07bc7351f03_15.action = .yes ∧ qualification check_a07bc7351f03_15 e = .yes :=
  review_iff check_a07bc7351f03_15 e
example : tests check_a07bc7351f03_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
