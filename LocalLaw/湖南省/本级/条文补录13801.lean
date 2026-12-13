import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第五条（节选）　在东江湖流域活动的单位和个人都有义务保护水环境，有权对污染东江湖流域水环境的行为进行劝阻、检举和控告。
适用语境与行使权利
-/
def check_1194d1dd4b28_5 : Rule :=
  ⟨"在东江湖流域活动的单位和个人都有义务保护水环境", "在东江湖流域活动的单位和个人都有义务保护水环境", "", "对污染东江湖流域水环境的行为进行劝阻、检举和控告", .right⟩
theorem rule_1194d1dd4b28_5 (e : Evidence) :
    review check_1194d1dd4b28_5 e = outcome check_1194d1dd4b28_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_1194d1dd4b28_5.context = .yes ∧ e.party check_1194d1dd4b28_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1194d1dd4b28_5.action = .yes ∧ qualification check_1194d1dd4b28_5 e = .yes :=
  review_iff check_1194d1dd4b28_5 e
example : tests check_1194d1dd4b28_5 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第二条（节选）　优化营商环境工作应当坚持“两个毫不动摇”，坚持市场化、法治化、国际化原则，坚持党委领导、政府主导、统筹协调、各方参与的工作格局，践行无事不扰、有求必应的服务理念，以转变政府职能为重点，以市场主体需求为导向，以市场主体满意为目标，打造贸易投资便利、行政高效、政务服务规范、法治体系完善的国际一流营商环境。
适用语境与履行义务
-/
def check_383ee5cc2574_2 : Rule :=
  ⟨"优化营商环境工作", "优化营商环境工作", "", "坚持“两个毫不动摇”，坚持市场化、法治化、国际化原则，坚持党委领导、政府主导、统筹协调、各方参与的工作格局，践行无事不扰、有求必应的服务理念，以转变政府职能为重点，以市场主体需求为导向，以市场主体满意为目标，打造贸易投资便利、行政高效、政务服务规范、法治体系完善的国际一流营商环境", .duty⟩
theorem rule_383ee5cc2574_2 (e : Evidence) :
    review check_383ee5cc2574_2 e = outcome check_383ee5cc2574_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_383ee5cc2574_2.context = .yes ∧ e.party check_383ee5cc2574_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_383ee5cc2574_2.action = .yes ∧ qualification check_383ee5cc2574_2 e = .yes :=
  review_iff check_383ee5cc2574_2 e
example : tests check_383ee5cc2574_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第四十二条（节选）　行业主管部门或者法律、法规规定的主管部门应当会同有关部门，对直接关系人民群众生命财产安全、公共安全和潜在风险大、社会风险高的重点领域以及新兴领域中涉及多部门监管的事项，开展跨部门综合监管。
适用语境与履行义务
-/
def check_383ee5cc2574_42 : Rule :=
  ⟨"行业主管部门或者法律、法规规定的主管部门", "行业主管部门或者法律、法规规定的主管部门", "", "会同有关部门，对直接关系人民群众生命财产安全、公共安全和潜在风险大、社会风险高的重点领域以及新兴领域中涉及多部门监管的事项，开展跨部门综合监管", .duty⟩
theorem rule_383ee5cc2574_42 (e : Evidence) :
    review check_383ee5cc2574_42 e = outcome check_383ee5cc2574_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_383ee5cc2574_42.context = .yes ∧ e.party check_383ee5cc2574_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_383ee5cc2574_42.action = .yes ∧ qualification check_383ee5cc2574_42 e = .yes :=
  review_iff check_383ee5cc2574_42 e
example : tests check_383ee5cc2574_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc00f75b40088
原文节选
第二十五条（节选）　县级以上人民政府主管农村能源工作的部门，对报备案的设计方案发现有不符合技术安全要求的，应当督促建设单位予以改正。
适用语境与履行义务
-/
def check_3c4cde2b26c8_25 : Rule :=
  ⟨"县级以上人民政府主管农村能源工作的部门，对报备案的设计方案发现有不符合技术安全要求的", "县级以上人民政府主管农村能源工作的部门，对报备案的设计方案发现有不符合技术安全要求的", "", "督促建设单位予以改正", .duty⟩
theorem rule_3c4cde2b26c8_25 (e : Evidence) :
    review check_3c4cde2b26c8_25 e = outcome check_3c4cde2b26c8_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c4cde2b26c8_25.context = .yes ∧ e.party check_3c4cde2b26c8_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c4cde2b26c8_25.action = .yes ∧ qualification check_3c4cde2b26c8_25 e = .yes :=
  review_iff check_3c4cde2b26c8_25 e
