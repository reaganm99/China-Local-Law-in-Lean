import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9591328b5
原文节选
第四条（节选）　继续教育必须坚持理论联系实际、按需施教、学用结合、讲求实效的原则。
适用语境与履行义务
-/
def check_580fd4d878e2_4 : Rule :=
  ⟨"继续教育", "继续教育", "", "坚持理论联系实际、按需施教、学用结合、讲求实效的原则", .duty⟩
theorem rule_580fd4d878e2_4 (e : Evidence) :
    review check_580fd4d878e2_4 e = outcome check_580fd4d878e2_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_580fd4d878e2_4.context = .yes ∧ e.party check_580fd4d878e2_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_580fd4d878e2_4.action = .yes ∧ qualification check_580fd4d878e2_4 e = .yes :=
  review_iff check_580fd4d878e2_4 e
example : tests check_580fd4d878e2_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9591328b5
原文节选
第五条（节选）　自治区人民政府人事行政部门应当根据经济发展和社会进步的要求，拟定自治区继续教育规划，报自治区人民政府批准后实施。
适用语境与履行义务
-/
def check_580fd4d878e2_5 : Rule :=
  ⟨"自治区人民政府人事行政部门", "自治区人民政府人事行政部门", "", "根据经济发展和社会进步的要求，拟定自治区继续教育规划，报自治区人民政府批准后实施", .duty⟩
theorem rule_580fd4d878e2_5 (e : Evidence) :
    review check_580fd4d878e2_5 e = outcome check_580fd4d878e2_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_580fd4d878e2_5.context = .yes ∧ e.party check_580fd4d878e2_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_580fd4d878e2_5.action = .yes ∧ qualification check_580fd4d878e2_5 e = .yes :=
  review_iff check_580fd4d878e2_5 e
example : tests check_580fd4d878e2_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9591328b5
原文节选
第十一条（节选）　从事继续教育的教师应当具有较高的理论水平、教学水平和丰富的实践经验。
适用语境与履行义务
-/
def check_580fd4d878e2_11 : Rule :=
  ⟨"从事继续教育的教师", "从事继续教育的教师", "", "具有较高的理论水平、教学水平和丰富的实践经验", .duty⟩
theorem rule_580fd4d878e2_11 (e : Evidence) :
    review check_580fd4d878e2_11 e = outcome check_580fd4d878e2_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_580fd4d878e2_11.context = .yes ∧ e.party check_580fd4d878e2_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_580fd4d878e2_11.action = .yes ∧ qualification check_580fd4d878e2_11 e = .yes :=
  review_iff check_580fd4d878e2_11 e
example : tests check_580fd4d878e2_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9591328b5
原文节选
第十二条（节选）　继续教育的内容应当具有针对性、实用性和先进性。
适用语境与履行义务
-/
def check_580fd4d878e2_12 : Rule :=
  ⟨"继续教育的内容", "继续教育的内容", "", "具有针对性、实用性和先进性", .duty⟩
theorem rule_580fd4d878e2_12 (e : Evidence) :
    review check_580fd4d878e2_12 e = outcome check_580fd4d878e2_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_580fd4d878e2_12.context = .yes ∧ e.party check_580fd4d878e2_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_580fd4d878e2_12.action = .yes ∧ qualification check_580fd4d878e2_12 e = .yes :=
  review_iff check_580fd4d878e2_12 e
example : tests check_580fd4d878e2_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9591328b5
原文节选
第十五条（节选）　人事行政部门会同有关行政主管部门，应当对各行业的专业技术人员完成继续教育的情况进行考核，并记入本人业务档案，作为年终考核的依据，晋升、报考专业技术资格、聘任、续聘专业技术职务的条件。
适用语境与履行义务
-/
def check_580fd4d878e2_15 : Rule :=
  ⟨"人事行政部门会同有关行政主管部门", "人事行政部门会同有关行政主管部门", "", "对各行业的专业技术人员完成继续教育的情况进行考核，并记入本人业务档案，作为年终考核的依据，晋升、报考专业技术资格、聘任、续聘专业技术职务的条件", .duty⟩
theorem rule_580fd4d878e2_15 (e : Evidence) :
    review check_580fd4d878e2_15 e = outcome check_580fd4d878e2_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_580fd4d878e2_15.context = .yes ∧ e.party check_580fd4d878e2_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_580fd4d878e2_15.action = .yes ∧ qualification check_580fd4d878e2_15 e = .yes :=
  review_iff check_580fd4d878e2_15 e
example : tests check_580fd4d878e2_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第十九条（节选）　自治区产品质量监督管理部门应当定期发布其监督抽查的产品质量状况的公告。
限定方式与履行义务
-/
def check_1b117e7da3da_19 : Rule :=
  ⟨"自治区产品质量监督管理部门", "自治区产品质量监督管理部门", "定期", "发布其监督抽查的产品质量状况的公告", .duty⟩
theorem rule_1b117e7da3da_19 (e : Evidence) :
    review check_1b117e7da3da_19 e = outcome check_1b117e7da3da_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b117e7da3da_19.context = .yes ∧ e.party check_1b117e7da3da_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b117e7da3da_19.action = .yes ∧ qualification check_1b117e7da3da_19 e = .yes :=
  review_iff check_1b117e7da3da_19 e
example : tests check_1b117e7da3da_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第二十四条（节选）　生产者、销售者应当对其生产、销售的产品质量和性能指标负责。
适用语境与履行义务
-/
def check_1b117e7da3da_24 : Rule :=
  ⟨"生产者、销售者", "生产者、销售者", "", "对其生产、销售的产品质量和性能指标负责", .duty⟩
theorem rule_1b117e7da3da_24 (e : Evidence) :
    review check_1b117e7da3da_24 e = outcome check_1b117e7da3da_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b117e7da3da_24.context = .yes ∧ e.party check_1b117e7da3da_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b117e7da3da_24.action = .yes ∧ qualification check_1b117e7da3da_24 e = .yes :=
  review_iff check_1b117e7da3da_24 e
example : tests check_1b117e7da3da_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第二十八条（节选）　生产者、销售者不得在广告发布活动中对产品质量作虚假宣传，欺骗和误导消费者。
适用语境与禁止行为
-/
def check_1b117e7da3da_28 : Rule :=
  ⟨"生产者、销售者", "生产者、销售者", "", "在广告发布活动中对产品质量作虚假宣传，欺骗和误导消费者", .ban⟩
theorem rule_1b117e7da3da_28 (e : Evidence) :
    review check_1b117e7da3da_28 e = outcome check_1b117e7da3da_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b117e7da3da_28.context = .yes ∧ e.party check_1b117e7da3da_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b117e7da3da_28.action = .yes ∧ qualification check_1b117e7da3da_28 e = .yes :=
  review_iff check_1b117e7da3da_28 e
example : tests check_1b117e7da3da_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第二十九条（节选）　对产品质量达不到强制性标准，失去使用价值或者有害人身健康和危及人身、财产安全的产品，应当予以销毁或者作必要的技术处理。
适用语境与履行义务
-/
def check_1b117e7da3da_29 : Rule :=
  ⟨"对产品质量达不到强制性标准，失去使用价值或者有害人身健康和危及人身、财产安全的产品", "对产品质量达不到强制性标准，失去使用价值或者有害人身健康和危及人身、财产安全的产品", "", "予以销毁或者作必要的技术处理", .duty⟩
theorem rule_1b117e7da3da_29 (e : Evidence) :
    review check_1b117e7da3da_29 e = outcome check_1b117e7da3da_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b117e7da3da_29.context = .yes ∧ e.party check_1b117e7da3da_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b117e7da3da_29.action = .yes ∧ qualification check_1b117e7da3da_29 e = .yes :=
  review_iff check_1b117e7da3da_29 e
example : tests check_1b117e7da3da_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会公示地方性法规草案规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c539a2ee77e0
原文节选
第九条（节选）　自治区人大法制委员会在审议地方性法规草案时，应当将公示报告连同自治区人大常委会组成人员以及其他有关方面对法规草案的意见、建议，作为提出地方性法规草案修改稿以及审议结果报告的重要依据。
适用语境与履行义务
-/
def check_400a51e4ba9e_9 : Rule :=
  ⟨"自治区人大法制委员会在审议地方性法规草案时", "自治区人大法制委员会在审议地方性法规草案时", "", "将公示报告连同自治区人大常委会组成人员以及其他有关方面对法规草案的意见、建议，作为提出地方性法规草案修改稿以及审议结果报告的重要依据", .duty⟩
theorem rule_400a51e4ba9e_9 (e : Evidence) :
    review check_400a51e4ba9e_9 e = outcome check_400a51e4ba9e_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_400a51e4ba9e_9.context = .yes ∧ e.party check_400a51e4ba9e_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_400a51e4ba9e_9.action = .yes ∧ qualification check_400a51e4ba9e_9 e = .yes :=
  review_iff check_400a51e4ba9e_9 e
example : tests check_400a51e4ba9e_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834
原文节选
第七条（节选）　提请常委会审议的同一地方性法规草案，法制委员会和各工作委员会可以根据需要，联合举行立法听证会。
适用语境与选择办理
-/
def check_56df9d197ce4_7 : Rule :=
  ⟨"提请常委会审议的同一地方性法规草案", "法制委员会和各工作委员会", "", "根据需要，联合举行立法听证会", .choice⟩
theorem rule_56df9d197ce4_7 (e : Evidence) :
    review check_56df9d197ce4_7 e = outcome check_56df9d197ce4_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_56df9d197ce4_7.context = .yes ∧ e.party check_56df9d197ce4_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56df9d197ce4_7.action = .yes ∧ qualification check_56df9d197ce4_7 e = .yes :=
  review_iff check_56df9d197ce4_7 e
example : tests check_56df9d197ce4_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834
原文节选
第十四条（节选）　听证机构在确定陈述人名单后，应当在举行立法听证会五日前通知陈述人，并将有关法规草案文本、说明和参阅材料提供给陈述人。
适用语境与履行义务
-/
def check_56df9d197ce4_14 : Rule :=
  ⟨"听证机构在确定陈述人名单后", "听证机构在确定陈述人名单后", "", "在举行立法听证会五日前通知陈述人，并将有关法规草案文本、说明和参阅材料提供给陈述人", .duty⟩
theorem rule_56df9d197ce4_14 (e : Evidence) :
    review check_56df9d197ce4_14 e = outcome check_56df9d197ce4_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_56df9d197ce4_14.context = .yes ∧ e.party check_56df9d197ce4_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56df9d197ce4_14.action = .yes ∧ qualification check_56df9d197ce4_14 e = .yes :=
  review_iff check_56df9d197ce4_14 e
