import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第七条（节选）　各级人民政府应当组织推进乡村全面振兴样板区建设，
首项明确行为的履行义务
-/
def check_c19e42ea53c4_7 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "组织推进乡村全面振兴样板区建设", .duty⟩
theorem rule_c19e42ea53c4_7 (e : Evidence) :
    review check_c19e42ea53c4_7 e = outcome check_c19e42ea53c4_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_c19e42ea53c4_7.context = .yes ∧ e.party check_c19e42ea53c4_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c19e42ea53c4_7.action = .yes ∧ qualification check_c19e42ea53c4_7 e = .yes :=
  review_iff check_c19e42ea53c4_7 e
example : tests check_c19e42ea53c4_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第四十八条（节选）　卫生健康主管部门及其工作人员开展日常监督检查时，有权查阅有关证明、资料、记录，
首项明确行为的行使权利
-/
def check_d5e54530b5b8_48 : Rule :=
  ⟨"卫生健康主管部门及其工作人员开展日常监督检查时，", "本分句依上下文确定的适用主体", "", "查阅有关证明、资料、记录", .right⟩
theorem rule_d5e54530b5b8_48 (e : Evidence) :
    review check_d5e54530b5b8_48 e = outcome check_d5e54530b5b8_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5e54530b5b8_48.context = .yes ∧ e.party check_d5e54530b5b8_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5e54530b5b8_48.action = .yes ∧ qualification check_d5e54530b5b8_48 e = .yes :=
  review_iff check_d5e54530b5b8_48 e
example : tests check_d5e54530b5b8_48 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第三十一条（节选）　各级人民政府和有关部门办理政务服务事项，应当执行当场办结、限时办结、一次办结等制度，
首项明确行为的履行义务
-/
def check_5c38f80eb4a8_31 : Rule :=
  ⟨"各级人民政府和有关部门办理政务服务事项，", "本分句依上下文确定的适用主体", "", "执行当场办结、限时办结、一次办结等制度", .duty⟩
theorem rule_5c38f80eb4a8_31 (e : Evidence) :
    review check_5c38f80eb4a8_31 e = outcome check_5c38f80eb4a8_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c38f80eb4a8_31.context = .yes ∧ e.party check_5c38f80eb4a8_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c38f80eb4a8_31.action = .yes ∧ qualification check_5c38f80eb4a8_31 e = .yes :=
  review_iff check_5c38f80eb4a8_31 e
example : tests check_5c38f80eb4a8_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第二十七条（节选）　县级以上人民政府应当统筹推进足球、篮球、排球等运动，
首项明确行为的履行义务
-/
def check_d998ad322815_27 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "统筹推进足球、篮球、排球等运动", .duty⟩
theorem rule_d998ad322815_27 (e : Evidence) :
    review check_d998ad322815_27 e = outcome check_d998ad322815_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_d998ad322815_27.context = .yes ∧ e.party check_d998ad322815_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d998ad322815_27.action = .yes ∧ qualification check_d998ad322815_27 e = .yes :=
  review_iff check_d998ad322815_27 e
example : tests check_d998ad322815_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第十二条（节选）　从事加工、修理业的经营者，应当保证加工、修理项目质量，
首项明确行为的履行义务
-/
def check_3bcca7453f14_12 : Rule :=
  ⟨"从事加工、修理业的经营者，", "本分句依上下文确定的适用主体", "", "保证加工、修理项目质量", .duty⟩
theorem rule_3bcca7453f14_12 (e : Evidence) :
    review check_3bcca7453f14_12 e = outcome check_3bcca7453f14_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_3bcca7453f14_12.context = .yes ∧ e.party check_3bcca7453f14_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3bcca7453f14_12.action = .yes ∧ qualification check_3bcca7453f14_12 e = .yes :=
  review_iff check_3bcca7453f14_12 e
example : tests check_3bcca7453f14_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第二十三条（节选）　对封锁的疫区，县级以上人民政府应当立即组织有关部门和单位，
首项明确行为的履行义务
-/
def check_4a2c796ccf81_23 : Rule :=
  ⟨"对封锁的疫区", "县级以上人民政府", "立即", "组织有关部门和单位", .duty⟩