example : tests check_3c4cde2b26c8_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第十三条（节选）　有少数民族聚居的地方，每一聚居的少数民族都应当有代表参加当地的人民代表大会。
适用语境与履行义务
-/
def check_27397d0c188a_13 : Rule :=
  ⟨"有少数民族聚居的地方", "每一聚居的少数民族都", "", "有代表参加当地的人民代表大会", .duty⟩
theorem rule_27397d0c188a_13 (e : Evidence) :
    review check_27397d0c188a_13 e = outcome check_27397d0c188a_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_27397d0c188a_13.context = .yes ∧ e.party check_27397d0c188a_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27397d0c188a_13.action = .yes ∧ qualification check_27397d0c188a_13 e = .yes :=
  review_iff check_27397d0c188a_13 e
example : tests check_27397d0c188a_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第四十二条（节选）　县级以下人民代表大会代表，受原选区选民的监督，选民有权罢免自己选出的代表。
适用语境与行使权利
-/
def check_27397d0c188a_42 : Rule :=
  ⟨"县级以下人民代表大会代表，受原选区选民的监督", "选民", "", "罢免自己选出的代表", .right⟩
theorem rule_27397d0c188a_42 (e : Evidence) :
    review check_27397d0c188a_42 e = outcome check_27397d0c188a_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_27397d0c188a_42.context = .yes ∧ e.party check_27397d0c188a_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27397d0c188a_42.action = .yes ∧ qualification check_27397d0c188a_42 e = .yes :=
  review_iff check_27397d0c188a_42 e
example : tests check_27397d0c188a_42 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湖南省商品修理、更换、退货责任规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286977502812
原文节选
第十条（节选）　耐用消费品自购买之日起超过十五日不满三十日、其他消费品自购买之日起超过七日不满十五日，有本规定第五条所列情形之一的，消费者可以自主选择要求该商品的经营者更换或者修理商品。
适用语境与选择办理
-/
def check_4ca434741c2d_10 : Rule :=
  ⟨"耐用消费品自购买之日起超过十五日不满三十日、其他消费品自购买之日起超过七日不满十五日，有本规定第五条所列情形之一的", "消费者", "", "自主选择要求该商品的经营者更换或者修理商品", .choice⟩
theorem rule_4ca434741c2d_10 (e : Evidence) :
    review check_4ca434741c2d_10 e = outcome check_4ca434741c2d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ca434741c2d_10.context = .yes ∧ e.party check_4ca434741c2d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ca434741c2d_10.action = .yes ∧ qualification check_4ca434741c2d_10 e = .yes :=
  review_iff check_4ca434741c2d_10 e
example : tests check_4ca434741c2d_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省商品修理、更换、退货责任规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286977502812
原文节选
第十一条（节选）　耐用消费品自购买之日起超过三十日不满十二个月、其他消费品自购买之日起超过十五日不满三个月，有本规定第五条所列情形之一的，消费者可以要求该商品的经营者负责修理。
适用语境与选择办理
-/
def check_4ca434741c2d_11 : Rule :=
  ⟨"耐用消费品自购买之日起超过三十日不满十二个月、其他消费品自购买之日起超过十五日不满三个月，有本规定第五条所列情形之一的", "消费者", "", "要求该商品的经营者负责修理", .choice⟩
theorem rule_4ca434741c2d_11 (e : Evidence) :
    review check_4ca434741c2d_11 e = outcome check_4ca434741c2d_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ca434741c2d_11.context = .yes ∧ e.party check_4ca434741c2d_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ca434741c2d_11.action = .yes ∧ qualification check_4ca434741c2d_11 e = .yes :=
  review_iff check_4ca434741c2d_11 e
example : tests check_4ca434741c2d_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文节选
第二十九条（节选）　地质灾害治理工程的设计、施工和验收应当与主体工程的设计、施工、验收同时进行。
适用语境与履行义务
-/
def check_d18d4c4b1a83_29 : Rule :=
  ⟨"地质灾害治理工程的设计、施工和验收", "地质灾害治理工程的设计、施工和验收", "", "与主体工程的设计、施工、验收同时进行", .duty⟩
theorem rule_d18d4c4b1a83_29 (e : Evidence) :
    review check_d18d4c4b1a83_29 e = outcome check_d18d4c4b1a83_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_d18d4c4b1a83_29.context = .yes ∧ e.party check_d18d4c4b1a83_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d18d4c4b1a83_29.action = .yes ∧ qualification check_d18d4c4b1a83_29 e = .yes :=
  review_iff check_d18d4c4b1a83_29 e