example : tests check_56df9d197ce4_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834
原文节选
第十五条（节选）　陈述人参加立法听证会，其所在单位、组织应当支持。
适用语境与履行义务
-/
def check_56df9d197ce4_15 : Rule :=
  ⟨"陈述人参加立法听证会", "其所在单位、组织", "", "支持", .duty⟩
theorem rule_56df9d197ce4_15 (e : Evidence) :
    review check_56df9d197ce4_15 e = outcome check_56df9d197ce4_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_56df9d197ce4_15.context = .yes ∧ e.party check_56df9d197ce4_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56df9d197ce4_15.action = .yes ∧ qualification check_56df9d197ce4_15 e = .yes :=
  review_iff check_56df9d197ce4_15 e
example : tests check_56df9d197ce4_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834
原文节选
第十八条（节选）　举行立法听证会时，陈述人应当按照听证机构事先确定的发言顺序和发言时间发言。
适用语境与履行义务
-/
def check_56df9d197ce4_18 : Rule :=
  ⟨"举行立法听证会时", "陈述人", "", "按照听证机构事先确定的发言顺序和发言时间发言", .duty⟩
theorem rule_56df9d197ce4_18 (e : Evidence) :
    review check_56df9d197ce4_18 e = outcome check_56df9d197ce4_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_56df9d197ce4_18.context = .yes ∧ e.party check_56df9d197ce4_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56df9d197ce4_18.action = .yes ∧ qualification check_56df9d197ce4_18 e = .yes :=
  review_iff check_56df9d197ce4_18 e
example : tests check_56df9d197ce4_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第二十一条（节选）　自治区行政事业性收费应当依法设立。
限定方式与履行义务
-/
def check_3496d91579d0_21 : Rule :=
  ⟨"自治区行政事业性收费", "自治区行政事业性收费", "依法", "设立", .duty⟩
theorem rule_3496d91579d0_21 (e : Evidence) :
    review check_3496d91579d0_21 e = outcome check_3496d91579d0_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_3496d91579d0_21.context = .yes ∧ e.party check_3496d91579d0_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3496d91579d0_21.action = .yes ∧ qualification check_3496d91579d0_21 e = .yes :=
  review_iff check_3496d91579d0_21 e
example : tests check_3496d91579d0_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第二十一条（节选）　自治区人民政府及其有关部门应当发挥融资服务平台作用，共享企业注册登记、行政许可、行政处罚以及征信服务、纳税和社会保险等信息，为企业融资提供便利。
适用语境与履行义务
-/
def check_5c38f80eb4a8_21 : Rule :=
  ⟨"自治区人民政府及其有关部门", "自治区人民政府及其有关部门", "", "发挥融资服务平台作用，共享企业注册登记、行政许可、行政处罚以及征信服务、纳税和社会保险等信息，为企业融资提供便利", .duty⟩
theorem rule_5c38f80eb4a8_21 (e : Evidence) :
    review check_5c38f80eb4a8_21 e = outcome check_5c38f80eb4a8_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c38f80eb4a8_21.context = .yes ∧ e.party check_5c38f80eb4a8_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c38f80eb4a8_21.action = .yes ∧ qualification check_5c38f80eb4a8_21 e = .yes :=
  review_iff check_5c38f80eb4a8_21 e
example : tests check_5c38f80eb4a8_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第九条（节选）　经营者从事经营活动应当悬挂营业执照。
适用语境与履行义务
-/
def check_3bcca7453f14_9 : Rule :=
  ⟨"经营者从事经营活动", "经营者从事经营活动", "", "悬挂营业执照", .duty⟩
theorem rule_3bcca7453f14_9 (e : Evidence) :
    review check_3bcca7453f14_9 e = outcome check_3bcca7453f14_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_3bcca7453f14_9.context = .yes ∧ e.party check_3bcca7453f14_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3bcca7453f14_9.action = .yes ∧ qualification check_3bcca7453f14_9 e = .yes :=
  review_iff check_3bcca7453f14_9 e
example : tests check_3bcca7453f14_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第二十二条（节选）　县级以上行政区域应当设立消费者协会。
适用语境与履行义务
-/
def check_3bcca7453f14_22 : Rule :=
  ⟨"县级以上行政区域", "县级以上行政区域", "", "设立消费者协会", .duty⟩
theorem rule_3bcca7453f14_22 (e : Evidence) :
    review check_3bcca7453f14_22 e = outcome check_3bcca7453f14_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_3bcca7453f14_22.context = .yes ∧ e.party check_3bcca7453f14_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3bcca7453f14_22.action = .yes ∧ qualification check_3bcca7453f14_22 e = .yes :=
  review_iff check_3bcca7453f14_22 e
example : tests check_3bcca7453f14_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区公民举报保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de897e1d51
原文节选
第四条（节选）　举报人可以采用信函、电话、面述或其他方便的形式举报。
适用语境与选择办理
-/
def check_f69ec1744fd5_4 : Rule :=
  ⟨"举报人", "举报人", "", "采用信函、电话、面述或其他方便的形式举报", .choice⟩
theorem rule_f69ec1744fd5_4 (e : Evidence) :
    review check_f69ec1744fd5_4 e = outcome check_f69ec1744fd5_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_f69ec1744fd5_4.context = .yes ∧ e.party check_f69ec1744fd5_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f69ec1744fd5_4.action = .yes ∧ qualification check_f69ec1744fd5_4 e = .yes :=
  review_iff check_f69ec1744fd5_4 e
example : tests check_f69ec1744fd5_4 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区公民举报保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de897e1d51
原文节选
第六条（节选）　办理举报案件中，不得将举报人的有关情况泄露给被举报单位、被举报人及其亲属和与案件有关的人员。
适用语境与禁止行为
-/
def check_f69ec1744fd5_6 : Rule :=
  ⟨"办理举报案件中", "办理举报案件中", "", "将举报人的有关情况泄露给被举报单位、被举报人及其亲属和与案件有关的人员", .ban⟩
theorem rule_f69ec1744fd5_6 (e : Evidence) :
    review check_f69ec1744fd5_6 e = outcome check_f69ec1744fd5_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f69ec1744fd5_6.context = .yes ∧ e.party check_f69ec1744fd5_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f69ec1744fd5_6.action = .yes ∧ qualification check_f69ec1744fd5_6 e = .yes :=
  review_iff check_f69ec1744fd5_6 e
example : tests check_f69ec1744fd5_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区公民举报保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de897e1d51
原文节选
第十条（节选）　任何单位和个人不得以任何借口和手段阻止举报或对举报人进行打击报复。
适用语境与禁止行为
-/
def check_f69ec1744fd5_10 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "以任何借口和手段阻止举报或对举报人进行打击报复", .ban⟩
theorem rule_f69ec1744fd5_10 (e : Evidence) :
    review check_f69ec1744fd5_10 e = outcome check_f69ec1744fd5_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_f69ec1744fd5_10.context = .yes ∧ e.party check_f69ec1744fd5_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f69ec1744fd5_10.action = .yes ∧ qualification check_f69ec1744fd5_10 e = .yes :=
  review_iff check_f69ec1744fd5_10 e
example : tests check_f69ec1744fd5_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区公民举报保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de897e1d51
原文节选
第十六条（节选）　未经举报人同意，不得在新闻报道或其他场合公开举报人的姓名、单位、住址及有关情况。
适用语境与禁止行为
-/
def check_f69ec1744fd5_16 : Rule :=
  ⟨"未经举报人同意", "未经举报人同意", "", "在新闻报道或其他场合公开举报人的姓名、单位、住址及有关情况", .ban⟩
theorem rule_f69ec1744fd5_16 (e : Evidence) :
    review check_f69ec1744fd5_16 e = outcome check_f69ec1744fd5_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_f69ec1744fd5_16.context = .yes ∧ e.party check_f69ec1744fd5_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f69ec1744fd5_16.action = .yes ∧ qualification check_f69ec1744fd5_16 e = .yes :=
  review_iff check_f69ec1744fd5_16 e
example : tests check_f69ec1744fd5_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第十一条（节选）　自治区人民政府农业机械行政主管部门应当会同有关部门根据自治区农业机械化发展规划，适时确定、公布自治区支持、推广的农业机械产品目录。
适用语境与履行义务
-/
def check_7e82613b92be_11 : Rule :=
  ⟨"自治区人民政府农业机械行政主管部门", "自治区人民政府农业机械行政主管部门", "", "会同有关部门根据自治区农业机械化发展规划，适时确定、公布自治区支持、推广的农业机械产品目录", .duty⟩
theorem rule_7e82613b92be_11 (e : Evidence) :
    review check_7e82613b92be_11 e = outcome check_7e82613b92be_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e82613b92be_11.context = .yes ∧ e.party check_7e82613b92be_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e82613b92be_11.action = .yes ∧ qualification check_7e82613b92be_11 e = .yes :=
  review_iff check_7e82613b92be_11 e
example : tests check_7e82613b92be_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第十八条（节选）　县级以上人民政府农业机械行政主管部门，应当向社会公布农业机械质量监督电话、监督信箱或者网站，方便投诉。
适用语境与履行义务
-/
def check_7e82613b92be_18 : Rule :=
  ⟨"县级以上人民政府农业机械行政主管部门", "县级以上人民政府农业机械行政主管部门", "", "向社会公布农业机械质量监督电话、监督信箱或者网站，方便投诉", .duty⟩
theorem rule_7e82613b92be_18 (e : Evidence) :
    review check_7e82613b92be_18 e = outcome check_7e82613b92be_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e82613b92be_18.context = .yes ∧ e.party check_7e82613b92be_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e82613b92be_18.action = .yes ∧ qualification check_7e82613b92be_18 e = .yes :=
  review_iff check_7e82613b92be_18 e
example : tests check_7e82613b92be_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第十八条（节选）　提前通知期最长不得超过六个月。
适用语境与禁止行为
-/
def check_99e644f36e45_18 : Rule :=
  ⟨"提前通知期最长", "提前通知期最长", "", "超过六个月", .ban⟩
theorem rule_99e644f36e45_18 (e : Evidence) :
    review check_99e644f36e45_18 e = outcome check_99e644f36e45_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_99e644f36e45_18.context = .yes ∧ e.party check_99e644f36e45_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99e644f36e45_18.action = .yes ∧ qualification check_99e644f36e45_18 e = .yes :=
  review_iff check_99e644f36e45_18 e