theorem rule_4a2c796ccf81_23 (e : Evidence) :
    review check_4a2c796ccf81_23 e = outcome check_4a2c796ccf81_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a2c796ccf81_23.context = .yes ∧ e.party check_4a2c796ccf81_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a2c796ccf81_23.action = .yes ∧ qualification check_4a2c796ccf81_23 e = .yes :=
  review_iff check_4a2c796ccf81_23 e
example : tests check_4a2c796ccf81_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第十九条（节选）　从事中医医疗、预防、保健的专业医务人员，应当取得执业医师或者执业助理医师资格，
首项明确行为的履行义务
-/
def check_b10012f1c9bd_19 : Rule :=
  ⟨"从事中医医疗、预防、保健的专业医务人员，", "本分句依上下文确定的适用主体", "", "取得执业医师或者执业助理医师资格", .duty⟩
theorem rule_b10012f1c9bd_19 (e : Evidence) :
    review check_b10012f1c9bd_19 e = outcome check_b10012f1c9bd_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b10012f1c9bd_19.context = .yes ∧ e.party check_b10012f1c9bd_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b10012f1c9bd_19.action = .yes ∧ qualification check_b10012f1c9bd_19 e = .yes :=
  review_iff check_b10012f1c9bd_19 e
example : tests check_b10012f1c9bd_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第二十条（节选）　中医人员应当遵守职业道德，
首项明确行为的履行义务
-/
def check_b10012f1c9bd_20 : Rule :=
  ⟨"本条适用范围与共同条件", "中医人员", "", "遵守职业道德", .duty⟩
theorem rule_b10012f1c9bd_20 (e : Evidence) :
    review check_b10012f1c9bd_20 e = outcome check_b10012f1c9bd_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_b10012f1c9bd_20.context = .yes ∧ e.party check_b10012f1c9bd_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b10012f1c9bd_20.action = .yes ∧ qualification check_b10012f1c9bd_20 e = .yes :=
  review_iff check_b10012f1c9bd_20 e
example : tests check_b10012f1c9bd_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第十一条（节选）　自治区人民政府生态环境主管部门应当会同有关部门建立健全自治区危险废物等固体废物污染环境防治信息管理系统，
首项明确行为的履行义务
-/
def check_81eb94a0b204_11 : Rule :=
  ⟨"本条适用范围与共同条件", "自治区人民政府生态环境主管部门", "", "会同有关部门建立健全自治区危险废物等固体废物污染环境防治信息管理系统", .duty⟩
theorem rule_81eb94a0b204_11 (e : Evidence) :
    review check_81eb94a0b204_11 e = outcome check_81eb94a0b204_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_81eb94a0b204_11.context = .yes ∧ e.party check_81eb94a0b204_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81eb94a0b204_11.action = .yes ∧ qualification check_81eb94a0b204_11 e = .yes :=
  review_iff check_81eb94a0b204_11 e
example : tests check_81eb94a0b204_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第二十五条（节选）　绿地管理单位应当加强技术管理，
首项明确行为的履行义务
-/
def check_b31bf001f97b_25 : Rule :=
  ⟨"本条适用范围与共同条件", "绿地管理单位", "", "加强技术管理", .duty⟩
theorem rule_b31bf001f97b_25 (e : Evidence) :
    review check_b31bf001f97b_25 e = outcome check_b31bf001f97b_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_b31bf001f97b_25.context = .yes ∧ e.party check_b31bf001f97b_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b31bf001f97b_25.action = .yes ∧ qualification check_b31bf001f97b_25 e = .yes :=
  review_iff check_b31bf001f97b_25 e
example : tests check_b31bf001f97b_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036ba613519fc
原文节选
第十七条（节选）　生态环境主管部门应当会同交通运输、住房城乡建设、农业农村、水行政等有关部门，
首项明确行为的履行义务
-/
def check_693667c12bda_17 : Rule :=
  ⟨"本条适用范围与共同条件", "生态环境主管部门", "", "会同交通运输、住房城乡建设、农业农村、水行政等有关部门", .duty⟩
theorem rule_693667c12bda_17 (e : Evidence) :
    review check_693667c12bda_17 e = outcome check_693667c12bda_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_693667c12bda_17.context = .yes ∧ e.party check_693667c12bda_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_693667c12bda_17.action = .yes ∧ qualification check_693667c12bda_17 e = .yes :=
  review_iff check_693667c12bda_17 e