example : tests check_d18d4c4b1a83_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第三十七条（节选）　电动车、电动自行车应当按照交通信号和规定的时速行驶。
适用语境与履行义务
-/
def check_c80f74b9c063_37 : Rule :=
  ⟨"电动车、电动自行车", "电动车、电动自行车", "", "按照交通信号和规定的时速行驶", .duty⟩
theorem rule_c80f74b9c063_37 (e : Evidence) :
    review check_c80f74b9c063_37 e = outcome check_c80f74b9c063_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_c80f74b9c063_37.context = .yes ∧ e.party check_c80f74b9c063_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c80f74b9c063_37.action = .yes ∧ qualification check_c80f74b9c063_37 e = .yes :=
  review_iff check_c80f74b9c063_37 e
example : tests check_c80f74b9c063_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险。
适用语境与履行义务
-/
def check_a33ab50857a3_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险", .duty⟩
theorem rule_a33ab50857a3_3 (e : Evidence) :
    review check_a33ab50857a3_3 e = outcome check_a33ab50857a3_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_a33ab50857a3_3.context = .yes ∧ e.party check_a33ab50857a3_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a33ab50857a3_3.action = .yes ∧ qualification check_a33ab50857a3_3 e = .yes :=
  review_iff check_a33ab50857a3_3 e
example : tests check_a33ab50857a3_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第二十一条（节选）　负有安全生产监督管理职责的部门应当加强对建设单位验收活动和验收结果的监督检查。
适用语境与履行义务
-/
def check_a33ab50857a3_21 : Rule :=
  ⟨"负有安全生产监督管理职责的部门", "负有安全生产监督管理职责的部门", "", "加强对建设单位验收活动和验收结果的监督检查", .duty⟩
theorem rule_a33ab50857a3_21 (e : Evidence) :
    review check_a33ab50857a3_21 e = outcome check_a33ab50857a3_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_a33ab50857a3_21.context = .yes ∧ e.party check_a33ab50857a3_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a33ab50857a3_21.action = .yes ∧ qualification check_a33ab50857a3_21 e = .yes :=
  review_iff check_a33ab50857a3_21 e
example : tests check_a33ab50857a3_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第三十条（节选）　在高速公路上阻碍交通的滞留车辆、抛洒物或者公路设施、路面构造物毁损等障碍，高速公路管理机构应当组织清除，保障高速公路运行安全和畅通。
适用语境与履行义务
-/
def check_34628f8b2e6d_30 : Rule :=
  ⟨"在高速公路上阻碍交通的滞留车辆、抛洒物或者公路设施、路面构造物毁损等障碍", "高速公路管理机构", "", "组织清除，保障高速公路运行安全和畅通", .duty⟩
theorem rule_34628f8b2e6d_30 (e : Evidence) :
    review check_34628f8b2e6d_30 e = outcome check_34628f8b2e6d_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_34628f8b2e6d_30.context = .yes ∧ e.party check_34628f8b2e6d_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34628f8b2e6d_30.action = .yes ∧ qualification check_34628f8b2e6d_30 e = .yes :=
  review_iff check_34628f8b2e6d_30 e
example : tests check_34628f8b2e6d_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第三十五条（节选）　对公路及附属设施造成较大损害的车辆的当事人，必须立即停车，接受公路管理机构的调查、处理后方得驶离。
适用语境与履行义务
-/
def check_34628f8b2e6d_35 : Rule :=
  ⟨"对公路及附属设施造成较大损害的车辆的当事人", "对公路及附属设施造成较大损害的车辆的当事人", "", "立即停车，接受公路管理机构的调查、处理后方得驶离", .duty⟩
theorem rule_34628f8b2e6d_35 (e : Evidence) :
    review check_34628f8b2e6d_35 e = outcome check_34628f8b2e6d_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_34628f8b2e6d_35.context = .yes ∧ e.party check_34628f8b2e6d_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34628f8b2e6d_35.action = .yes ∧ qualification check_34628f8b2e6d_35 e = .yes :=
  review_iff check_34628f8b2e6d_35 e
example : tests check_34628f8b2e6d_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938941341746
原文节选
第十四条（节选）　居民委员会每届任期五年，其成员可以连选连任。
适用语境与选择办理
-/
def check_6751b24836d2_14 : Rule :=
  ⟨"居民委员会每届任期五年", "其成员", "", "连选连任", .choice⟩