example : tests check_99e644f36e45_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第二十条（节选）　劳动合同当事人应当全面履行劳动合同。
限定方式与履行义务
-/
def check_99e644f36e45_20 : Rule :=
  ⟨"劳动合同当事人", "劳动合同当事人", "全面", "履行劳动合同", .duty⟩
theorem rule_99e644f36e45_20 (e : Evidence) :
    review check_99e644f36e45_20 e = outcome check_99e644f36e45_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_99e644f36e45_20.context = .yes ∧ e.party check_99e644f36e45_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99e644f36e45_20.action = .yes ∧ qualification check_99e644f36e45_20 e = .yes :=
  review_iff check_99e644f36e45_20 e
example : tests check_99e644f36e45_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第二十五条（节选）　在劳动合同有效期内，经劳动合同当事人协商一致，可以变更劳动合同的相关内容。
适用语境与选择办理
-/
def check_99e644f36e45_25 : Rule :=
  ⟨"在劳动合同有效期内，经劳动合同当事人协商一致", "在劳动合同有效期内，经劳动合同当事人协商一致", "", "变更劳动合同的相关内容", .choice⟩
theorem rule_99e644f36e45_25 (e : Evidence) :
    review check_99e644f36e45_25 e = outcome check_99e644f36e45_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_99e644f36e45_25.context = .yes ∧ e.party check_99e644f36e45_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99e644f36e45_25.action = .yes ∧ qualification check_99e644f36e45_25 e = .yes :=
  review_iff check_99e644f36e45_25 e
example : tests check_99e644f36e45_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第二十八条（节选）　解除劳动合同应当签订协议，劳动合同当事人各执一份。
适用语境与履行义务
-/
def check_99e644f36e45_28 : Rule :=
  ⟨"解除劳动合同", "解除劳动合同", "", "签订协议，劳动合同当事人各执一份", .duty⟩
theorem rule_99e644f36e45_28 (e : Evidence) :
    review check_99e644f36e45_28 e = outcome check_99e644f36e45_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_99e644f36e45_28.context = .yes ∧ e.party check_99e644f36e45_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99e644f36e45_28.action = .yes ∧ qualification check_99e644f36e45_28 e = .yes :=
  review_iff check_99e644f36e45_28 e
example : tests check_99e644f36e45_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第四十五条（节选）　非全日制劳动者可以参加基本养老保险。
适用语境与选择办理
-/
def check_99e644f36e45_45 : Rule :=
  ⟨"非全日制劳动者", "非全日制劳动者", "", "参加基本养老保险", .choice⟩
theorem rule_99e644f36e45_45 (e : Evidence) :
    review check_99e644f36e45_45 e = outcome check_99e644f36e45_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_99e644f36e45_45.context = .yes ∧ e.party check_99e644f36e45_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99e644f36e45_45.action = .yes ∧ qualification check_99e644f36e45_45 e = .yes :=
  review_iff check_99e644f36e45_45 e
example : tests check_99e644f36e45_45 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第三条（节选）　经营者在商品交易中，应当遵循自愿、平等、公平、诚实信用的原则，遵守公认的商业道德。
适用语境与履行义务
-/
def check_3d6bc906a97c_3 : Rule :=
  ⟨"经营者在商品交易中", "经营者在商品交易中", "", "遵循自愿、平等、公平、诚实信用的原则，遵守公认的商业道德", .duty⟩
theorem rule_3d6bc906a97c_3 (e : Evidence) :
    review check_3d6bc906a97c_3 e = outcome check_3d6bc906a97c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d6bc906a97c_3.context = .yes ∧ e.party check_3d6bc906a97c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d6bc906a97c_3.action = .yes ∧ qualification check_3d6bc906a97c_3 e = .yes :=
  review_iff check_3d6bc906a97c_3 e
example : tests check_3d6bc906a97c_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第九条（节选）　经营者不得利用广告或者其他方法，对商品的价格、质量、等级、制作成分、性能、用途、有效期限、生产者、产地、售前售后服务等作引人误解的虚假宣传。
适用语境与禁止行为
-/
def check_3d6bc906a97c_9 : Rule :=
  ⟨"经营者", "经营者", "", "利用广告或者其他方法，对商品的价格、质量、等级、制作成分、性能、用途、有效期限、生产者、产地、售前售后服务等作引人误解的虚假宣传", .ban⟩
theorem rule_3d6bc906a97c_9 (e : Evidence) :
    review check_3d6bc906a97c_9 e = outcome check_3d6bc906a97c_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d6bc906a97c_9.context = .yes ∧ e.party check_3d6bc906a97c_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d6bc906a97c_9.action = .yes ∧ qualification check_3d6bc906a97c_9 e = .yes :=
  review_iff check_3d6bc906a97c_9 e
example : tests check_3d6bc906a97c_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第十三条（节选）　经营者不得擅自使用他人的姓名或者企业名称及代表其名称的文字、图案、符号，引人误认为是他人的商品。
适用语境与禁止行为
-/
def check_3d6bc906a97c_13 : Rule :=
  ⟨"经营者", "经营者", "", "擅自使用他人的姓名或者企业名称及代表其名称的文字、图案、符号，引人误认为是他人的商品", .ban⟩
theorem rule_3d6bc906a97c_13 (e : Evidence) :
    review check_3d6bc906a97c_13 e = outcome check_3d6bc906a97c_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d6bc906a97c_13.context = .yes ∧ e.party check_3d6bc906a97c_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d6bc906a97c_13.action = .yes ∧ qualification check_3d6bc906a97c_13 e = .yes :=
  review_iff check_3d6bc906a97c_13 e
example : tests check_3d6bc906a97c_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第十五条（节选）　经营者不得捏造、散布虚伪事实损害竞争对手的商业信誉、商品声誉。
适用语境与禁止行为
-/
def check_3d6bc906a97c_15 : Rule :=
  ⟨"经营者", "经营者", "", "捏造、散布虚伪事实损害竞争对手的商业信誉、商品声誉", .ban⟩
theorem rule_3d6bc906a97c_15 (e : Evidence) :
    review check_3d6bc906a97c_15 e = outcome check_3d6bc906a97c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d6bc906a97c_15.context = .yes ∧ e.party check_3d6bc906a97c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d6bc906a97c_15.action = .yes ∧ qualification check_3d6bc906a97c_15 e = .yes :=
  review_iff check_3d6bc906a97c_15 e
example : tests check_3d6bc906a97c_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第十九条（节选）　经营者销售商品，不得违背购买者的意愿，搭售商品或者附加不合理条件。
适用语境与禁止行为
-/
def check_3d6bc906a97c_19 : Rule :=
  ⟨"经营者销售商品", "经营者销售商品", "", "违背购买者的意愿，搭售商品或者附加不合理条件", .ban⟩
theorem rule_3d6bc906a97c_19 (e : Evidence) :
    review check_3d6bc906a97c_19 e = outcome check_3d6bc906a97c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d6bc906a97c_19.context = .yes ∧ e.party check_3d6bc906a97c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d6bc906a97c_19.action = .yes ∧ qualification check_3d6bc906a97c_19 e = .yes :=
  review_iff check_3d6bc906a97c_19 e
example : tests check_3d6bc906a97c_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第二十条（节选）　经营者不得利用有奖销售的手段推销质次价高的商品。
适用语境与禁止行为
-/
def check_3d6bc906a97c_20 : Rule :=
  ⟨"经营者", "经营者", "", "利用有奖销售的手段推销质次价高的商品", .ban⟩
theorem rule_3d6bc906a97c_20 (e : Evidence) :
    review check_3d6bc906a97c_20 e = outcome check_3d6bc906a97c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d6bc906a97c_20.context = .yes ∧ e.party check_3d6bc906a97c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d6bc906a97c_20.action = .yes ∧ qualification check_3d6bc906a97c_20 e = .yes :=
  review_iff check_3d6bc906a97c_20 e
example : tests check_3d6bc906a97c_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第二十二条（节选）　经营者不得采用财物或者其他手段进行贿赂以销售或者购买商品。
适用语境与禁止行为
-/
def check_3d6bc906a97c_22 : Rule :=
  ⟨"经营者", "经营者", "", "采用财物或者其他手段进行贿赂以销售或者购买商品", .ban⟩
theorem rule_3d6bc906a97c_22 (e : Evidence) :
    review check_3d6bc906a97c_22 e = outcome check_3d6bc906a97c_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d6bc906a97c_22.context = .yes ∧ e.party check_3d6bc906a97c_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d6bc906a97c_22.action = .yes ∧ qualification check_3d6bc906a97c_22 e = .yes :=
  review_iff check_3d6bc906a97c_22 e
example : tests check_3d6bc906a97c_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第二十五条（节选）　村卫生所（室）的乡村医生应当掌握一定的中医基本知识和处理常见病、多发病的中医诊疗技术。
适用语境与履行义务
-/
def check_b10012f1c9bd_25 : Rule :=
  ⟨"村卫生所（室）的乡村医生", "村卫生所（室）的乡村医生", "", "掌握一定的中医基本知识和处理常见病、多发病的中医诊疗技术", .duty⟩
theorem rule_b10012f1c9bd_25 (e : Evidence) :
    review check_b10012f1c9bd_25 e = outcome check_b10012f1c9bd_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_b10012f1c9bd_25.context = .yes ∧ e.party check_b10012f1c9bd_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b10012f1c9bd_25.action = .yes ∧ qualification check_b10012f1c9bd_25 e = .yes :=
  review_iff check_b10012f1c9bd_25 e
example : tests check_b10012f1c9bd_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第五十八条（节选）　土地所有权人对退出宅基地的农村村民应当给予公平、合理的补偿。
适用语境与履行义务
-/
def check_ff1f1d0a0ad6_58 : Rule :=
  ⟨"土地所有权人对退出宅基地的农村村民", "土地所有权人对退出宅基地的农村村民", "", "给予公平、合理的补偿", .duty⟩
theorem rule_ff1f1d0a0ad6_58 (e : Evidence) :
    review check_ff1f1d0a0ad6_58 e = outcome check_ff1f1d0a0ad6_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff1f1d0a0ad6_58.context = .yes ∧ e.party check_ff1f1d0a0ad6_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff1f1d0a0ad6_58.action = .yes ∧ qualification check_ff1f1d0a0ad6_58 e = .yes :=
  review_iff check_ff1f1d0a0ad6_58 e