example : tests check_693667c12bda_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第十五条（节选）　从国外、区外引进奶牛应当依法进行隔离观察，
首项明确行为的履行义务
-/
def check_ebafe9aca48f_15 : Rule :=
  ⟨"从国外、区外引进奶牛", "本分句依上下文确定的适用主体", "依法", "进行隔离观察", .duty⟩
theorem rule_ebafe9aca48f_15 (e : Evidence) :
    review check_ebafe9aca48f_15 e = outcome check_ebafe9aca48f_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebafe9aca48f_15.context = .yes ∧ e.party check_ebafe9aca48f_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebafe9aca48f_15.action = .yes ∧ qualification check_ebafe9aca48f_15 e = .yes :=
  review_iff check_ebafe9aca48f_15 e
example : tests check_ebafe9aca48f_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第四十条（节选）　旅游景区管理机构和经营者应当加强旅游安全管理，
首项明确行为的履行义务
-/
def check_8f7023be3ad0_40 : Rule :=
  ⟨"本条适用范围与共同条件", "旅游景区管理机构和经营者", "", "加强旅游安全管理", .duty⟩
theorem rule_8f7023be3ad0_40 (e : Evidence) :
    review check_8f7023be3ad0_40 e = outcome check_8f7023be3ad0_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7023be3ad0_40.context = .yes ∧ e.party check_8f7023be3ad0_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7023be3ad0_40.action = .yes ∧ qualification check_8f7023be3ad0_40 e = .yes :=
  review_iff check_8f7023be3ad0_40 e
example : tests check_8f7023be3ad0_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第十条（节选）　县级以上人民政府应当组织农业农村、生态环境、自然资源、林业和草原等部门，
首项明确行为的履行义务
-/
def check_06422e514f3a_10 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "组织农业农村、生态环境、自然资源、林业和草原等部门", .duty⟩
theorem rule_06422e514f3a_10 (e : Evidence) :
    review check_06422e514f3a_10 e = outcome check_06422e514f3a_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_06422e514f3a_10.context = .yes ∧ e.party check_06422e514f3a_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06422e514f3a_10.action = .yes ∧ qualification check_06422e514f3a_10 e = .yes :=
  review_iff check_06422e514f3a_10 e
example : tests check_06422e514f3a_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第二十一条（节选）　县级以上人民政府农业农村主管部门应当会同有关部门监督实施农产品质量安全标准，
首项明确行为的履行义务
-/
def check_06422e514f3a_21 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府农业农村主管部门", "", "会同有关部门监督实施农产品质量安全标准", .duty⟩
theorem rule_06422e514f3a_21 (e : Evidence) :
    review check_06422e514f3a_21 e = outcome check_06422e514f3a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_06422e514f3a_21.context = .yes ∧ e.party check_06422e514f3a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06422e514f3a_21.action = .yes ∧ qualification check_06422e514f3a_21 e = .yes :=
  review_iff check_06422e514f3a_21 e
example : tests check_06422e514f3a_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第二十二条（节选）　县级以上人民政府农业农村主管部门应当引导农产品生产者进行标准化生产，
首项明确行为的履行义务
-/
def check_06422e514f3a_22 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府农业农村主管部门", "", "引导农产品生产者进行标准化生产", .duty⟩
theorem rule_06422e514f3a_22 (e : Evidence) :
    review check_06422e514f3a_22 e = outcome check_06422e514f3a_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_06422e514f3a_22.context = .yes ∧ e.party check_06422e514f3a_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06422e514f3a_22.action = .yes ∧ qualification check_06422e514f3a_22 e = .yes :=
  review_iff check_06422e514f3a_22 e
example : tests check_06422e514f3a_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第三十四条（节选）　县级以上人民政府应当建立完善农产品质量安全检验检测体系，
首项明确行为的履行义务
-/
def check_06422e514f3a_34 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "建立完善农产品质量安全检验检测体系", .duty⟩
theorem rule_06422e514f3a_34 (e : Evidence) :
    review check_06422e514f3a_34 e = outcome check_06422e514f3a_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_06422e514f3a_34.context = .yes ∧ e.party check_06422e514f3a_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06422e514f3a_34.action = .yes ∧ qualification check_06422e514f3a_34 e = .yes :=
  review_iff check_06422e514f3a_34 e