theorem rule_6751b24836d2_14 (e : Evidence) :
    review check_6751b24836d2_14 e = outcome check_6751b24836d2_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_6751b24836d2_14.context = .yes ∧ e.party check_6751b24836d2_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6751b24836d2_14.action = .yes ∧ qualification check_6751b24836d2_14 e = .yes :=
  review_iff check_6751b24836d2_14 e
example : tests check_6751b24836d2_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938941341746
原文节选
第十八条（节选）　居民委员会成员可以兼任下属委员会的成员。
适用语境与选择办理
-/
def check_6751b24836d2_18 : Rule :=
  ⟨"居民委员会成员", "居民委员会成员", "", "兼任下属委员会的成员", .choice⟩
theorem rule_6751b24836d2_18 (e : Evidence) :
    review check_6751b24836d2_18 e = outcome check_6751b24836d2_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_6751b24836d2_18.context = .yes ∧ e.party check_6751b24836d2_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6751b24836d2_18.action = .yes ∧ qualification check_6751b24836d2_18 e = .yes :=
  review_iff check_6751b24836d2_18 e
example : tests check_6751b24836d2_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
原文节选
第八条（节选）　学校、幼儿园应当创造条件积极组织未成年人参加体育锻炼和户外活动。
适用语境与履行义务
-/
def check_b35fcc6b4aaa_8 : Rule :=
  ⟨"学校、幼儿园", "学校、幼儿园", "", "创造条件积极组织未成年人参加体育锻炼和户外活动", .duty⟩
theorem rule_b35fcc6b4aaa_8 (e : Evidence) :
    review check_b35fcc6b4aaa_8 e = outcome check_b35fcc6b4aaa_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_b35fcc6b4aaa_8.context = .yes ∧ e.party check_b35fcc6b4aaa_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b35fcc6b4aaa_8.action = .yes ∧ qualification check_b35fcc6b4aaa_8 e = .yes :=
  review_iff check_b35fcc6b4aaa_8 e
example : tests check_b35fcc6b4aaa_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国清洁生产促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a842ea3f28
原文节选
第二条（节选）　在本省行政区域内从事生产和服务活动以及清洁生产监督管理活动，应当遵守本办法。
适用语境与履行义务
-/
def check_60933b87521f_2 : Rule :=
  ⟨"在本省行政区域内从事生产和服务活动以及清洁生产监督管理活动", "在本省行政区域内从事生产和服务活动以及清洁生产监督管理活动", "", "遵守本办法", .duty⟩
theorem rule_60933b87521f_2 (e : Evidence) :
    review check_60933b87521f_2 e = outcome check_60933b87521f_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_60933b87521f_2.context = .yes ∧ e.party check_60933b87521f_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60933b87521f_2.action = .yes ∧ qualification check_60933b87521f_2 e = .yes :=
  review_iff check_60933b87521f_2 e
example : tests check_60933b87521f_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第五条（节选）　运输企业应当按照规定配备交通安全专职人员，加强车辆营运安全管理。
适用语境与履行义务
-/
def check_bd2f37a387fe_5 : Rule :=
  ⟨"运输企业", "运输企业", "", "按照规定配备交通安全专职人员，加强车辆营运安全管理", .duty⟩
theorem rule_bd2f37a387fe_5 (e : Evidence) :
    review check_bd2f37a387fe_5 e = outcome check_bd2f37a387fe_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd2f37a387fe_5.context = .yes ∧ e.party check_bd2f37a387fe_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd2f37a387fe_5.action = .yes ∧ qualification check_bd2f37a387fe_5 e = .yes :=
  review_iff check_bd2f37a387fe_5 e
example : tests check_bd2f37a387fe_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第三条（节选）　审计人员依法履行职责受法律保护，任何单位和个人不得打击报复。
适用语境与禁止行为
-/
def check_eea4adf1c38c_3 : Rule :=
  ⟨"审计人员依法履行职责受法律保护", "任何单位和个人", "", "打击报复", .ban⟩
theorem rule_eea4adf1c38c_3 (e : Evidence) :
    review check_eea4adf1c38c_3 e = outcome check_eea4adf1c38c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_eea4adf1c38c_3.context = .yes ∧ e.party check_eea4adf1c38c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eea4adf1c38c_3.action = .yes ∧ qualification check_eea4adf1c38c_3 e = .yes :=
  review_iff check_eea4adf1c38c_3 e
