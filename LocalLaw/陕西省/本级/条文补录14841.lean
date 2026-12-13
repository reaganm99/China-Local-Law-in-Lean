import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第三十七条（节选）　〔争议调解〕职工代表、职工与企业经营者因民主管理事项发生争议，企业工会应当代表职工方与企业经营者协商解决。
适用语境与履行义务
-/
def check_e69b71c6de7d_37 : Rule :=
  ⟨"〔争议调解〕职工代表、职工与企业经营者因民主管理事项发生争议", "企业工会", "", "代表职工方与企业经营者协商解决", .duty⟩
theorem rule_e69b71c6de7d_37 (e : Evidence) :
    review check_e69b71c6de7d_37 e = outcome check_e69b71c6de7d_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_e69b71c6de7d_37.context = .yes ∧ e.party check_e69b71c6de7d_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e69b71c6de7d_37.action = .yes ∧ qualification check_e69b71c6de7d_37 e = .yes :=
  review_iff check_e69b71c6de7d_37 e
example : tests check_e69b71c6de7d_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第六十四条（节选）　对于同一检查对象的多个抽查检查事项，应当采取合并检查或者部门联合抽查检查的方式，原则上一年抽查检查一次性完成。
适用语境与履行义务
-/
def check_7d5f79c19065_64 : Rule :=
  ⟨"对于同一检查对象的多个抽查检查事项", "对于同一检查对象的多个抽查检查事项", "", "采取合并检查或者部门联合抽查检查的方式，原则上一年抽查检查一次性完成", .duty⟩
theorem rule_7d5f79c19065_64 (e : Evidence) :
    review check_7d5f79c19065_64 e = outcome check_7d5f79c19065_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d5f79c19065_64.context = .yes ∧ e.party check_7d5f79c19065_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d5f79c19065_64.action = .yes ∧ qualification check_7d5f79c19065_64 e = .yes :=
  review_iff check_7d5f79c19065_64 e
example : tests check_7d5f79c19065_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第二十条（节选）　司法鉴定人不得同时在两个以上司法鉴定机构从事司法鉴定业务。
适用语境与禁止行为
-/
def check_081fce7e2528_20 : Rule :=
  ⟨"司法鉴定人", "司法鉴定人", "", "同时在两个以上司法鉴定机构从事司法鉴定业务", .ban⟩
theorem rule_081fce7e2528_20 (e : Evidence) :
    review check_081fce7e2528_20 e = outcome check_081fce7e2528_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_081fce7e2528_20.context = .yes ∧ e.party check_081fce7e2528_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_081fce7e2528_20.action = .yes ∧ qualification check_081fce7e2528_20 e = .yes :=
  review_iff check_081fce7e2528_20 e
example : tests check_081fce7e2528_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第九条（节选）　县级以上人民代表大会常务委员会建立国有资产管理情况监督与预算监督相衔接的工作机制，对国有资产管理情况监督工作中反映的问题、提出的意见，作出的决议、决定，审计部门开展国有资产管理情况专项审计及审计查出突出问题的整改情况，涉及预算相关工作的，应当作为下一年度预算审查的重要依据和审查结果报告的重要参考。
适用语境与履行义务
-/
def check_b507347d699a_9 : Rule :=
  ⟨"县级以上人民代表大会常务委员会建立国有资产管理情况监督与预算监督相衔接的工作机制，对国有资产管理情况监督工作中反映的问题、提出的意见，作出的决议、决定，审计部门开展国有资产管理情况专项审计及审计查出突出问题的整改情况，涉及预算相关工作的", "县级以上人民代表大会常务委员会建立国有资产管理情况监督与预算监督相衔接的工作机制，对国有资产管理情况监督工作中反映的问题、提出的意见，作出的决议、决定，审计部门开展国有资产管理情况专项审计及审计查出突出问题的整改情况，涉及预算相关工作的", "", "作为下一年度预算审查的重要依据和审查结果报告的重要参考", .duty⟩
theorem rule_b507347d699a_9 (e : Evidence) :
    review check_b507347d699a_9 e = outcome check_b507347d699a_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_b507347d699a_9.context = .yes ∧ e.party check_b507347d699a_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b507347d699a_9.action = .yes ∧ qualification check_b507347d699a_9 e = .yes :=
  review_iff check_b507347d699a_9 e