example : tests check_06422e514f3a_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第六条（节选）　华侨要求回自治区定居的，由本人向我国驻外国的外交代表机关、领事机关或者外交部授权的其他驻外机关提出申请，也可以由本人或者由其国内亲属向拟定居地的市、县公安机关提出申请，
首项明确行为的选择办理
-/
def check_a65552261a7d_6 : Rule :=
  ⟨"华侨要求回自治区定居的，由本人向我国驻外国的外交代表机关、领事机关或者外交部授权的其他驻外机关提出申请，也", "本分句依上下文确定的适用主体", "", "由本人或者由其国内亲属向拟定居地的市、县公安机关提出申请", .choice⟩
theorem rule_a65552261a7d_6 (e : Evidence) :
    review check_a65552261a7d_6 e = outcome check_a65552261a7d_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_a65552261a7d_6.context = .yes ∧ e.party check_a65552261a7d_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a65552261a7d_6.action = .yes ∧ qualification check_a65552261a7d_6 e = .yes :=
  review_iff check_a65552261a7d_6 e
example : tests check_a65552261a7d_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第二十三条（节选）　在春节、清明节等节假日期间，各级人民政府应当加强有针对性的防火措施，
首项明确行为的履行义务
-/
def check_c603a37ff111_23 : Rule :=
  ⟨"在春节、清明节等节假日期间", "各级人民政府", "", "加强有针对性的防火措施", .duty⟩
theorem rule_c603a37ff111_23 (e : Evidence) :
    review check_c603a37ff111_23 e = outcome check_c603a37ff111_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_c603a37ff111_23.context = .yes ∧ e.party check_c603a37ff111_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c603a37ff111_23.action = .yes ∧ qualification check_c603a37ff111_23 e = .yes :=
  review_iff check_c603a37ff111_23 e
example : tests check_c603a37ff111_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b808d7aec
原文节选
第六条（节选）　举行集会、游行、示威，必须依法向主管机关提出申请，
首项明确行为的履行义务
-/
def check_a9b58b671801_6 : Rule :=
  ⟨"举行集会、游行、示威，", "本分句依上下文确定的适用主体", "依法", "向主管机关提出申请", .duty⟩
theorem rule_a9b58b671801_6 (e : Evidence) :
    review check_a9b58b671801_6 e = outcome check_a9b58b671801_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9b58b671801_6.context = .yes ∧ e.party check_a9b58b671801_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9b58b671801_6.action = .yes ∧ qualification check_a9b58b671801_6 e = .yes :=
  review_iff check_a9b58b671801_6 e
example : tests check_a9b58b671801_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第二十四条（节选）　审计机关有权对与财政收支有关的特定事项进行专项审计调查，
首项明确行为的行使权利
-/
def check_4fb2fbdb2a09_24 : Rule :=
  ⟨"本条适用范围与共同条件", "审计机关", "", "对与财政收支有关的特定事项进行专项审计调查", .right⟩
theorem rule_4fb2fbdb2a09_24 (e : Evidence) :
    review check_4fb2fbdb2a09_24 e = outcome check_4fb2fbdb2a09_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fb2fbdb2a09_24.context = .yes ∧ e.party check_4fb2fbdb2a09_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fb2fbdb2a09_24.action = .yes ∧ qualification check_4fb2fbdb2a09_24 e = .yes :=
  review_iff check_4fb2fbdb2a09_24 e
example : tests check_4fb2fbdb2a09_24 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第二十三条（节选）　建设工程勘察、设计单位应当建立健全质量保证体系，
首项明确行为的履行义务
-/
def check_6ee58cbdb214_23 : Rule :=
  ⟨"本条适用范围与共同条件", "建设工程勘察、设计单位", "", "建立健全质量保证体系", .duty⟩
theorem rule_6ee58cbdb214_23 (e : Evidence) :
    review check_6ee58cbdb214_23 e = outcome check_6ee58cbdb214_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ee58cbdb214_23.context = .yes ∧ e.party check_6ee58cbdb214_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ee58cbdb214_23.action = .yes ∧ qualification check_6ee58cbdb214_23 e = .yes :=
  review_iff check_6ee58cbdb214_23 e
example : tests check_6ee58cbdb214_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第二十八条（节选）　建设工程勘察、设计单位应当配合建设工程施工，
首项明确行为的履行义务
-/
def check_6ee58cbdb214_28 : Rule :=
  ⟨"本条适用范围与共同条件", "建设工程勘察、设计单位", "", "配合建设工程施工", .duty⟩