example : tests check_ff1f1d0a0ad6_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第八条（节选）　各级人民政府对在基本农田保护管理工作中取得显著成绩的单位和个人，应当给予奖励。
适用语境与履行义务
-/
def check_8cc958491582_8 : Rule :=
  ⟨"各级人民政府对在基本农田保护管理工作中取得显著成绩的单位和个人", "各级人民政府对在基本农田保护管理工作中取得显著成绩的单位和个人", "", "给予奖励", .duty⟩
theorem rule_8cc958491582_8 (e : Evidence) :
    review check_8cc958491582_8 e = outcome check_8cc958491582_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cc958491582_8.context = .yes ∧ e.party check_8cc958491582_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cc958491582_8.action = .yes ∧ qualification check_8cc958491582_8 e = .yes :=
  review_iff check_8cc958491582_8 e
example : tests check_8cc958491582_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第十四条（节选）　划定基本农田保护区应当严格执行国家技术规程。
限定方式与履行义务
-/
def check_8cc958491582_14 : Rule :=
  ⟨"划定基本农田保护区", "划定基本农田保护区", "严格", "执行国家技术规程", .duty⟩
theorem rule_8cc958491582_14 (e : Evidence) :
    review check_8cc958491582_14 e = outcome check_8cc958491582_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cc958491582_14.context = .yes ∧ e.party check_8cc958491582_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cc958491582_14.action = .yes ∧ qualification check_8cc958491582_14 e = .yes :=
  review_iff check_8cc958491582_14 e
example : tests check_8cc958491582_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第十六条（节选）　划定基本农田保护区时，不得改变土地承包者的承包经营权。
适用语境与禁止行为
-/
def check_8cc958491582_16 : Rule :=
  ⟨"划定基本农田保护区时", "划定基本农田保护区时", "", "改变土地承包者的承包经营权", .ban⟩
theorem rule_8cc958491582_16 (e : Evidence) :
    review check_8cc958491582_16 e = outcome check_8cc958491582_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cc958491582_16.context = .yes ∧ e.party check_8cc958491582_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cc958491582_16.action = .yes ∧ qualification check_8cc958491582_16 e = .yes :=
  review_iff check_8cc958491582_16 e
example : tests check_8cc958491582_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第三十一条（节选）　县级以上人民政府农业行政主管部门应当建立基本农田地力与施肥效益长期定位监测网点，定期向本级人民政府提出相应的地力保护措施和基本农田地力变化状况报告，并为农业生产经营组织和基本农田承包经营者提供新技术和施肥技术服务。
适用语境与履行义务
-/
def check_8cc958491582_31 : Rule :=
  ⟨"县级以上人民政府农业行政主管部门", "县级以上人民政府农业行政主管部门", "", "建立基本农田地力与施肥效益长期定位监测网点，定期向本级人民政府提出相应的地力保护措施和基本农田地力变化状况报告，并为农业生产经营组织和基本农田承包经营者提供新技术和施肥技术服务", .duty⟩
theorem rule_8cc958491582_31 (e : Evidence) :
    review check_8cc958491582_31 e = outcome check_8cc958491582_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cc958491582_31.context = .yes ∧ e.party check_8cc958491582_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cc958491582_31.action = .yes ∧ qualification check_8cc958491582_31 e = .yes :=
  review_iff check_8cc958491582_31 e
example : tests check_8cc958491582_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第三十二条（节选）　县级以上人民政府农业行政主管部门应当会同同级人民政府环境保护行政主管部门对基本农田环境污染进行监测与评价，并定期向本级人民政府提出基本农田环境质量与发展趋势的报告。
适用语境与履行义务
-/
def check_8cc958491582_32 : Rule :=
  ⟨"县级以上人民政府农业行政主管部门", "县级以上人民政府农业行政主管部门", "", "会同同级人民政府环境保护行政主管部门对基本农田环境污染进行监测与评价，并定期向本级人民政府提出基本农田环境质量与发展趋势的报告", .duty⟩
theorem rule_8cc958491582_32 (e : Evidence) :
    review check_8cc958491582_32 e = outcome check_8cc958491582_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cc958491582_32.context = .yes ∧ e.party check_8cc958491582_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cc958491582_32.action = .yes ∧ qualification check_8cc958491582_32 e = .yes :=
  review_iff check_8cc958491582_32 e
example : tests check_8cc958491582_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第四十二条（节选）　在大气污染防治重点区域或者重污染天气集中出现的季节，县级以上人民政府可以组织错峰生产。
适用语境与选择办理
-/
def check_693667c12bda_42 : Rule :=
  ⟨"在大气污染防治重点区域或者重污染天气集中出现的季节", "县级以上人民政府", "", "组织错峰生产", .choice⟩
theorem rule_693667c12bda_42 (e : Evidence) :
    review check_693667c12bda_42 e = outcome check_693667c12bda_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_693667c12bda_42.context = .yes ∧ e.party check_693667c12bda_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_693667c12bda_42.action = .yes ∧ qualification check_693667c12bda_42 e = .yes :=
  review_iff check_693667c12bda_42 e
example : tests check_693667c12bda_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第五十条（节选）　公民不得同时担任两个以上无隶属关系的行政区域的人民代表大会代表。
适用语境与禁止行为
-/
def check_da67b11b6fa3_50 : Rule :=
  ⟨"公民", "公民", "", "同时担任两个以上无隶属关系的行政区域的人民代表大会代表", .ban⟩
theorem rule_da67b11b6fa3_50 (e : Evidence) :
    review check_da67b11b6fa3_50 e = outcome check_da67b11b6fa3_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_da67b11b6fa3_50.context = .yes ∧ e.party check_da67b11b6fa3_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da67b11b6fa3_50.action = .yes ∧ qualification check_da67b11b6fa3_50 e = .yes :=
  review_iff check_da67b11b6fa3_50 e
example : tests check_da67b11b6fa3_50 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第六十一条（节选）　对有本细则第六十条所列违法行为的人，任何公民都有权检举或者向司法机关提出控告。
适用语境与行使权利
-/
def check_da67b11b6fa3_61 : Rule :=
  ⟨"对有本细则第六十条所列违法行为的人", "任何公民都", "", "检举或者向司法机关提出控告", .right⟩
theorem rule_da67b11b6fa3_61 (e : Evidence) :
    review check_da67b11b6fa3_61 e = outcome check_da67b11b6fa3_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_da67b11b6fa3_61.context = .yes ∧ e.party check_da67b11b6fa3_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da67b11b6fa3_61.action = .yes ∧ qualification check_da67b11b6fa3_61 e = .yes :=
  review_iff check_da67b11b6fa3_61 e
example : tests check_da67b11b6fa3_61 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第十三条（节选）　各级国家农业技术推广机构的人员构成应当以农业技术专业人员为主。
适用语境与履行义务
-/
def check_70da0b228b39_13 : Rule :=
  ⟨"各级国家农业技术推广机构的人员构成", "各级国家农业技术推广机构的人员构成", "", "以农业技术专业人员为主", .duty⟩
theorem rule_70da0b228b39_13 (e : Evidence) :
    review check_70da0b228b39_13 e = outcome check_70da0b228b39_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_70da0b228b39_13.context = .yes ∧ e.party check_70da0b228b39_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70da0b228b39_13.action = .yes ∧ qualification check_70da0b228b39_13 e = .yes :=
  review_iff check_70da0b228b39_13 e
example : tests check_70da0b228b39_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第三十一条（节选）　国家农业技术推广机构以外的单位的财产、资金和取得的合法收益受法律保护，任何单位和个人不得平调、挪用和侵占。
适用语境与禁止行为
-/
def check_70da0b228b39_31 : Rule :=
  ⟨"国家农业技术推广机构以外的单位的财产、资金和取得的合法收益受法律保护", "任何单位和个人", "", "平调、挪用和侵占", .ban⟩
theorem rule_70da0b228b39_31 (e : Evidence) :
    review check_70da0b228b39_31 e = outcome check_70da0b228b39_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_70da0b228b39_31.context = .yes ∧ e.party check_70da0b228b39_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70da0b228b39_31.action = .yes ∧ qualification check_70da0b228b39_31 e = .yes :=
  review_iff check_70da0b228b39_31 e
example : tests check_70da0b228b39_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第四条（节选）　国家机关、社会团体、企业事业单位、基层群众自治组织，应当对归侨、侨眷给予关心和扶助，维护其合法权益。
适用语境与履行义务
-/
def check_a65552261a7d_4 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位、基层群众自治组织", "国家机关、社会团体、企业事业单位、基层群众自治组织", "", "对归侨、侨眷给予关心和扶助，维护其合法权益", .duty⟩
theorem rule_a65552261a7d_4 (e : Evidence) :
    review check_a65552261a7d_4 e = outcome check_a65552261a7d_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_a65552261a7d_4.context = .yes ∧ e.party check_a65552261a7d_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a65552261a7d_4.action = .yes ∧ qualification check_a65552261a7d_4 e = .yes :=
  review_iff check_a65552261a7d_4 e
example : tests check_a65552261a7d_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第八条（节选）　归侨、侨眷为促进自治区改革开放和现代化建设，发展对外友好关系与合作交流，在引进资金、技术、人才、设备，商品出口，劳务输出，举办公益事业等方面做出突出贡献的，各级人民政府应当给予表彰和奖励。
适用语境与履行义务
-/
def check_a65552261a7d_8 : Rule :=
  ⟨"归侨、侨眷为促进自治区改革开放和现代化建设，发展对外友好关系与合作交流，在引进资金、技术、人才、设备，商品出口，劳务输出，举办公益事业等方面做出突出贡献的", "各级人民政府", "", "给予表彰和奖励", .duty⟩
theorem rule_a65552261a7d_8 (e : Evidence) :
    review check_a65552261a7d_8 e = outcome check_a65552261a7d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_a65552261a7d_8.context = .yes ∧ e.party check_a65552261a7d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a65552261a7d_8.action = .yes ∧ qualification check_a65552261a7d_8 e = .yes :=
  review_iff check_a65552261a7d_8 e
example : tests check_a65552261a7d_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第十七条（节选）　国家机关、社会团体和国有企业事业单位的归侨、侨眷职工和离休、退休、退职的归侨、侨眷出境探亲的，其探亲假期的工资和旅费待遇按照国家有关规定办理，其所在工作单位和有关部门不得作出损害其合法权益的规定。
适用语境与禁止行为
-/
def check_a65552261a7d_17 : Rule :=
  ⟨"国家机关、社会团体和国有企业事业单位的归侨、侨眷职工和离休、退休、退职的归侨、侨眷出境探亲的，其探亲假期的工资和旅费待遇按照国家有关规定办理", "其所在工作单位和有关部门", "", "作出损害其合法权益的规定", .ban⟩