example : tests check_b507347d699a_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第三十六条（节选）　地质灾害治理工程的勘查、设计、施工、监理应当符合国家有关标准和技术规范。
适用语境与履行义务
-/
def check_370b732889c7_36 : Rule :=
  ⟨"地质灾害治理工程的勘查、设计、施工、监理", "地质灾害治理工程的勘查、设计、施工、监理", "", "符合国家有关标准和技术规范", .duty⟩
theorem rule_370b732889c7_36 (e : Evidence) :
    review check_370b732889c7_36 e = outcome check_370b732889c7_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_370b732889c7_36.context = .yes ∧ e.party check_370b732889c7_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_370b732889c7_36.action = .yes ∧ qualification check_370b732889c7_36 e = .yes :=
  review_iff check_370b732889c7_36 e
example : tests check_370b732889c7_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第十四条（节选）　建筑物高度对水压的要求超过国家规定的水压标准时，建设单位应当自行设置蓄水池、加压站等二次供水设施。
适用语境与履行义务
-/
def check_d676c5667999_14 : Rule :=
  ⟨"建筑物高度对水压的要求超过国家规定的水压标准时", "建设单位", "", "自行设置蓄水池、加压站等二次供水设施", .duty⟩
theorem rule_d676c5667999_14 (e : Evidence) :
    review check_d676c5667999_14 e = outcome check_d676c5667999_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_d676c5667999_14.context = .yes ∧ e.party check_d676c5667999_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d676c5667999_14.action = .yes ∧ qualification check_d676c5667999_14 e = .yes :=
  review_iff check_d676c5667999_14 e
example : tests check_d676c5667999_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第十一条（节选）　提出议案的代表可以受邀请列席有关专门委员会审议议案的会议，发表意见。
适用语境与选择办理
-/
def check_b2b4f1052571_11 : Rule :=
  ⟨"提出议案的代表", "提出议案的代表", "", "受邀请列席有关专门委员会审议议案的会议，发表意见", .choice⟩
theorem rule_b2b4f1052571_11 (e : Evidence) :
    review check_b2b4f1052571_11 e = outcome check_b2b4f1052571_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2b4f1052571_11.context = .yes ∧ e.party check_b2b4f1052571_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2b4f1052571_11.action = .yes ∧ qualification check_b2b4f1052571_11 e = .yes :=
  review_iff check_b2b4f1052571_11 e
example : tests check_b2b4f1052571_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第十二条（节选）　代表有权对本级人民代表大会主席团的人选提出意见。
适用语境与行使权利
-/
def check_b2b4f1052571_12 : Rule :=
  ⟨"代表", "代表", "", "对本级人民代表大会主席团的人选提出意见", .right⟩
theorem rule_b2b4f1052571_12 (e : Evidence) :
    review check_b2b4f1052571_12 e = outcome check_b2b4f1052571_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2b4f1052571_12.context = .yes ∧ e.party check_b2b4f1052571_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2b4f1052571_12.action = .yes ∧ qualification check_b2b4f1052571_12 e = .yes :=
  review_iff check_b2b4f1052571_12 e
example : tests check_b2b4f1052571_12 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第十四条（节选）　质询案应当写明质询对象、质询的问题和内容。
适用语境与履行义务
-/
def check_b2b4f1052571_14 : Rule :=
  ⟨"质询案", "质询案", "", "写明质询对象、质询的问题和内容", .duty⟩
theorem rule_b2b4f1052571_14 (e : Evidence) :
    review check_b2b4f1052571_14 e = outcome check_b2b4f1052571_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2b4f1052571_14.context = .yes ∧ e.party check_b2b4f1052571_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2b4f1052571_14.action = .yes ∧ qualification check_b2b4f1052571_14 e = .yes :=
  review_iff check_b2b4f1052571_14 e
example : tests check_b2b4f1052571_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第十六条（节选）　罢免案应当写明罢免理由。
适用语境与履行义务
-/
def check_b2b4f1052571_16 : Rule :=
  ⟨"罢免案", "罢免案", "", "写明罢免理由", .duty⟩