theorem rule_6ee58cbdb214_28 (e : Evidence) :
    review check_6ee58cbdb214_28 e = outcome check_6ee58cbdb214_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ee58cbdb214_28.context = .yes ∧ e.party check_6ee58cbdb214_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ee58cbdb214_28.action = .yes ∧ qualification check_6ee58cbdb214_28 e = .yes :=
  review_iff check_6ee58cbdb214_28 e
example : tests check_6ee58cbdb214_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第十一条（节选）　任何单位和个人不得在高速公路上或者收费站进出口、服务区拦截检查行驶的车辆，
首项明确行为的禁止行为
-/
def check_7c328f5835db_11 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "在高速公路上或者收费站进出口、服务区拦截检查行驶的车辆", .ban⟩
theorem rule_7c328f5835db_11 (e : Evidence) :
    review check_7c328f5835db_11 e = outcome check_7c328f5835db_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c328f5835db_11.context = .yes ∧ e.party check_7c328f5835db_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c328f5835db_11.action = .yes ∧ qualification check_7c328f5835db_11 e = .yes :=
  review_iff check_7c328f5835db_11 e
example : tests check_7c328f5835db_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第三十条（节选）　自治区人民政府和枸杞产区设区的市、县（市、区）人民政府农业农村、市场监督管理、科学技术、林业草原（枸杞）等管理部门应当依据职责加强对枸杞种植的技术指导和农药、化肥等农业投入品的监督管理，
首项明确行为的履行义务
-/
def check_acb9fa39af93_30 : Rule :=
  ⟨"本条适用范围与共同条件", "自治区人民政府和枸杞产区设区的市、县（市、区）人民政府农业农村、市场监督管理、科学技术、林业草原（枸杞）等管理部门", "", "依据职责加强对枸杞种植的技术指导和农药、化肥等农业投入品的监督管理", .duty⟩
theorem rule_acb9fa39af93_30 (e : Evidence) :
    review check_acb9fa39af93_30 e = outcome check_acb9fa39af93_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_acb9fa39af93_30.context = .yes ∧ e.party check_acb9fa39af93_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_acb9fa39af93_30.action = .yes ∧ qualification check_acb9fa39af93_30 e = .yes :=
  review_iff check_acb9fa39af93_30 e
example : tests check_acb9fa39af93_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第二十七条（节选）　乡镇人民政府、街道办事处、居民（村民）委员会和机场、车站、高速公路、学校、医院等人员密集场所的管理单位应当建立气象灾害信息员制度，
首项明确行为的履行义务
-/
def check_3041c040a94d_27 : Rule :=
  ⟨"本条适用范围与共同条件", "乡镇人民政府、街道办事处、居民（村民）委员会和机场、车站、高速公路、学校、医院等人员密集场所的管理单位", "", "建立气象灾害信息员制度", .duty⟩
theorem rule_3041c040a94d_27 (e : Evidence) :
    review check_3041c040a94d_27 e = outcome check_3041c040a94d_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_3041c040a94d_27.context = .yes ∧ e.party check_3041c040a94d_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3041c040a94d_27.action = .yes ∧ qualification check_3041c040a94d_27 e = .yes :=
  review_iff check_3041c040a94d_27 e
example : tests check_3041c040a94d_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第十三条（节选）　生产、经营清真食品的企业和个体工商户，应当悬挂其依法取得的《清真食品准营证》，
首项明确行为的履行义务
-/
def check_90ce0cc03161_13 : Rule :=
  ⟨"生产、经营清真食品的企业和个体工商户，", "本分句依上下文确定的适用主体", "", "悬挂其依法取得的《清真食品准营证》", .duty⟩
theorem rule_90ce0cc03161_13 (e : Evidence) :
    review check_90ce0cc03161_13 e = outcome check_90ce0cc03161_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_90ce0cc03161_13.context = .yes ∧ e.party check_90ce0cc03161_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_90ce0cc03161_13.action = .yes ∧ qualification check_90ce0cc03161_13 e = .yes :=
  review_iff check_90ce0cc03161_13 e
example : tests check_90ce0cc03161_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第二十一条（节选）　各级人民政府应当组织全社会实施鼠、蚊、蝇、蟑等病媒生物预防控制工作，
首项明确行为的履行义务
-/
def check_7927c0488fde_21 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "组织全社会实施鼠、蚊、蝇、蟑等病媒生物预防控制工作", .duty⟩
theorem rule_7927c0488fde_21 (e : Evidence) :
    review check_7927c0488fde_21 e = outcome check_7927c0488fde_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_7927c0488fde_21.context = .yes ∧ e.party check_7927c0488fde_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7927c0488fde_21.action = .yes ∧ qualification check_7927c0488fde_21 e = .yes :=
  review_iff check_7927c0488fde_21 e