example : tests check_eea4adf1c38c_3 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省无障碍环境建设若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987ea3d78c3823
原文节选
第十三条（节选）　国家机关、企业事业单位、群团组织、社会组织以及村（居）民委员会等应当结合全球无障碍宣传日、全国助残日、老年节等重要时间节点开展宣传教育，普及无障碍环境知识，推广无障碍环境理念，传播无障碍环境文化，提高社会公众对无障碍环境建设的认知度和参与度。
适用语境与履行义务
-/
def check_16f71831bde0_13 : Rule :=
  ⟨"国家机关、企业事业单位、群团组织、社会组织以及村（居）民委员会等", "国家机关、企业事业单位、群团组织、社会组织以及村（居）民委员会等", "", "结合全球无障碍宣传日、全国助残日、老年节等重要时间节点开展宣传教育，普及无障碍环境知识，推广无障碍环境理念，传播无障碍环境文化，提高社会公众对无障碍环境建设的认知度和参与度", .duty⟩
theorem rule_16f71831bde0_13 (e : Evidence) :
    review check_16f71831bde0_13 e = outcome check_16f71831bde0_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_16f71831bde0_13.context = .yes ∧ e.party check_16f71831bde0_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16f71831bde0_13.action = .yes ∧ qualification check_16f71831bde0_13 e = .yes :=
  review_iff check_16f71831bde0_13 e
example : tests check_16f71831bde0_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第二十一条（节选）　在建设区内，应当建设集中处理生活污水的设施。
适用语境与履行义务
-/
def check_74947b0dd3d5_21 : Rule :=
  ⟨"在建设区内", "在建设区内", "", "建设集中处理生活污水的设施", .duty⟩
theorem rule_74947b0dd3d5_21 (e : Evidence) :
    review check_74947b0dd3d5_21 e = outcome check_74947b0dd3d5_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_74947b0dd3d5_21.context = .yes ∧ e.party check_74947b0dd3d5_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74947b0dd3d5_21.action = .yes ∧ qualification check_74947b0dd3d5_21 e = .yes :=
  review_iff check_74947b0dd3d5_21 e
example : tests check_74947b0dd3d5_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987ea93f5938ad
原文节选
第十八条（节选）　水文监测专用车辆、船只应当设置统一的标志。
适用语境与履行义务
-/
def check_989158f71ca5_18 : Rule :=
  ⟨"水文监测专用车辆、船只", "水文监测专用车辆、船只", "", "设置统一的标志", .duty⟩
theorem rule_989158f71ca5_18 (e : Evidence) :
    review check_989158f71ca5_18 e = outcome check_989158f71ca5_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_989158f71ca5_18.context = .yes ∧ e.party check_989158f71ca5_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_989158f71ca5_18.action = .yes ∧ qualification check_989158f71ca5_18 e = .yes :=
  review_iff check_989158f71ca5_18 e
example : tests check_989158f71ca5_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第十二条（节选）　在禁采期内，县级以上人民政府防汛指挥机构根据防汛抗洪的需要，有权在其管辖范围内作出紧急采砂的决定，所采砂石按照防洪物资管理规定使用。
适用语境与行使权利
-/
def check_21f949f58c39_12 : Rule :=
  ⟨"在禁采期内，县级以上人民政府防汛指挥机构根据防汛抗洪的需要", "在禁采期内，县级以上人民政府防汛指挥机构根据防汛抗洪的需要", "", "在其管辖范围内作出紧急采砂的决定，所采砂石按照防洪物资管理规定使用", .right⟩
theorem rule_21f949f58c39_12 (e : Evidence) :
    review check_21f949f58c39_12 e = outcome check_21f949f58c39_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_21f949f58c39_12.context = .yes ∧ e.party check_21f949f58c39_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_21f949f58c39_12.action = .yes ∧ qualification check_21f949f58c39_12 e = .yes :=
  review_iff check_21f949f58c39_12 e
example : tests check_21f949f58c39_12 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第三十二条（节选）　未经消费者书面授权，经营者不得使用或者提供给他人使用消费者的照片或者其他影像资料。
适用语境与禁止行为
-/
def check_9719d3949c56_32 : Rule :=
  ⟨"未经消费者书面授权", "经营者", "", "使用或者提供给他人使用消费者的照片或者其他影像资料", .ban⟩
theorem rule_9719d3949c56_32 (e : Evidence) :
    review check_9719d3949c56_32 e = outcome check_9719d3949c56_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_9719d3949c56_32.context = .yes ∧ e.party check_9719d3949c56_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9719d3949c56_32.action = .yes ∧ qualification check_9719d3949c56_32 e = .yes :=
  review_iff check_9719d3949c56_32 e