theorem rule_b2b4f1052571_16 (e : Evidence) :
    review check_b2b4f1052571_16 e = outcome check_b2b4f1052571_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2b4f1052571_16.context = .yes ∧ e.party check_b2b4f1052571_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2b4f1052571_16.action = .yes ∧ qualification check_b2b4f1052571_16 e = .yes :=
  review_iff check_b2b4f1052571_16 e
example : tests check_b2b4f1052571_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第二十二条（节选）　代表小组应当建立活动制度，制定活动计划，并在本级人民代表大会常务委员会或者乡级人民代表大会主席团指导下，每年至少开展两次活动。
适用语境与履行义务
-/
def check_b2b4f1052571_22 : Rule :=
  ⟨"代表小组", "代表小组", "", "建立活动制度，制定活动计划，并在本级人民代表大会常务委员会或者乡级人民代表大会主席团指导下，每年至少开展两次活动", .duty⟩
theorem rule_b2b4f1052571_22 (e : Evidence) :
    review check_b2b4f1052571_22 e = outcome check_b2b4f1052571_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2b4f1052571_22.context = .yes ∧ e.party check_b2b4f1052571_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2b4f1052571_22.action = .yes ∧ qualification check_b2b4f1052571_22 e = .yes :=
  review_iff check_b2b4f1052571_22 e
example : tests check_b2b4f1052571_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第二十四条（节选）　代表应当按照本级人民代表大会常务委员会或者乡级人民代表大会主席团统一安排，对本级或者下级国家机关和有关单位的工作进行集中视察。
适用语境与履行义务
-/
def check_b2b4f1052571_24 : Rule :=
  ⟨"代表", "代表", "", "按照本级人民代表大会常务委员会或者乡级人民代表大会主席团统一安排，对本级或者下级国家机关和有关单位的工作进行集中视察", .duty⟩
theorem rule_b2b4f1052571_24 (e : Evidence) :
    review check_b2b4f1052571_24 e = outcome check_b2b4f1052571_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2b4f1052571_24.context = .yes ∧ e.party check_b2b4f1052571_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2b4f1052571_24.action = .yes ∧ qualification check_b2b4f1052571_24 e = .yes :=
  review_iff check_b2b4f1052571_24 e
example : tests check_b2b4f1052571_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第二十六条（节选）　有关机关和单位对报告中提出的意见和建议的研究处理情况应当向代表反馈。
适用语境与履行义务
-/
def check_b2b4f1052571_26 : Rule :=
  ⟨"有关机关和单位对报告中提出的意见和建议的研究处理情况", "有关机关和单位对报告中提出的意见和建议的研究处理情况", "", "向代表反馈", .duty⟩
theorem rule_b2b4f1052571_26 (e : Evidence) :
    review check_b2b4f1052571_26 e = outcome check_b2b4f1052571_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2b4f1052571_26.context = .yes ∧ e.party check_b2b4f1052571_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2b4f1052571_26.action = .yes ∧ qualification check_b2b4f1052571_26 e = .yes :=
  review_iff check_b2b4f1052571_26 e
example : tests check_b2b4f1052571_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第二十八条（节选）　〔列席会议〕县级以上各级人民代表大会代表可以应邀列席本级人民代表大会常务委员会会议、本级人民代表大会各专门委员会会议，参加本级人民代表大会常务委员会组织的执法检查和其他活动。
适用语境与选择办理
-/
def check_b2b4f1052571_28 : Rule :=
  ⟨"〔列席会议〕县级以上各级人民代表大会代表", "〔列席会议〕县级以上各级人民代表大会代表", "", "应邀列席本级人民代表大会常务委员会会议、本级人民代表大会各专门委员会会议，参加本级人民代表大会常务委员会组织的执法检查和其他活动", .choice⟩
theorem rule_b2b4f1052571_28 (e : Evidence) :
    review check_b2b4f1052571_28 e = outcome check_b2b4f1052571_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2b4f1052571_28.context = .yes ∧ e.party check_b2b4f1052571_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2b4f1052571_28.action = .yes ∧ qualification check_b2b4f1052571_28 e = .yes :=
  review_iff check_b2b4f1052571_28 e
example : tests check_b2b4f1052571_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第三十条（节选）　任何组织和个人不得对代表进行压制、打击报复。
适用语境与禁止行为
-/
def check_b2b4f1052571_30 : Rule :=
  ⟨"任何组织和个人", "任何组织和个人", "", "对代表进行压制、打击报复", .ban⟩