example : tests check_7927c0488fde_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第十一条（节选）　集中式供水单位应当保证供水水质符合生活饮用水卫生标准，
首项明确行为的履行义务
-/
def check_ab2880f1a728_11 : Rule :=
  ⟨"本条适用范围与共同条件", "集中式供水单位", "", "保证供水水质符合生活饮用水卫生标准", .duty⟩
theorem rule_ab2880f1a728_11 (e : Evidence) :
    review check_ab2880f1a728_11 e = outcome check_ab2880f1a728_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab2880f1a728_11.context = .yes ∧ e.party check_ab2880f1a728_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab2880f1a728_11.action = .yes ∧ qualification check_ab2880f1a728_11 e = .yes :=
  review_iff check_ab2880f1a728_11 e
example : tests check_ab2880f1a728_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第二十条（节选）　畜禽定点屠宰厂（场）应当建立畜禽进厂（场）台账登记制度，
首项明确行为的履行义务
-/
def check_1c587638c036_20 : Rule :=
  ⟨"畜禽定点屠宰厂（场）", "本分句依上下文确定的适用主体", "", "建立畜禽进厂（场）台账登记制度", .duty⟩
theorem rule_1c587638c036_20 (e : Evidence) :
    review check_1c587638c036_20 e = outcome check_1c587638c036_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c587638c036_20.context = .yes ∧ e.party check_1c587638c036_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c587638c036_20.action = .yes ∧ qualification check_1c587638c036_20 e = .yes :=
  review_iff check_1c587638c036_20 e
example : tests check_1c587638c036_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第二十四条（节选）　畜禽定点屠宰厂（场）应当建立畜禽产品出厂（场）查验记录制度，
首项明确行为的履行义务
-/
def check_1c587638c036_24 : Rule :=
  ⟨"畜禽定点屠宰厂（场）", "本分句依上下文确定的适用主体", "", "建立畜禽产品出厂（场）查验记录制度", .duty⟩
theorem rule_1c587638c036_24 (e : Evidence) :
    review check_1c587638c036_24 e = outcome check_1c587638c036_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c587638c036_24.context = .yes ∧ e.party check_1c587638c036_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c587638c036_24.action = .yes ∧ qualification check_1c587638c036_24 e = .yes :=
  review_iff check_1c587638c036_24 e
example : tests check_1c587638c036_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第十八条（节选）　公安机关及其他相关主管部门应当加强对前款所列场所的监督管理，
首项明确行为的履行义务
-/
def check_031f7a523a6c_18 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关及其他相关主管部门", "", "加强对前款所列场所的监督管理", .duty⟩
theorem rule_031f7a523a6c_18 (e : Evidence) :
    review check_031f7a523a6c_18 e = outcome check_031f7a523a6c_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_031f7a523a6c_18.context = .yes ∧ e.party check_031f7a523a6c_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031f7a523a6c_18.action = .yes ∧ qualification check_031f7a523a6c_18 e = .yes :=
  review_iff check_031f7a523a6c_18 e
example : tests check_031f7a523a6c_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第二十六条（节选）　卫生健康主管部门应当会同公安机关、药品监督管理部门，
首项明确行为的履行义务
-/
def check_031f7a523a6c_26 : Rule :=
  ⟨"本条适用范围与共同条件", "卫生健康主管部门", "", "会同公安机关、药品监督管理部门", .duty⟩
theorem rule_031f7a523a6c_26 (e : Evidence) :
    review check_031f7a523a6c_26 e = outcome check_031f7a523a6c_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_031f7a523a6c_26.context = .yes ∧ e.party check_031f7a523a6c_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031f7a523a6c_26.action = .yes ∧ qualification check_031f7a523a6c_26 e = .yes :=
  review_iff check_031f7a523a6c_26 e
example : tests check_031f7a523a6c_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第二十八条（节选）　对符合强制隔离戒毒情形的吸毒成瘾人员，公安机关应当依法作出强制隔离戒毒的决定，
首项明确行为的履行义务
-/
def check_031f7a523a6c_28 : Rule :=
  ⟨"对符合强制隔离戒毒情形的吸毒成瘾人员", "公安机关", "依法", "作出强制隔离戒毒的决定", .duty⟩