theorem rule_a65552261a7d_17 (e : Evidence) :
    review check_a65552261a7d_17 e = outcome check_a65552261a7d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_a65552261a7d_17.context = .yes ∧ e.party check_a65552261a7d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a65552261a7d_17.action = .yes ∧ qualification check_a65552261a7d_17 e = .yes :=
  review_iff check_a65552261a7d_17 e
example : tests check_a65552261a7d_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第二十四条（节选）　各级人民政府及其有关部门，应当把生活困难的归侨、侨眷纳入当地扶贫计划，帮助解决生活困难，指导其发展生产，并在资金、技术等方面予以扶持。
适用语境与履行义务
-/
def check_a65552261a7d_24 : Rule :=
  ⟨"各级人民政府及其有关部门", "各级人民政府及其有关部门", "", "把生活困难的归侨、侨眷纳入当地扶贫计划，帮助解决生活困难，指导其发展生产，并在资金、技术等方面予以扶持", .duty⟩
theorem rule_a65552261a7d_24 (e : Evidence) :
    review check_a65552261a7d_24 e = outcome check_a65552261a7d_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_a65552261a7d_24.context = .yes ∧ e.party check_a65552261a7d_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a65552261a7d_24.action = .yes ∧ qualification check_a65552261a7d_24 e = .yes :=
  review_iff check_a65552261a7d_24 e
example : tests check_a65552261a7d_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第九条（节选）　未经依法批准，不得迁移、拆除不可移动文物。
适用语境与禁止行为
-/
def check_c16c85cf3155_9 : Rule :=
  ⟨"未经依法批准", "未经依法批准", "", "迁移、拆除不可移动文物", .ban⟩
theorem rule_c16c85cf3155_9 (e : Evidence) :
    review check_c16c85cf3155_9 e = outcome check_c16c85cf3155_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_c16c85cf3155_9.context = .yes ∧ e.party check_c16c85cf3155_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c16c85cf3155_9.action = .yes ∧ qualification check_c16c85cf3155_9 e = .yes :=
  review_iff check_c16c85cf3155_9 e
example : tests check_c16c85cf3155_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第十一条（节选）　对新发现的不可移动文物，县级以上人民政府应当根据文物保护工作的需要，对土地利用总体规划和城乡建设规划作出适当的修改、调整。
适用语境与履行义务
-/
def check_c16c85cf3155_11 : Rule :=
  ⟨"对新发现的不可移动文物", "县级以上人民政府", "", "根据文物保护工作的需要，对土地利用总体规划和城乡建设规划作出适当的修改、调整", .duty⟩
theorem rule_c16c85cf3155_11 (e : Evidence) :
    review check_c16c85cf3155_11 e = outcome check_c16c85cf3155_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_c16c85cf3155_11.context = .yes ∧ e.party check_c16c85cf3155_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c16c85cf3155_11.action = .yes ∧ qualification check_c16c85cf3155_11 e = .yes :=
  review_iff check_c16c85cf3155_11 e
example : tests check_c16c85cf3155_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第二十六条（节选）　国有文物收藏单位的法定代表人、文物库房保管员工作变动时，应当按照馆藏文物档案移交馆藏文物，并经文物行政主管部门确认。
适用语境与履行义务
-/
def check_c16c85cf3155_26 : Rule :=
  ⟨"国有文物收藏单位的法定代表人、文物库房保管员工作变动时", "国有文物收藏单位的法定代表人、文物库房保管员工作变动时", "", "按照馆藏文物档案移交馆藏文物，并经文物行政主管部门确认", .duty⟩
theorem rule_c16c85cf3155_26 (e : Evidence) :
    review check_c16c85cf3155_26 e = outcome check_c16c85cf3155_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_c16c85cf3155_26.context = .yes ∧ e.party check_c16c85cf3155_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c16c85cf3155_26.action = .yes ∧ qualification check_c16c85cf3155_26 e = .yes :=
  review_iff check_c16c85cf3155_26 e
example : tests check_c16c85cf3155_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第二条（节选）　凡在自治区行政区域内从事标准制定、实施和监督管理活动的单位和个人，必须遵守本办法。
适用语境与履行义务
-/
def check_f50ca03f939c_2 : Rule :=
  ⟨"凡在自治区行政区域内从事标准制定、实施和监督管理活动的单位和个人", "凡在自治区行政区域内从事标准制定、实施和监督管理活动的单位和个人", "", "遵守本办法", .duty⟩
theorem rule_f50ca03f939c_2 (e : Evidence) :
    review check_f50ca03f939c_2 e = outcome check_f50ca03f939c_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_f50ca03f939c_2.context = .yes ∧ e.party check_f50ca03f939c_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f50ca03f939c_2.action = .yes ∧ qualification check_f50ca03f939c_2 e = .yes :=
  review_iff check_f50ca03f939c_2 e
example : tests check_f50ca03f939c_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第二十条（节选）　企业生产国家强制管理的安全认证的产品，其产品质量必须达到国家规定的认证标准要求，并取得国家安全认证证书。
适用语境与履行义务
-/
def check_f50ca03f939c_20 : Rule :=
  ⟨"企业生产国家强制管理的安全认证的产品", "其产品质量", "", "达到国家规定的认证标准要求，并取得国家安全认证证书", .duty⟩
theorem rule_f50ca03f939c_20 (e : Evidence) :
    review check_f50ca03f939c_20 e = outcome check_f50ca03f939c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_f50ca03f939c_20.context = .yes ∧ e.party check_f50ca03f939c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f50ca03f939c_20.action = .yes ∧ qualification check_f50ca03f939c_20 e = .yes :=
  review_iff check_f50ca03f939c_20 e
example : tests check_f50ca03f939c_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第十二条（节选）　市容环境卫生设施建设应当以政府投资为基础。
适用语境与履行义务
-/
def check_788d88d6087e_12 : Rule :=
  ⟨"市容环境卫生设施建设", "市容环境卫生设施建设", "", "以政府投资为基础", .duty⟩
theorem rule_788d88d6087e_12 (e : Evidence) :
    review check_788d88d6087e_12 e = outcome check_788d88d6087e_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_788d88d6087e_12.context = .yes ∧ e.party check_788d88d6087e_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_788d88d6087e_12.action = .yes ∧ qualification check_788d88d6087e_12 e = .yes :=
  review_iff check_788d88d6087e_12 e
example : tests check_788d88d6087e_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第三十二条（节选）　运输砂石、泥浆、粪便、渣土等易撒物品和生活垃圾的车辆，运输人应当采取密闭或者覆盖措施，防止所运输的易撒物品和生活垃圾向道路泄漏或者扬散。
适用语境与履行义务
-/
def check_788d88d6087e_32 : Rule :=
  ⟨"运输砂石、泥浆、粪便、渣土等易撒物品和生活垃圾的车辆", "运输人", "", "采取密闭或者覆盖措施，防止所运输的易撒物品和生活垃圾向道路泄漏或者扬散", .duty⟩
theorem rule_788d88d6087e_32 (e : Evidence) :
    review check_788d88d6087e_32 e = outcome check_788d88d6087e_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_788d88d6087e_32.context = .yes ∧ e.party check_788d88d6087e_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_788d88d6087e_32.action = .yes ∧ qualification check_788d88d6087e_32 e = .yes :=
  review_iff check_788d88d6087e_32 e
example : tests check_788d88d6087e_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第二条（节选）　凡在本自治区行政区域内从事建设工程勘察、设计活动，实施建设工程勘察、设计监督管理应当遵守本条例。
适用语境与履行义务
-/
def check_6ee58cbdb214_2 : Rule :=
  ⟨"凡在本自治区行政区域内从事建设工程勘察、设计活动", "实施建设工程勘察、设计监督管理", "", "遵守本条例", .duty⟩
theorem rule_6ee58cbdb214_2 (e : Evidence) :
    review check_6ee58cbdb214_2 e = outcome check_6ee58cbdb214_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ee58cbdb214_2.context = .yes ∧ e.party check_6ee58cbdb214_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ee58cbdb214_2.action = .yes ∧ qualification check_6ee58cbdb214_2 e = .yes :=
  review_iff check_6ee58cbdb214_2 e
example : tests check_6ee58cbdb214_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第三条（节选）　从事建设工程勘察、设计活动，应当遵循先勘察、后设计、再施工的原则。
适用语境与履行义务
-/
def check_6ee58cbdb214_3 : Rule :=
  ⟨"从事建设工程勘察、设计活动", "从事建设工程勘察、设计活动", "", "遵循先勘察、后设计、再施工的原则", .duty⟩
theorem rule_6ee58cbdb214_3 (e : Evidence) :
    review check_6ee58cbdb214_3 e = outcome check_6ee58cbdb214_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ee58cbdb214_3.context = .yes ∧ e.party check_6ee58cbdb214_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ee58cbdb214_3.action = .yes ∧ qualification check_6ee58cbdb214_3 e = .yes :=
  review_iff check_6ee58cbdb214_3 e
example : tests check_6ee58cbdb214_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第五条（节选）　任何单位和个人对建设工程勘察、设计活动中的违法行为都有权向建设行政主管部门或者其他有关部门检举、控告和投诉。
适用语境与行使权利
-/
def check_6ee58cbdb214_5 : Rule :=
  ⟨"任何单位和个人对建设工程勘察、设计活动中的违法行为都", "任何单位和个人对建设工程勘察、设计活动中的违法行为都", "", "向建设行政主管部门或者其他有关部门检举、控告和投诉", .right⟩
theorem rule_6ee58cbdb214_5 (e : Evidence) :
    review check_6ee58cbdb214_5 e = outcome check_6ee58cbdb214_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ee58cbdb214_5.context = .yes ∧ e.party check_6ee58cbdb214_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ee58cbdb214_5.action = .yes ∧ qualification check_6ee58cbdb214_5 e = .yes :=
  review_iff check_6ee58cbdb214_5 e
example : tests check_6ee58cbdb214_5 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第六条（节选）　从事建设工程勘察、设计活动的单位，应当向自治区建设行政主管部门申领建设工程勘察、设计资质证书。
适用语境与履行义务
-/
def check_6ee58cbdb214_6 : Rule :=
  ⟨"从事建设工程勘察、设计活动的单位", "从事建设工程勘察、设计活动的单位", "", "向自治区建设行政主管部门申领建设工程勘察、设计资质证书", .duty⟩