example : tests check_9719d3949c56_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第十三条（节选）　鼓励养殖水面的经营者合理利用水面，发展养殖生产，鼓励围栏养殖、网箱养鱼和稻田养鱼，各级人民政府应当在资金、物资、技术等方面给予扶持。
适用语境与履行义务
-/
def check_120c656d809b_13 : Rule :=
  ⟨"鼓励养殖水面的经营者合理利用水面，发展养殖生产，鼓励围栏养殖、网箱养鱼和稻田养鱼", "各级人民政府", "", "在资金、物资、技术等方面给予扶持", .duty⟩
theorem rule_120c656d809b_13 (e : Evidence) :
    review check_120c656d809b_13 e = outcome check_120c656d809b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_120c656d809b_13.context = .yes ∧ e.party check_120c656d809b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_120c656d809b_13.action = .yes ∧ qualification check_120c656d809b_13 e = .yes :=
  review_iff check_120c656d809b_13 e
example : tests check_120c656d809b_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcc92921161f
原文节选
第十八条（节选）　省人民政府、洞庭湖区设区的市、县（市、区）人民政府及其有关部门应当加强洞庭湖水情变化对湿地功能影响的监测和研究，科学实施洞庭湖湿地保护修复重大工程。
适用语境与履行义务
-/
def check_9e7caa90ef8e_18 : Rule :=
  ⟨"省人民政府、洞庭湖区设区的市、县（市、区）人民政府及其有关部门", "省人民政府、洞庭湖区设区的市、县（市、区）人民政府及其有关部门", "", "加强洞庭湖水情变化对湿地功能影响的监测和研究，科学实施洞庭湖湿地保护修复重大工程", .duty⟩
theorem rule_9e7caa90ef8e_18 (e : Evidence) :
    review check_9e7caa90ef8e_18 e = outcome check_9e7caa90ef8e_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e7caa90ef8e_18.context = .yes ∧ e.party check_9e7caa90ef8e_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e7caa90ef8e_18.action = .yes ∧ qualification check_9e7caa90ef8e_18 e = .yes :=
  review_iff check_9e7caa90ef8e_18 e
example : tests check_9e7caa90ef8e_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省烟花爆竹安全生产管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3f3cda9a5539
原文节选
第四条（节选）　未经过人脸、车辆识别门禁系统识别的从业人员、外来人员以及车辆，不得进入生产、储存区域。
适用语境与禁止行为
-/
def check_7e59aedcfc15_4 : Rule :=
  ⟨"未经过人脸、车辆识别门禁系统识别的从业人员、外来人员以及车辆", "未经过人脸、车辆识别门禁系统识别的从业人员、外来人员以及车辆", "", "进入生产、储存区域", .ban⟩
theorem rule_7e59aedcfc15_4 (e : Evidence) :
    review check_7e59aedcfc15_4 e = outcome check_7e59aedcfc15_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e59aedcfc15_4.context = .yes ∧ e.party check_7e59aedcfc15_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e59aedcfc15_4.action = .yes ∧ qualification check_7e59aedcfc15_4 e = .yes :=
  review_iff check_7e59aedcfc15_4 e
example : tests check_7e59aedcfc15_4 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第十条（节选）　探矿权人有权优先取得勘查作业区内矿产资源的采矿权。
限定方式与行使权利
-/
def check_f909db27834b_10 : Rule :=
  ⟨"探矿权人", "探矿权人", "优先", "取得勘查作业区内矿产资源的采矿权", .right⟩
theorem rule_f909db27834b_10 (e : Evidence) :
    review check_f909db27834b_10 e = outcome check_f909db27834b_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_f909db27834b_10.context = .yes ∧ e.party check_f909db27834b_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f909db27834b_10.action = .yes ∧ qualification check_f909db27834b_10 e = .yes :=
  review_iff check_f909db27834b_10 e
example : tests check_f909db27834b_10 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .unusedRight, .pending] := by rfl

/- 《湖南省社会保险基金监管条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391bf8685a7a
原文节选
第十七条（节选）　因持卡人死亡等原因终止人力资源社会保障业务的，或者换领社会保障卡的，持卡人或其代理人应当按规定办理社会保障卡注销。
适用语境与履行义务
-/
def check_6201debd981a_17 : Rule :=
  ⟨"因持卡人死亡等原因终止人力资源社会保障业务的，或者换领社会保障卡的", "持卡人或其代理人", "", "按规定办理社会保障卡注销", .duty⟩