theorem rule_b2b4f1052571_30 (e : Evidence) :
    review check_b2b4f1052571_30 e = outcome check_b2b4f1052571_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2b4f1052571_30.context = .yes ∧ e.party check_b2b4f1052571_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2b4f1052571_30.action = .yes ∧ qualification check_b2b4f1052571_30 e = .yes :=
  review_iff check_b2b4f1052571_30 e
example : tests check_b2b4f1052571_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第四十条（节选）　代表的居住地、工作单位、户籍发生变动，代表应当及时函告本级人民代表大会常务委员会或者乡级人民代表大会主席团。
适用语境与履行义务
-/
def check_b2b4f1052571_40 : Rule :=
  ⟨"代表的居住地、工作单位、户籍发生变动", "代表", "", "及时函告本级人民代表大会常务委员会或者乡级人民代表大会主席团", .duty⟩
theorem rule_b2b4f1052571_40 (e : Evidence) :
    review check_b2b4f1052571_40 e = outcome check_b2b4f1052571_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2b4f1052571_40.context = .yes ∧ e.party check_b2b4f1052571_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2b4f1052571_40.action = .yes ∧ qualification check_b2b4f1052571_40 e = .yes :=
  review_iff check_b2b4f1052571_40 e
example : tests check_b2b4f1052571_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第二十四条（节选）　建设单位、施工单位在森林公园内进行工程项目建设以及搭建临时设施的，应当采取措施，避免对周围景物、景点、水体、地形地貌、林草植被造成破坏，竣工后及时清理现场，恢复原状。
适用语境与履行义务
-/
def check_47c4715ba7f8_24 : Rule :=
  ⟨"建设单位、施工单位在森林公园内进行工程项目建设以及搭建临时设施的", "建设单位、施工单位在森林公园内进行工程项目建设以及搭建临时设施的", "", "采取措施，避免对周围景物、景点、水体、地形地貌、林草植被造成破坏，竣工后及时清理现场，恢复原状", .duty⟩
theorem rule_47c4715ba7f8_24 (e : Evidence) :
    review check_47c4715ba7f8_24 e = outcome check_47c4715ba7f8_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_47c4715ba7f8_24.context = .yes ∧ e.party check_47c4715ba7f8_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47c4715ba7f8_24.action = .yes ∧ qualification check_47c4715ba7f8_24 e = .yes :=
  review_iff check_47c4715ba7f8_24 e
example : tests check_47c4715ba7f8_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文节选
第六条（节选）　在水工程管理、保护与经营工作中作出显著成绩的单位和个人，县级以上人民政府和水行政主管部门应当给予表彰和奖励。
适用语境与履行义务
-/
def check_7b5cea3799a4_6 : Rule :=
  ⟨"在水工程管理、保护与经营工作中作出显著成绩的单位和个人", "县级以上人民政府和水行政主管部门", "", "给予表彰和奖励", .duty⟩
theorem rule_7b5cea3799a4_6 (e : Evidence) :
    review check_7b5cea3799a4_6 e = outcome check_7b5cea3799a4_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b5cea3799a4_6.context = .yes ∧ e.party check_7b5cea3799a4_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b5cea3799a4_6.action = .yes ∧ qualification check_7b5cea3799a4_6 e = .yes :=
  review_iff check_7b5cea3799a4_6 e
example : tests check_7b5cea3799a4_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第四十六条（节选）　对于购买保价的快件，应当按照保价金额赔偿。
适用语境与履行义务
-/
def check_79513a30ca8f_46 : Rule :=
  ⟨"对于购买保价的快件", "对于购买保价的快件", "", "按照保价金额赔偿", .duty⟩
theorem rule_79513a30ca8f_46 (e : Evidence) :
    review check_79513a30ca8f_46 e = outcome check_79513a30ca8f_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_79513a30ca8f_46.context = .yes ∧ e.party check_79513a30ca8f_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79513a30ca8f_46.action = .yes ∧ qualification check_79513a30ca8f_46 e = .yes :=
  review_iff check_79513a30ca8f_46 e