theorem rule_6ee58cbdb214_6 (e : Evidence) :
    review check_6ee58cbdb214_6 e = outcome check_6ee58cbdb214_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ee58cbdb214_6.context = .yes ∧ e.party check_6ee58cbdb214_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ee58cbdb214_6.action = .yes ∧ qualification check_6ee58cbdb214_6 e = .yes :=
  review_iff check_6ee58cbdb214_6 e
example : tests check_6ee58cbdb214_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第十五条（节选）　建设工程勘察、设计发包与承包的招标投标活动，应当依法遵循公开、公平、公正和诚实信用的原则。
适用语境与履行义务
-/
def check_6ee58cbdb214_15 : Rule :=
  ⟨"建设工程勘察、设计发包与承包的招标投标活动", "建设工程勘察、设计发包与承包的招标投标活动", "", "依法遵循公开、公平、公正和诚实信用的原则", .duty⟩
theorem rule_6ee58cbdb214_15 (e : Evidence) :
    review check_6ee58cbdb214_15 e = outcome check_6ee58cbdb214_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ee58cbdb214_15.context = .yes ∧ e.party check_6ee58cbdb214_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ee58cbdb214_15.action = .yes ∧ qualification check_6ee58cbdb214_15 e = .yes :=
  review_iff check_6ee58cbdb214_15 e
example : tests check_6ee58cbdb214_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第二十六条（节选）　任何单位和个人不得擅自修改已经批准实施的勘察、设计文件。
适用语境与禁止行为
-/
def check_6ee58cbdb214_26 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "擅自修改已经批准实施的勘察、设计文件", .ban⟩
theorem rule_6ee58cbdb214_26 (e : Evidence) :
    review check_6ee58cbdb214_26 e = outcome check_6ee58cbdb214_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ee58cbdb214_26.context = .yes ∧ e.party check_6ee58cbdb214_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ee58cbdb214_26.action = .yes ∧ qualification check_6ee58cbdb214_26 e = .yes :=
  review_iff check_6ee58cbdb214_26 e
example : tests check_6ee58cbdb214_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第十条（节选）　技术交易活动可以通过举办技术交易会、招标会、洽谈会、展示会、信息发布会、科技集市以及采取技术承包、技术入股、技术引进、组织科研生产联合体等形式进行。
适用语境与选择办理
-/
def check_3a00ab540ea8_10 : Rule :=
  ⟨"技术交易活动", "技术交易活动", "", "通过举办技术交易会、招标会、洽谈会、展示会、信息发布会、科技集市以及采取技术承包、技术入股、技术引进、组织科研生产联合体等形式进行", .choice⟩
theorem rule_3a00ab540ea8_10 (e : Evidence) :
    review check_3a00ab540ea8_10 e = outcome check_3a00ab540ea8_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a00ab540ea8_10.context = .yes ∧ e.party check_3a00ab540ea8_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a00ab540ea8_10.action = .yes ∧ qualification check_3a00ab540ea8_10 e = .yes :=
  review_iff check_3a00ab540ea8_10 e
example : tests check_3a00ab540ea8_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第十三条（节选）　技术中介机构和技术经纪人所提供的技术信息应当具有真实性。
适用语境与履行义务
-/
def check_3a00ab540ea8_13 : Rule :=
  ⟨"技术中介机构和技术经纪人所提供的技术信息", "技术中介机构和技术经纪人所提供的技术信息", "", "具有真实性", .duty⟩
theorem rule_3a00ab540ea8_13 (e : Evidence) :
    review check_3a00ab540ea8_13 e = outcome check_3a00ab540ea8_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a00ab540ea8_13.context = .yes ∧ e.party check_3a00ab540ea8_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a00ab540ea8_13.action = .yes ∧ qualification check_3a00ab540ea8_13 e = .yes :=
  review_iff check_3a00ab540ea8_13 e
example : tests check_3a00ab540ea8_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第七条（节选）　自治区人民政府应当将收费公路的建设纳入公路建设总体规划，坚持发展非收费公路为主，适当发展收费公路，合理布局、总量控制。
适用语境与履行义务
-/
def check_7c328f5835db_7 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "将收费公路的建设纳入公路建设总体规划，坚持发展非收费公路为主，适当发展收费公路，合理布局、总量控制", .duty⟩
theorem rule_7c328f5835db_7 (e : Evidence) :
    review check_7c328f5835db_7 e = outcome check_7c328f5835db_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c328f5835db_7.context = .yes ∧ e.party check_7c328f5835db_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c328f5835db_7.action = .yes ∧ qualification check_7c328f5835db_7 e = .yes :=
  review_iff check_7c328f5835db_7 e
example : tests check_7c328f5835db_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第十三条（节选）　收费公路建成后，自治区人民政府交通主管部门应当组织验收。
适用语境与履行义务
-/
def check_7c328f5835db_13 : Rule :=
  ⟨"收费公路建成后", "自治区人民政府交通主管部门", "", "组织验收", .duty⟩
theorem rule_7c328f5835db_13 (e : Evidence) :
    review check_7c328f5835db_13 e = outcome check_7c328f5835db_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c328f5835db_13.context = .yes ∧ e.party check_7c328f5835db_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c328f5835db_13.action = .yes ∧ qualification check_7c328f5835db_13 e = .yes :=
  review_iff check_7c328f5835db_13 e
example : tests check_7c328f5835db_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第二十一条（节选）　收费公路经营管理者应当保证收费公路处于良好的技术状态，逐步采用新的收费技术，改善通行条件，为通行车辆和人员提供优质服务，提高收费效率。
适用语境与履行义务
-/
def check_7c328f5835db_21 : Rule :=
  ⟨"收费公路经营管理者", "收费公路经营管理者", "", "保证收费公路处于良好的技术状态，逐步采用新的收费技术，改善通行条件，为通行车辆和人员提供优质服务，提高收费效率", .duty⟩
theorem rule_7c328f5835db_21 (e : Evidence) :
    review check_7c328f5835db_21 e = outcome check_7c328f5835db_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c328f5835db_21.context = .yes ∧ e.party check_7c328f5835db_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c328f5835db_21.action = .yes ∧ qualification check_7c328f5835db_21 e = .yes :=
  review_iff check_7c328f5835db_21 e
example : tests check_7c328f5835db_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第二十三条（节选）　车辆通过收费站时，应当按照交通标志和信号灯指示减速驶入收费车道，主动交纳车辆通行费。
适用语境与履行义务
-/
def check_7c328f5835db_23 : Rule :=
  ⟨"车辆通过收费站时", "车辆通过收费站时", "", "按照交通标志和信号灯指示减速驶入收费车道，主动交纳车辆通行费", .duty⟩
theorem rule_7c328f5835db_23 (e : Evidence) :
    review check_7c328f5835db_23 e = outcome check_7c328f5835db_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c328f5835db_23.context = .yes ∧ e.party check_7c328f5835db_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c328f5835db_23.action = .yes ∧ qualification check_7c328f5835db_23 e = .yes :=
  review_iff check_7c328f5835db_23 e
example : tests check_7c328f5835db_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cde67d0de9
原文节选
第十二条（节选）　教育督导机构实施综合督导活动前，应当报同级人民政府同意。
适用语境与履行义务
-/
def check_333fa1257d65_12 : Rule :=
  ⟨"教育督导机构实施综合督导活动前", "教育督导机构实施综合督导活动前", "", "报同级人民政府同意", .duty⟩
theorem rule_333fa1257d65_12 (e : Evidence) :
    review check_333fa1257d65_12 e = outcome check_333fa1257d65_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_333fa1257d65_12.context = .yes ∧ e.party check_333fa1257d65_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_333fa1257d65_12.action = .yes ∧ qualification check_333fa1257d65_12 e = .yes :=
  review_iff check_333fa1257d65_12 e
example : tests check_333fa1257d65_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cde67d0de9
原文节选
第十三条（节选）　经教育督导机构指派，教育督导人员两人以上可以进行随访督导。
适用语境与选择办理
-/
def check_333fa1257d65_13 : Rule :=
  ⟨"经教育督导机构指派", "教育督导人员两人以上", "", "进行随访督导", .choice⟩
theorem rule_333fa1257d65_13 (e : Evidence) :
    review check_333fa1257d65_13 e = outcome check_333fa1257d65_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_333fa1257d65_13.context = .yes ∧ e.party check_333fa1257d65_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_333fa1257d65_13.action = .yes ∧ qualification check_333fa1257d65_13 e = .yes :=
  review_iff check_333fa1257d65_13 e
example : tests check_333fa1257d65_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cde67d0de9
原文节选
第十五条（节选）　教育督导机构进行综合督导和专项督导时，应当吸收被督导单位的主办者或者主管部门参加。
适用语境与履行义务
-/
def check_333fa1257d65_15 : Rule :=
  ⟨"教育督导机构进行综合督导和专项督导时", "教育督导机构进行综合督导和专项督导时", "", "吸收被督导单位的主办者或者主管部门参加", .duty⟩
theorem rule_333fa1257d65_15 (e : Evidence) :
    review check_333fa1257d65_15 e = outcome check_333fa1257d65_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_333fa1257d65_15.context = .yes ∧ e.party check_333fa1257d65_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_333fa1257d65_15.action = .yes ∧ qualification check_333fa1257d65_15 e = .yes :=
  review_iff check_333fa1257d65_15 e
example : tests check_333fa1257d65_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cde67d0de9
原文节选
第十七条（节选）　教育督导人员执行教育督导公务时，应当出示《督学证》。
适用语境与履行义务
-/
def check_333fa1257d65_17 : Rule :=
  ⟨"教育督导人员执行教育督导公务时", "教育督导人员执行教育督导公务时", "", "出示《督学证》", .duty⟩
theorem rule_333fa1257d65_17 (e : Evidence) :
    review check_333fa1257d65_17 e = outcome check_333fa1257d65_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_333fa1257d65_17.context = .yes ∧ e.party check_333fa1257d65_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_333fa1257d65_17.action = .yes ∧ qualification check_333fa1257d65_17 e = .yes :=
  review_iff check_333fa1257d65_17 e
example : tests check_333fa1257d65_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第十五条（节选）　中、小型水工程可以依法转让、拍卖、租赁和承包。
适用语境与选择办理
-/
def check_1c7120a31bcb_15 : Rule :=
  ⟨"中、小型水工程", "中、小型水工程", "", "依法转让、拍卖、租赁和承包", .choice⟩