theorem rule_6201debd981a_17 (e : Evidence) :
    review check_6201debd981a_17 e = outcome check_6201debd981a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_6201debd981a_17.context = .yes ∧ e.party check_6201debd981a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6201debd981a_17.action = .yes ∧ qualification check_6201debd981a_17 e = .yes :=
  review_iff check_6201debd981a_17 e
example : tests check_6201debd981a_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689132ef80918
原文节选
第二十三条（节选）　监护人应当对无行为能力和限制行为能力的被监护人切实履行监护责任。
适用语境与履行义务
-/
def check_786122e6c2d3_23 : Rule :=
  ⟨"监护人", "监护人", "", "对无行为能力和限制行为能力的被监护人切实履行监护责任", .duty⟩
theorem rule_786122e6c2d3_23 (e : Evidence) :
    review check_786122e6c2d3_23 e = outcome check_786122e6c2d3_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_786122e6c2d3_23.context = .yes ∧ e.party check_786122e6c2d3_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_786122e6c2d3_23.action = .yes ∧ qualification check_786122e6c2d3_23 e = .yes :=
  review_iff check_786122e6c2d3_23 e
example : tests check_786122e6c2d3_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7b324ee0
原文节选
第六条（节选）　科协可以依法开展民间国际科学技术交流，发展与国外科学技术团体和科学技术工作者的友好往来。
适用语境与选择办理
-/
def check_fd3023166bb4_6 : Rule :=
  ⟨"科协", "科协", "", "依法开展民间国际科学技术交流，发展与国外科学技术团体和科学技术工作者的友好往来", .choice⟩
theorem rule_fd3023166bb4_6 (e : Evidence) :
    review check_fd3023166bb4_6 e = outcome check_fd3023166bb4_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd3023166bb4_6.context = .yes ∧ e.party check_fd3023166bb4_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd3023166bb4_6.action = .yes ∧ qualification check_fd3023166bb4_6 e = .yes :=
  review_iff check_fd3023166bb4_6 e
example : tests check_fd3023166bb4_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湖南省细胞和基因产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bffcde32295
原文节选
第二十五条（节选）　委托生产的，应当签订委托协议和质量协议，确保产品质量安全。
适用语境与履行义务
-/
def check_872ae7fb70a9_25 : Rule :=
  ⟨"委托生产的", "委托生产的", "", "签订委托协议和质量协议，确保产品质量安全", .duty⟩
theorem rule_872ae7fb70a9_25 (e : Evidence) :
    review check_872ae7fb70a9_25 e = outcome check_872ae7fb70a9_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_872ae7fb70a9_25.context = .yes ∧ e.party check_872ae7fb70a9_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_872ae7fb70a9_25.action = .yes ∧ qualification check_872ae7fb70a9_25 e = .yes :=
  review_iff check_872ae7fb70a9_25 e
example : tests check_872ae7fb70a9_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第三十三条（节选）　被约谈的单位和个人应当及时整改。
限定方式与履行义务
-/
def check_b68416f482f4_33 : Rule :=
  ⟨"被约谈的单位和个人", "被约谈的单位和个人", "及时", "整改", .duty⟩
theorem rule_b68416f482f4_33 (e : Evidence) :
    review check_b68416f482f4_33 e = outcome check_b68416f482f4_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_b68416f482f4_33.context = .yes ∧ e.party check_b68416f482f4_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b68416f482f4_33.action = .yes ∧ qualification check_b68416f482f4_33 e = .yes :=
  review_iff check_b68416f482f4_33 e
example : tests check_b68416f482f4_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第十五条（节选）　凡违反本条例规定的行政事业性收费文件，任何单位和部门不得转发执行。
适用语境与禁止行为
-/
def check_0e36a742b807_15 : Rule :=
  ⟨"凡违反本条例规定的行政事业性收费文件", "任何单位和部门", "", "转发执行", .ban⟩
theorem rule_0e36a742b807_15 (e : Evidence) :
    review check_0e36a742b807_15 e = outcome check_0e36a742b807_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e36a742b807_15.context = .yes ∧ e.party check_0e36a742b807_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e36a742b807_15.action = .yes ∧ qualification check_0e36a742b807_15 e = .yes :=
  review_iff check_0e36a742b807_15 e
example : tests check_0e36a742b807_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b69034ea44e6
原文节选
第九条（节选）　招聘公告应当载明招聘的职位、人数、报名条件、薪酬待遇、需要提交的申请材料等内容。
适用语境与履行义务
-/
def check_59148009aa74_9 : Rule :=
  ⟨"招聘公告", "招聘公告", "", "载明招聘的职位、人数、报名条件、薪酬待遇、需要提交的申请材料等内容", .duty⟩