theorem rule_031f7a523a6c_28 (e : Evidence) :
    review check_031f7a523a6c_28 e = outcome check_031f7a523a6c_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_031f7a523a6c_28.context = .yes ∧ e.party check_031f7a523a6c_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031f7a523a6c_28.action = .yes ∧ qualification check_031f7a523a6c_28 e = .yes :=
  review_iff check_031f7a523a6c_28 e
example : tests check_031f7a523a6c_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第三十七条（节选）　县级以上人民政府根据禁毒工作需要，可以设立专门场所，
首项明确行为的选择办理
-/
def check_031f7a523a6c_37 : Rule :=
  ⟨"县级以上人民政府根据禁毒工作需要，", "本分句依上下文确定的适用主体", "", "设立专门场所", .choice⟩
theorem rule_031f7a523a6c_37 (e : Evidence) :
    review check_031f7a523a6c_37 e = outcome check_031f7a523a6c_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_031f7a523a6c_37.context = .yes ∧ e.party check_031f7a523a6c_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031f7a523a6c_37.action = .yes ∧ qualification check_031f7a523a6c_37 e = .yes :=
  review_iff check_031f7a523a6c_37 e
example : tests check_031f7a523a6c_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第三十八条（节选）　县级人民政府可以通过政府购买服务的方式配备禁毒社会工作者，
首项明确行为的选择办理
-/
def check_031f7a523a6c_38 : Rule :=
  ⟨"本条适用范围与共同条件", "县级人民政府", "", "通过政府购买服务的方式配备禁毒社会工作者", .choice⟩
theorem rule_031f7a523a6c_38 (e : Evidence) :
    review check_031f7a523a6c_38 e = outcome check_031f7a523a6c_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_031f7a523a6c_38.context = .yes ∧ e.party check_031f7a523a6c_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031f7a523a6c_38.action = .yes ∧ qualification check_031f7a523a6c_38 e = .yes :=
  review_iff check_031f7a523a6c_38 e
example : tests check_031f7a523a6c_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第三十条（节选）　设区的市、县（市、区）人民政府发布的警报，应当同时向上一级人民政府报告，
首项明确行为的履行义务
-/
def check_92ca26063da8_30 : Rule :=
  ⟨"设区的市、县（市、区）人民政府发布的警报，", "本分句依上下文确定的适用主体", "", "同时向上一级人民政府报告", .duty⟩
theorem rule_92ca26063da8_30 (e : Evidence) :
    review check_92ca26063da8_30 e = outcome check_92ca26063da8_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_92ca26063da8_30.context = .yes ∧ e.party check_92ca26063da8_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92ca26063da8_30.action = .yes ∧ qualification check_92ca26063da8_30 e = .yes :=
  review_iff check_92ca26063da8_30 e
example : tests check_92ca26063da8_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第二十二条（节选）　结核病暴发流行时，结核病防治机构应当立即向同级卫生行政部门报告，
首项明确行为的履行义务
-/
def check_2e395d601de4_22 : Rule :=
  ⟨"结核病暴发流行时", "结核病防治机构", "立即", "向同级卫生行政部门报告", .duty⟩
theorem rule_2e395d601de4_22 (e : Evidence) :
    review check_2e395d601de4_22 e = outcome check_2e395d601de4_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e395d601de4_22.context = .yes ∧ e.party check_2e395d601de4_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e395d601de4_22.action = .yes ∧ qualification check_2e395d601de4_22 e = .yes :=
  review_iff check_2e395d601de4_22 e
example : tests check_2e395d601de4_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc
原文节选
第十七条（节选）　县级以上人民政府统计部门有权对同级其他工作部门和下级人民政府使用的统计资料进行检查，
首项明确行为的行使权利
-/
def check_08ed4e88bc27_17 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府统计部门", "", "对同级其他工作部门和下级人民政府使用的统计资料进行检查", .right⟩
theorem rule_08ed4e88bc27_17 (e : Evidence) :
    review check_08ed4e88bc27_17 e = outcome check_08ed4e88bc27_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_08ed4e88bc27_17.context = .yes ∧ e.party check_08ed4e88bc27_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08ed4e88bc27_17.action = .yes ∧ qualification check_08ed4e88bc27_17 e = .yes :=
  review_iff check_08ed4e88bc27_17 e