theorem rule_1c7120a31bcb_15 (e : Evidence) :
    review check_1c7120a31bcb_15 e = outcome check_1c7120a31bcb_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c7120a31bcb_15.context = .yes ∧ e.party check_1c7120a31bcb_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c7120a31bcb_15.action = .yes ∧ qualification check_1c7120a31bcb_15 e = .yes :=
  review_iff check_1c7120a31bcb_15 e
example : tests check_1c7120a31bcb_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第十九条（节选）　水工程管理机构和个人必须服从县级以上人民政府防汛抗旱指挥机构的防洪、抗旱调度。
适用语境与履行义务
-/
def check_1c7120a31bcb_19 : Rule :=
  ⟨"水工程管理机构和个人", "水工程管理机构和个人", "", "服从县级以上人民政府防汛抗旱指挥机构的防洪、抗旱调度", .duty⟩
theorem rule_1c7120a31bcb_19 (e : Evidence) :
    review check_1c7120a31bcb_19 e = outcome check_1c7120a31bcb_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c7120a31bcb_19.context = .yes ∧ e.party check_1c7120a31bcb_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c7120a31bcb_19.action = .yes ∧ qualification check_1c7120a31bcb_19 e = .yes :=
  review_iff check_1c7120a31bcb_19 e
example : tests check_1c7120a31bcb_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第三十条（节选）　水工程供水应当首先满足城乡居民生活用水，兼顾农业、工业、生态环境及其他用水。
适用语境与履行义务
-/
def check_1c7120a31bcb_30 : Rule :=
  ⟨"水工程供水", "水工程供水", "", "首先满足城乡居民生活用水，兼顾农业、工业、生态环境及其他用水", .duty⟩
theorem rule_1c7120a31bcb_30 (e : Evidence) :
    review check_1c7120a31bcb_30 e = outcome check_1c7120a31bcb_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c7120a31bcb_30.context = .yes ∧ e.party check_1c7120a31bcb_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c7120a31bcb_30.action = .yes ∧ qualification check_1c7120a31bcb_30 e = .yes :=
  review_iff check_1c7120a31bcb_30 e
example : tests check_1c7120a31bcb_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第七条（节选）　全体公民应当通过多种方式和途径，自觉学习法律知识，增强法律意识，做到知法、守法，依法行使公民权利，履行公民义务。
适用语境与履行义务
-/
def check_e83f645c482c_7 : Rule :=
  ⟨"全体公民", "全体公民", "", "通过多种方式和途径，自觉学习法律知识，增强法律意识，做到知法、守法，依法行使公民权利，履行公民义务", .duty⟩
theorem rule_e83f645c482c_7 (e : Evidence) :
    review check_e83f645c482c_7 e = outcome check_e83f645c482c_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_e83f645c482c_7.context = .yes ∧ e.party check_e83f645c482c_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e83f645c482c_7.action = .yes ∧ qualification check_e83f645c482c_7 e = .yes :=
  review_iff check_e83f645c482c_7 e
example : tests check_e83f645c482c_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第二十条（节选）　工会、共青团、妇联等群众团体和其他组织，应当发挥职能作用，面向相关群体普及和宣传法律知识，提高职工、妇女和青少年依法维护其自身合法权益的能力。
适用语境与履行义务
-/
def check_e83f645c482c_20 : Rule :=
  ⟨"工会、共青团、妇联等群众团体和其他组织", "工会、共青团、妇联等群众团体和其他组织", "", "发挥职能作用，面向相关群体普及和宣传法律知识，提高职工、妇女和青少年依法维护其自身合法权益的能力", .duty⟩
theorem rule_e83f645c482c_20 (e : Evidence) :
    review check_e83f645c482c_20 e = outcome check_e83f645c482c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_e83f645c482c_20.context = .yes ∧ e.party check_e83f645c482c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e83f645c482c_20.action = .yes ∧ qualification check_e83f645c482c_20 e = .yes :=
  review_iff check_e83f645c482c_20 e
example : tests check_e83f645c482c_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第七条（节选）　全体公民应当通过多种方式和途径，自觉学习法律知识，增强法律意识，做到知法、守法，依法行使公民权利，履行公民义务。
适用语境与履行义务
-/
def check_66198c7e8493_7 : Rule :=
  ⟨"全体公民", "全体公民", "", "通过多种方式和途径，自觉学习法律知识，增强法律意识，做到知法、守法，依法行使公民权利，履行公民义务", .duty⟩
theorem rule_66198c7e8493_7 (e : Evidence) :
    review check_66198c7e8493_7 e = outcome check_66198c7e8493_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_66198c7e8493_7.context = .yes ∧ e.party check_66198c7e8493_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66198c7e8493_7.action = .yes ∧ qualification check_66198c7e8493_7 e = .yes :=
  review_iff check_66198c7e8493_7 e
example : tests check_66198c7e8493_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第二十条（节选）　工会、共青团、妇联等群众团体和其他组织，应当发挥职能作用，面向相关群体普及和宣传法律知识，提高职工、妇女和青少年依法维护其自身合法权益的能力。
适用语境与履行义务
-/
def check_66198c7e8493_20 : Rule :=
  ⟨"工会、共青团、妇联等群众团体和其他组织", "工会、共青团、妇联等群众团体和其他组织", "", "发挥职能作用，面向相关群体普及和宣传法律知识，提高职工、妇女和青少年依法维护其自身合法权益的能力", .duty⟩
theorem rule_66198c7e8493_20 (e : Evidence) :
    review check_66198c7e8493_20 e = outcome check_66198c7e8493_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_66198c7e8493_20.context = .yes ∧ e.party check_66198c7e8493_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66198c7e8493_20.action = .yes ∧ qualification check_66198c7e8493_20 e = .yes :=
  review_iff check_66198c7e8493_20 e
example : tests check_66198c7e8493_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第二条（节选）　在自治区行政区域内从事测绘活动，应当遵守本条例。
适用语境与履行义务
-/
def check_2ddb56b6a1aa_2 : Rule :=
  ⟨"在自治区行政区域内从事测绘活动", "在自治区行政区域内从事测绘活动", "", "遵守本条例", .duty⟩
theorem rule_2ddb56b6a1aa_2 (e : Evidence) :
    review check_2ddb56b6a1aa_2 e = outcome check_2ddb56b6a1aa_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ddb56b6a1aa_2.context = .yes ∧ e.party check_2ddb56b6a1aa_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ddb56b6a1aa_2.action = .yes ∧ qualification check_2ddb56b6a1aa_2 e = .yes :=
  review_iff check_2ddb56b6a1aa_2 e
example : tests check_2ddb56b6a1aa_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第十五条（节选）　建立地理信息系统，必须采用符合国家标准的基础地理信息数据。
适用语境与履行义务
-/
def check_2ddb56b6a1aa_15 : Rule :=
  ⟨"建立地理信息系统", "建立地理信息系统", "", "采用符合国家标准的基础地理信息数据", .duty⟩
theorem rule_2ddb56b6a1aa_15 (e : Evidence) :
    review check_2ddb56b6a1aa_15 e = outcome check_2ddb56b6a1aa_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ddb56b6a1aa_15.context = .yes ∧ e.party check_2ddb56b6a1aa_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ddb56b6a1aa_15.action = .yes ∧ qualification check_2ddb56b6a1aa_15 e = .yes :=
  review_iff check_2ddb56b6a1aa_15 e
example : tests check_2ddb56b6a1aa_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第二十一条（节选）　测制、提供测绘产品的测绘单位，应当保证测绘成果的质量。
适用语境与履行义务
-/
def check_2ddb56b6a1aa_21 : Rule :=
  ⟨"测制、提供测绘产品的测绘单位", "测制、提供测绘产品的测绘单位", "", "保证测绘成果的质量", .duty⟩
theorem rule_2ddb56b6a1aa_21 (e : Evidence) :
    review check_2ddb56b6a1aa_21 e = outcome check_2ddb56b6a1aa_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ddb56b6a1aa_21.context = .yes ∧ e.party check_2ddb56b6a1aa_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ddb56b6a1aa_21.action = .yes ∧ qualification check_2ddb56b6a1aa_21 e = .yes :=
  review_iff check_2ddb56b6a1aa_21 e
example : tests check_2ddb56b6a1aa_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第三十一条（节选）　地图著作权受法律保护，未经地图著作权人许可，任何单位和个人不得以复制、发行、改编、翻译、编辑等方式使用地图。
适用语境与禁止行为
-/
def check_2ddb56b6a1aa_31 : Rule :=
  ⟨"地图著作权受法律保护，未经地图著作权人许可", "任何单位和个人", "", "以复制、发行、改编、翻译、编辑等方式使用地图", .ban⟩
theorem rule_2ddb56b6a1aa_31 (e : Evidence) :
    review check_2ddb56b6a1aa_31 e = outcome check_2ddb56b6a1aa_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ddb56b6a1aa_31.context = .yes ∧ e.party check_2ddb56b6a1aa_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ddb56b6a1aa_31.action = .yes ∧ qualification check_2ddb56b6a1aa_31 e = .yes :=
  review_iff check_2ddb56b6a1aa_31 e
example : tests check_2ddb56b6a1aa_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第十六条（节选）　托运人应当安排专人押运。
适用语境与履行义务
-/
def check_26f009961dfc_16 : Rule :=
  ⟨"托运人", "托运人", "", "安排专人押运", .duty⟩
theorem rule_26f009961dfc_16 (e : Evidence) :
    review check_26f009961dfc_16 e = outcome check_26f009961dfc_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_26f009961dfc_16.context = .yes ∧ e.party check_26f009961dfc_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26f009961dfc_16.action = .yes ∧ qualification check_26f009961dfc_16 e = .yes :=
  review_iff check_26f009961dfc_16 e
example : tests check_26f009961dfc_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第十九条（节选）　生产涉水产品应当依法取得卫生许可批准文件。
限定方式与履行义务
-/
def check_ab2880f1a728_19 : Rule :=
  ⟨"生产涉水产品", "生产涉水产品", "依法", "取得卫生许可批准文件", .duty⟩
theorem rule_ab2880f1a728_19 (e : Evidence) :
    review check_ab2880f1a728_19 e = outcome check_ab2880f1a728_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab2880f1a728_19.context = .yes ∧ e.party check_ab2880f1a728_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab2880f1a728_19.action = .yes ∧ qualification check_ab2880f1a728_19 e = .yes :=
  review_iff check_ab2880f1a728_19 e