theorem rule_59148009aa74_9 (e : Evidence) :
    review check_59148009aa74_9 e = outcome check_59148009aa74_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_59148009aa74_9.context = .yes ∧ e.party check_59148009aa74_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59148009aa74_9.action = .yes ∧ qualification check_59148009aa74_9 e = .yes :=
  review_iff check_59148009aa74_9 e
example : tests check_59148009aa74_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第五条（节选）　国务院规定范围内的信件寄递业务，由邮政企业专营，其他单位和个人不得经营。
适用语境与禁止行为
-/
def check_02f218506635_5 : Rule :=
  ⟨"国务院规定范围内的信件寄递业务，由邮政企业专营", "其他单位和个人", "", "经营", .ban⟩
theorem rule_02f218506635_5 (e : Evidence) :
    review check_02f218506635_5 e = outcome check_02f218506635_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_02f218506635_5.context = .yes ∧ e.party check_02f218506635_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_02f218506635_5.action = .yes ∧ qualification check_02f218506635_5 e = .yes :=
  review_iff check_02f218506635_5 e
example : tests check_02f218506635_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖南省长株潭生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff1fdcd9f3065
原文节选
第九条（节选）　开展森林抚育、退化林修复，推进森林保护和可持续经营，进行林相调整，提升森林质量，绿心单位面积森林蓄积量应当高于全省平均水平。
适用语境与履行义务
-/
def check_a82c2c0dc2e1_9 : Rule :=
  ⟨"开展森林抚育、退化林修复，推进森林保护和可持续经营，进行林相调整，提升森林质量", "绿心单位面积森林蓄积量", "", "高于全省平均水平", .duty⟩
theorem rule_a82c2c0dc2e1_9 (e : Evidence) :
    review check_a82c2c0dc2e1_9 e = outcome check_a82c2c0dc2e1_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_a82c2c0dc2e1_9.context = .yes ∧ e.party check_a82c2c0dc2e1_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a82c2c0dc2e1_9.action = .yes ∧ qualification check_a82c2c0dc2e1_9 e = .yes :=
  review_iff check_a82c2c0dc2e1_9 e
example : tests check_a82c2c0dc2e1_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84ec580e309c
原文节选
第十九条（节选）　气象主管机构应当进行指导和检查。
适用语境与履行义务
-/
def check_b42ffe59787e_19 : Rule :=
  ⟨"气象主管机构", "气象主管机构", "", "进行指导和检查", .duty⟩
theorem rule_b42ffe59787e_19 (e : Evidence) :
    review check_b42ffe59787e_19 e = outcome check_b42ffe59787e_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b42ffe59787e_19.context = .yes ∧ e.party check_b42ffe59787e_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b42ffe59787e_19.action = .yes ∧ qualification check_b42ffe59787e_19 e = .yes :=
  review_iff check_b42ffe59787e_19 e
example : tests check_b42ffe59787e_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文节选
第十九条（节选）　非税收入应当通过国库单一账户体系征收、存储、退付、清算和核算。
适用语境与履行义务
-/
def check_a3755dbfc8d0_19 : Rule :=
  ⟨"非税收入", "非税收入", "", "通过国库单一账户体系征收、存储、退付、清算和核算", .duty⟩
theorem rule_a3755dbfc8d0_19 (e : Evidence) :
    review check_a3755dbfc8d0_19 e = outcome check_a3755dbfc8d0_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3755dbfc8d0_19.context = .yes ∧ e.party check_a3755dbfc8d0_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3755dbfc8d0_19.action = .yes ∧ qualification check_a3755dbfc8d0_19 e = .yes :=
  review_iff check_a3755dbfc8d0_19 e
example : tests check_a3755dbfc8d0_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文节选
第二十八条（节选）　饮用水水源保护区的水质应当不低于国家规定的标准。
适用语境与履行义务
-/
def check_f37370784f9c_28 : Rule :=
  ⟨"饮用水水源保护区的水质", "饮用水水源保护区的水质", "", "不低于国家规定的标准", .duty⟩
theorem rule_f37370784f9c_28 (e : Evidence) :
    review check_f37370784f9c_28 e = outcome check_f37370784f9c_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_f37370784f9c_28.context = .yes ∧ e.party check_f37370784f9c_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f37370784f9c_28.action = .yes ∧ qualification check_f37370784f9c_28 e = .yes :=
  review_iff check_f37370784f9c_28 e
example : tests check_f37370784f9c_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