example : tests check_79513a30ca8f_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第六十五条（节选）　经业主共同决定，可以对业主委员会成员或者物业管理委员会中的业主代表成员发放工作津贴。
适用语境与选择办理
-/
def check_8fbd45f5ed53_65 : Rule :=
  ⟨"经业主共同决定", "经业主共同决定", "", "对业主委员会成员或者物业管理委员会中的业主代表成员发放工作津贴", .choice⟩
theorem rule_8fbd45f5ed53_65 (e : Evidence) :
    review check_8fbd45f5ed53_65 e = outcome check_8fbd45f5ed53_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_8fbd45f5ed53_65.context = .yes ∧ e.party check_8fbd45f5ed53_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8fbd45f5ed53_65.action = .yes ∧ qualification check_8fbd45f5ed53_65 e = .yes :=
  review_iff check_8fbd45f5ed53_65 e
example : tests check_8fbd45f5ed53_65 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第八条（节选）　对在电力设施和电能保护工作中做出显著成绩的单位和个人，县级以上人民政府及有关部门应当给予表彰和奖励。
适用语境与履行义务
-/
def check_4fd6db380f87_8 : Rule :=
  ⟨"对在电力设施和电能保护工作中做出显著成绩的单位和个人", "县级以上人民政府及有关部门", "", "给予表彰和奖励", .duty⟩
theorem rule_4fd6db380f87_8 (e : Evidence) :
    review check_4fd6db380f87_8 e = outcome check_4fd6db380f87_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fd6db380f87_8.context = .yes ∧ e.party check_4fd6db380f87_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fd6db380f87_8.action = .yes ∧ qualification check_4fd6db380f87_8 e = .yes :=
  review_iff check_4fd6db380f87_8 e
example : tests check_4fd6db380f87_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第五十八条（节选）　探矿权人被吊销勘查许可证的，自勘查许可证被吊销之日起六个月内不得再申请探矿权。
适用语境与禁止行为
-/
def check_eca64a133a9b_58 : Rule :=
  ⟨"探矿权人被吊销勘查许可证的", "自勘查许可证被吊销之日起六个月内", "", "再申请探矿权", .ban⟩
theorem rule_eca64a133a9b_58 (e : Evidence) :
    review check_eca64a133a9b_58 e = outcome check_eca64a133a9b_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_eca64a133a9b_58.context = .yes ∧ e.party check_eca64a133a9b_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eca64a133a9b_58.action = .yes ∧ qualification check_eca64a133a9b_58 e = .yes :=
  review_iff check_eca64a133a9b_58 e
example : tests check_eca64a133a9b_58 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第十六条（节选）　省人民政府规定和批准的收费应当报国务院和省人民代表大会常务委员会备案。
适用语境与履行义务
-/
def check_3a6329e2eed0_16 : Rule :=
  ⟨"省人民政府规定和批准的收费", "省人民政府规定和批准的收费", "", "报国务院和省人民代表大会常务委员会备案", .duty⟩
theorem rule_3a6329e2eed0_16 (e : Evidence) :
    review check_3a6329e2eed0_16 e = outcome check_3a6329e2eed0_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a6329e2eed0_16.context = .yes ∧ e.party check_3a6329e2eed0_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a6329e2eed0_16.action = .yes ∧ qualification check_3a6329e2eed0_16 e = .yes :=
  review_iff check_3a6329e2eed0_16 e
example : tests check_3a6329e2eed0_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第三十条（节选）　财政部门、价格主管部门应当对行政事业性收费项目和收费标准的执行情况进行监测，并根据社会经济发展和收费依据的变化，依法适时调整或者提出调整意见。
适用语境与履行义务
-/
def check_3a6329e2eed0_30 : Rule :=
  ⟨"财政部门、价格主管部门", "财政部门、价格主管部门", "", "对行政事业性收费项目和收费标准的执行情况进行监测，并根据社会经济发展和收费依据的变化，依法适时调整或者提出调整意见", .duty⟩
theorem rule_3a6329e2eed0_30 (e : Evidence) :
    review check_3a6329e2eed0_30 e = outcome check_3a6329e2eed0_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a6329e2eed0_30.context = .yes ∧ e.party check_3a6329e2eed0_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a6329e2eed0_30.action = .yes ∧ qualification check_3a6329e2eed0_30 e = .yes :=
  review_iff check_3a6329e2eed0_30 e
example : tests check_3a6329e2eed0_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