example : tests check_ab2880f1a728_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第十九条（节选）　负有知识产权管理职责的部门和司法机关应当建立健全知识产权保护行政执法和刑事司法衔接机制，完善案件移送、线索通报、信息共享等机制，推动知识产权领域行政执法标准和司法立案追诉、裁判标准协调衔接。
适用语境与履行义务
-/
def check_34823ee79c50_19 : Rule :=
  ⟨"负有知识产权管理职责的部门和司法机关", "负有知识产权管理职责的部门和司法机关", "", "建立健全知识产权保护行政执法和刑事司法衔接机制，完善案件移送、线索通报、信息共享等机制，推动知识产权领域行政执法标准和司法立案追诉、裁判标准协调衔接", .duty⟩
theorem rule_34823ee79c50_19 (e : Evidence) :
    review check_34823ee79c50_19 e = outcome check_34823ee79c50_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_34823ee79c50_19.context = .yes ∧ e.party check_34823ee79c50_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34823ee79c50_19.action = .yes ∧ qualification check_34823ee79c50_19 e = .yes :=
  review_iff check_34823ee79c50_19 e
example : tests check_34823ee79c50_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第七十四条（节选）　开展社会救助工作，不得公开与社会救助无关的信息。
适用语境与禁止行为
-/
def check_719fa6e5c2d3_74 : Rule :=
  ⟨"开展社会救助工作", "开展社会救助工作", "", "公开与社会救助无关的信息", .ban⟩
theorem rule_719fa6e5c2d3_74 (e : Evidence) :
    review check_719fa6e5c2d3_74 e = outcome check_719fa6e5c2d3_74.mode true ↔ e.sameEvent = true ∧
    e.applies check_719fa6e5c2d3_74.context = .yes ∧ e.party check_719fa6e5c2d3_74.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_719fa6e5c2d3_74.action = .yes ∧ qualification check_719fa6e5c2d3_74 e = .yes :=
  review_iff check_719fa6e5c2d3_74 e
example : tests check_719fa6e5c2d3_74 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1a4d61140
原文节选
第七条（节选）　在私营企业内与企业建立劳动关系的职工，依据《中国工会章程》，可以自愿申请加入工会。
限定方式与选择办理
-/
def check_7c3127bc424e_7 : Rule :=
  ⟨"在私营企业内与企业建立劳动关系的职工，依据《中国工会章程》", "在私营企业内与企业建立劳动关系的职工，依据《中国工会章程》", "自愿", "申请加入工会", .choice⟩
theorem rule_7c3127bc424e_7 (e : Evidence) :
    review check_7c3127bc424e_7 e = outcome check_7c3127bc424e_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c3127bc424e_7.context = .yes ∧ e.party check_7c3127bc424e_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c3127bc424e_7.action = .yes ∧ qualification check_7c3127bc424e_7 e = .yes :=
  review_iff check_7c3127bc424e_7 e
example : tests check_7c3127bc424e_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《宁夏回族自治区私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1a4d61140
原文节选
第十四条（节选）　私营企业发生职工停工、怠工等事件时，工会应当协助企业和有关方面协商解决职工提出的合理要求，尽快恢复正常的生产和工作秩序。
适用语境与履行义务
-/
def check_7c3127bc424e_14 : Rule :=
  ⟨"私营企业发生职工停工、怠工等事件时", "工会", "", "协助企业和有关方面协商解决职工提出的合理要求，尽快恢复正常的生产和工作秩序", .duty⟩
theorem rule_7c3127bc424e_14 (e : Evidence) :
    review check_7c3127bc424e_14 e = outcome check_7c3127bc424e_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c3127bc424e_14.context = .yes ∧ e.party check_7c3127bc424e_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c3127bc424e_14.action = .yes ∧ qualification check_7c3127bc424e_14 e = .yes :=
  review_iff check_7c3127bc424e_14 e
example : tests check_7c3127bc424e_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第十七条（节选）　科协应当积极促进企业技术进步，推进所属学会与企业的协作，开展技术创新活动，提高科学管理水平，促进科技成果转化，增加产品的科技含量。
适用语境与履行义务
-/
def check_ae48ca3e0447_17 : Rule :=
  ⟨"科协", "科协", "", "积极促进企业技术进步，推进所属学会与企业的协作，开展技术创新活动，提高科学管理水平，促进科技成果转化，增加产品的科技含量", .duty⟩
theorem rule_ae48ca3e0447_17 (e : Evidence) :
    review check_ae48ca3e0447_17 e = outcome check_ae48ca3e0447_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae48ca3e0447_17.context = .yes ∧ e.party check_ae48ca3e0447_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae48ca3e0447_17.action = .yes ∧ qualification check_ae48ca3e0447_17 e = .yes :=
  review_iff check_ae48ca3e0447_17 e
example : tests check_ae48ca3e0447_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第二十条（节选）　科协应当支持所属学会依法兴办符合科协宗旨的企业、事业。
适用语境与履行义务
-/
def check_ae48ca3e0447_20 : Rule :=
  ⟨"科协", "科协", "", "支持所属学会依法兴办符合科协宗旨的企业、事业", .duty⟩
theorem rule_ae48ca3e0447_20 (e : Evidence) :
    review check_ae48ca3e0447_20 e = outcome check_ae48ca3e0447_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae48ca3e0447_20.context = .yes ∧ e.party check_ae48ca3e0447_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae48ca3e0447_20.action = .yes ∧ qualification check_ae48ca3e0447_20 e = .yes :=
  review_iff check_ae48ca3e0447_20 e
example : tests check_ae48ca3e0447_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第二十八条（节选）　科协及其所属学会的经费、资产等受法律保护，任何组织和个人不得侵占、挪用、截留和任意调拨。
适用语境与禁止行为
-/
def check_ae48ca3e0447_28 : Rule :=
  ⟨"科协及其所属学会的经费、资产等受法律保护", "任何组织和个人", "", "侵占、挪用、截留和任意调拨", .ban⟩
theorem rule_ae48ca3e0447_28 (e : Evidence) :
    review check_ae48ca3e0447_28 e = outcome check_ae48ca3e0447_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae48ca3e0447_28.context = .yes ∧ e.party check_ae48ca3e0447_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae48ca3e0447_28.action = .yes ∧ qualification check_ae48ca3e0447_28 e = .yes :=
  review_iff check_ae48ca3e0447_28 e
example : tests check_ae48ca3e0447_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第二条（节选）　自治区行政区域内的单位和个人都必须遵守本条例。
适用语境与履行义务
-/
def check_2e395d601de4_2 : Rule :=
  ⟨"自治区行政区域内的单位和个人都", "自治区行政区域内的单位和个人都", "", "遵守本条例", .duty⟩
theorem rule_2e395d601de4_2 (e : Evidence) :
    review check_2e395d601de4_2 e = outcome check_2e395d601de4_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e395d601de4_2.context = .yes ∧ e.party check_2e395d601de4_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e395d601de4_2.action = .yes ∧ qualification check_2e395d601de4_2 e = .yes :=
  review_iff check_2e395d601de4_2 e
example : tests check_2e395d601de4_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第十二条（节选）　任何单位和个人发现结核病病人或者疑似结核病病人，应当及时报告结核病防治机构。
限定方式与履行义务
-/
def check_2e395d601de4_12 : Rule :=
  ⟨"任何单位和个人发现结核病病人或者疑似结核病病人", "任何单位和个人发现结核病病人或者疑似结核病病人", "及时", "报告结核病防治机构", .duty⟩
theorem rule_2e395d601de4_12 (e : Evidence) :
    review check_2e395d601de4_12 e = outcome check_2e395d601de4_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e395d601de4_12.context = .yes ∧ e.party check_2e395d601de4_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e395d601de4_12.action = .yes ∧ qualification check_2e395d601de4_12 e = .yes :=
  review_iff check_2e395d601de4_12 e
example : tests check_2e395d601de4_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc
原文节选
第十一条（节选）　统计检查机构和统计检查员依法履行职责，受法律保护，任何单位和个人不得干扰和阻挠。
适用语境与禁止行为
-/
def check_08ed4e88bc27_11 : Rule :=
  ⟨"统计检查机构和统计检查员依法履行职责，受法律保护", "任何单位和个人", "", "干扰和阻挠", .ban⟩
theorem rule_08ed4e88bc27_11 (e : Evidence) :
    review check_08ed4e88bc27_11 e = outcome check_08ed4e88bc27_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_08ed4e88bc27_11.context = .yes ∧ e.party check_08ed4e88bc27_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08ed4e88bc27_11.action = .yes ∧ qualification check_08ed4e88bc27_11 e = .yes :=
  review_iff check_08ed4e88bc27_11 e
example : tests check_08ed4e88bc27_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc
原文节选
第十四条（节选）　县级以上人民政府统计部门依法制发或者批准的统计调查方案，受法律保护，被调查单位和公民应当准确、及时地按照调查方案填报。
适用语境与履行义务
-/
def check_08ed4e88bc27_14 : Rule :=
  ⟨"县级以上人民政府统计部门依法制发或者批准的统计调查方案，受法律保护", "被调查单位和公民", "", "准确、及时地按照调查方案填报", .duty⟩
theorem rule_08ed4e88bc27_14 (e : Evidence) :
    review check_08ed4e88bc27_14 e = outcome check_08ed4e88bc27_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_08ed4e88bc27_14.context = .yes ∧ e.party check_08ed4e88bc27_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08ed4e88bc27_14.action = .yes ∧ qualification check_08ed4e88bc27_14 e = .yes :=
  review_iff check_08ed4e88bc27_14 e
example : tests check_08ed4e88bc27_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第四条（节选）　各级人民政府及其工作部门的行政执法活动和行政执法监督工作，应当自觉接受同级人民代表大会及其常务委员会的监督，以及司法机关、人民群众和社会舆论的监督。
适用语境与履行义务
-/
def check_59a581020a34_4 : Rule :=
  ⟨"各级人民政府及其工作部门的行政执法活动和行政执法监督工作", "各级人民政府及其工作部门的行政执法活动和行政执法监督工作", "", "自觉接受同级人民代表大会及其常务委员会的监督，以及司法机关、人民群众和社会舆论的监督", .duty⟩
theorem rule_59a581020a34_4 (e : Evidence) :
    review check_59a581020a34_4 e = outcome check_59a581020a34_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_59a581020a34_4.context = .yes ∧ e.party check_59a581020a34_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59a581020a34_4.action = .yes ∧ qualification check_59a581020a34_4 e = .yes :=
  review_iff check_59a581020a34_4 e
example : tests check_59a581020a34_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