example : tests check_08ed4e88bc27_17 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第八条（节选）　各级人民政府必须强化对行政执法活动的监督，
首项明确行为的履行义务
-/
def check_59a581020a34_8 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "强化对行政执法活动的监督", .duty⟩
theorem rule_59a581020a34_8 (e : Evidence) :
    review check_59a581020a34_8 e = outcome check_59a581020a34_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_59a581020a34_8.context = .yes ∧ e.party check_59a581020a34_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59a581020a34_8.action = .yes ∧ qualification check_59a581020a34_8 e = .yes :=
  review_iff check_59a581020a34_8 e
example : tests check_59a581020a34_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第九条（节选）　县级以上人民政府各工作部门必须在同级人民政府的领导下加强对本部门、本系统行政执法活动的监督，
首项明确行为的履行义务
-/
def check_59a581020a34_9 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府各工作部门", "", "在同级人民政府的领导下加强对本部门、本系统行政执法活动的监督", .duty⟩
theorem rule_59a581020a34_9 (e : Evidence) :
    review check_59a581020a34_9 e = outcome check_59a581020a34_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_59a581020a34_9.context = .yes ∧ e.party check_59a581020a34_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59a581020a34_9.action = .yes ∧ qualification check_59a581020a34_9 e = .yes :=
  review_iff check_59a581020a34_9 e
example : tests check_59a581020a34_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第二十二条（节选）　行政执法监督机关或者监督机构应当加强行政执法主体具体行政行为的监督，
首项明确行为的履行义务
-/
def check_59a581020a34_22 : Rule :=
  ⟨"本条适用范围与共同条件", "行政执法监督机关或者监督机构", "", "加强行政执法主体具体行政行为的监督", .duty⟩
theorem rule_59a581020a34_22 (e : Evidence) :
    review check_59a581020a34_22 e = outcome check_59a581020a34_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_59a581020a34_22.context = .yes ∧ e.party check_59a581020a34_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59a581020a34_22.action = .yes ∧ qualification check_59a581020a34_22 e = .yes :=
  review_iff check_59a581020a34_22 e
example : tests check_59a581020a34_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第十七条（节选）　依法应当登记的非机动车，
首项明确行为的履行义务
-/
def check_50e39f718b2e_17 : Rule :=
  ⟨"依法", "本分句依上下文确定的适用主体", "", "登记的非机动车", .duty⟩
theorem rule_50e39f718b2e_17 (e : Evidence) :
    review check_50e39f718b2e_17 e = outcome check_50e39f718b2e_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_17.context = .yes ∧ e.party check_50e39f718b2e_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_17.action = .yes ∧ qualification check_50e39f718b2e_17 e = .yes :=
  review_iff check_50e39f718b2e_17 e
example : tests check_50e39f718b2e_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第四十五条（节选）　被暂扣车辆的当事人应当在二十日内到交通运输主管部门接受处理，
首项明确行为的履行义务
-/
def check_3e211e1dfab8_45 : Rule :=
  ⟨"本条适用范围与共同条件", "被暂扣车辆的当事人", "", "在二十日内到交通运输主管部门接受处理", .duty⟩
theorem rule_3e211e1dfab8_45 (e : Evidence) :
    review check_3e211e1dfab8_45 e = outcome check_3e211e1dfab8_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e211e1dfab8_45.context = .yes ∧ e.party check_3e211e1dfab8_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e211e1dfab8_45.action = .yes ∧ qualification check_3e211e1dfab8_45 e = .yes :=
  review_iff check_3e211e1dfab8_45 e
example : tests check_3e211e1dfab8_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第十三条（节选）　各级人民政府应当鼓励、支持有条件的单位和个人，
首项明确行为的履行义务
-/
def check_0df778fd1941_13 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "鼓励、支持有条件的单位和个人", .duty⟩
theorem rule_0df778fd1941_13 (e : Evidence) :
    review check_0df778fd1941_13 e = outcome check_0df778fd1941_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_0df778fd1941_13.context = .yes ∧ e.party check_0df778fd1941_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0df778fd1941_13.action = .yes ∧ qualification check_0df778fd1941_13 e = .yes :=
  review_iff check_0df778fd1941_13 e
example : tests check_0df778fd1941_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
