import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第三十七条（节选）　市、县（市、区）民政、应急管理主管部门应当对居家养老服务机构的工作人员进行安全宣传教育，
首项明确行为的履行义务
-/
def check_d74f3835b931_37 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市、区）民政、应急管理主管部门", "", "对居家养老服务机构的工作人员进行安全宣传教育", .duty⟩
theorem rule_d74f3835b931_37 (e : Evidence) :
    review check_d74f3835b931_37 e = outcome check_d74f3835b931_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_d74f3835b931_37.context = .yes ∧ e.party check_d74f3835b931_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d74f3835b931_37.action = .yes ∧ qualification check_d74f3835b931_37 e = .yes :=
  review_iff check_d74f3835b931_37 e
example : tests check_d74f3835b931_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第四条（节选）　村民委员会可以根据本条例制定村规民约，
首项明确行为的选择办理
-/
def check_1a48c0d79d73_4 : Rule :=
  ⟨"本条适用范围与共同条件", "村民委员会", "", "根据本条例制定村规民约", .choice⟩
theorem rule_1a48c0d79d73_4 (e : Evidence) :
    review check_1a48c0d79d73_4 e = outcome check_1a48c0d79d73_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a48c0d79d73_4.context = .yes ∧ e.party check_1a48c0d79d73_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a48c0d79d73_4.action = .yes ∧ qualification check_1a48c0d79d73_4 e = .yes :=
  review_iff check_1a48c0d79d73_4 e
example : tests check_1a48c0d79d73_4 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第三条（节选）　省人大常委会任命的国家机关工作人员，应当坚持中国共产党的领导，
首项明确行为的履行义务
-/
def check_810702b3ed5d_3 : Rule :=
  ⟨"省人大常委会任命的国家机关工作人员，", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导", .duty⟩
theorem rule_810702b3ed5d_3 (e : Evidence) :
    review check_810702b3ed5d_3 e = outcome check_810702b3ed5d_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_810702b3ed5d_3.context = .yes ∧ e.party check_810702b3ed5d_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_810702b3ed5d_3.action = .yes ∧ qualification check_810702b3ed5d_3 e = .yes :=
  review_iff check_810702b3ed5d_3 e
example : tests check_810702b3ed5d_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、便利化、国际化原则，
首项明确行为的履行义务
-/
def check_4cd3ec951b68_3 : Rule :=
  ⟨"优化营商环境", "本分句依上下文确定的适用主体", "", "坚持市场化、法治化、便利化、国际化原则", .duty⟩
theorem rule_4cd3ec951b68_3 (e : Evidence) :
    review check_4cd3ec951b68_3 e = outcome check_4cd3ec951b68_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cd3ec951b68_3.context = .yes ∧ e.party check_4cd3ec951b68_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cd3ec951b68_3.action = .yes ∧ qualification check_4cd3ec951b68_3 e = .yes :=
  review_iff check_4cd3ec951b68_3 e
example : tests check_4cd3ec951b68_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文节选
第十一条（节选）　符合条件的申请，登记部门应当即时予以受理，
首项明确行为的履行义务
-/
def check_ce545c71258e_11 : Rule :=
  ⟨"符合条件的申请", "登记部门", "", "即时予以受理", .duty⟩
theorem rule_ce545c71258e_11 (e : Evidence) :
    review check_ce545c71258e_11 e = outcome check_ce545c71258e_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce545c71258e_11.context = .yes ∧ e.party check_ce545c71258e_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce545c71258e_11.action = .yes ∧ qualification check_ce545c71258e_11 e = .yes :=
  review_iff check_ce545c71258e_11 e
example : tests check_ce545c71258e_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第七十条（节选）　设区的市、县（市、区）人民政府应当编制污染天气应急方案，
首项明确行为的履行义务
-/
def check_451fcd34a361_70 : Rule :=
  ⟨"本条适用范围与共同条件", "设区的市、县（市、区）人民政府", "", "编制污染天气应急方案", .duty⟩
theorem rule_451fcd34a361_70 (e : Evidence) :
    review check_451fcd34a361_70 e = outcome check_451fcd34a361_70.mode true ↔ e.sameEvent = true ∧
    e.applies check_451fcd34a361_70.context = .yes ∧ e.party check_451fcd34a361_70.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_451fcd34a361_70.action = .yes ∧ qualification check_451fcd34a361_70 e = .yes :=
  review_iff check_451fcd34a361_70 e
example : tests check_451fcd34a361_70 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第十一条（节选）　表彰奖励见义勇为人员应当公开进行，
首项明确行为的履行义务
-/
def check_0f8ef197873c_11 : Rule :=
  ⟨"本条适用范围与共同条件", "表彰奖励见义勇为人员", "", "公开进行", .duty⟩
theorem rule_0f8ef197873c_11 (e : Evidence) :
    review check_0f8ef197873c_11 e = outcome check_0f8ef197873c_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f8ef197873c_11.context = .yes ∧ e.party check_0f8ef197873c_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f8ef197873c_11.action = .yes ∧ qualification check_0f8ef197873c_11 e = .yes :=
  review_iff check_0f8ef197873c_11 e
example : tests check_0f8ef197873c_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718711c594629a
原文节选
第十条（节选）　女职工怀孕不满三个月、七个月以上以及在哺乳期内的，用人单位每天应当在工作时间内安排其一小时的休息或者哺乳时间，
首项明确行为的履行义务
-/
def check_6c1afcf18f76_10 : Rule :=
  ⟨"女职工怀孕不满三个月、七个月以上以及在哺乳期内的，用人单位每天", "本分句依上下文确定的适用主体", "", "在工作时间内安排其一小时的休息或者哺乳时间", .duty⟩
theorem rule_6c1afcf18f76_10 (e : Evidence) :
    review check_6c1afcf18f76_10 e = outcome check_6c1afcf18f76_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c1afcf18f76_10.context = .yes ∧ e.party check_6c1afcf18f76_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c1afcf18f76_10.action = .yes ∧ qualification check_6c1afcf18f76_10 e = .yes :=
  review_iff check_6c1afcf18f76_10 e
example : tests check_6c1afcf18f76_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第十一条（节选）　生产经营单位应当开展安全生产标准化建设，
首项明确行为的履行义务
-/
def check_9fd29a9da5cc_11 : Rule :=
  ⟨"本条适用范围与共同条件", "生产经营单位", "", "开展安全生产标准化建设", .duty⟩
theorem rule_9fd29a9da5cc_11 (e : Evidence) :
    review check_9fd29a9da5cc_11 e = outcome check_9fd29a9da5cc_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fd29a9da5cc_11.context = .yes ∧ e.party check_9fd29a9da5cc_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fd29a9da5cc_11.action = .yes ∧ qualification check_9fd29a9da5cc_11 e = .yes :=
  review_iff check_9fd29a9da5cc_11 e
example : tests check_9fd29a9da5cc_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第十五条（节选）　代表在审议议案和报告时，有权向本级有关国家机关提出询问，
首项明确行为的行使权利
-/
def check_79188b42c64e_15 : Rule :=
  ⟨"代表在审议议案和报告时，", "本分句依上下文确定的适用主体", "", "向本级有关国家机关提出询问", .right⟩
theorem rule_79188b42c64e_15 (e : Evidence) :
    review check_79188b42c64e_15 e = outcome check_79188b42c64e_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_79188b42c64e_15.context = .yes ∧ e.party check_79188b42c64e_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79188b42c64e_15.action = .yes ∧ qualification check_79188b42c64e_15 e = .yes :=
  review_iff check_79188b42c64e_15 e
example : tests check_79188b42c64e_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第五条（节选）　工会应当遵守、维护宪法和法律法规，
首项明确行为的履行义务
-/
def check_e6a3cf3b0c02_5 : Rule :=
  ⟨"工会", "本分句依上下文确定的适用主体", "", "遵守、维护宪法和法律法规", .duty⟩
theorem rule_e6a3cf3b0c02_5 (e : Evidence) :
    review check_e6a3cf3b0c02_5 e = outcome check_e6a3cf3b0c02_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6a3cf3b0c02_5.context = .yes ∧ e.party check_e6a3cf3b0c02_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6a3cf3b0c02_5.action = .yes ∧ qualification check_e6a3cf3b0c02_5 e = .yes :=
  review_iff check_e6a3cf3b0c02_5 e
example : tests check_e6a3cf3b0c02_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第八条（节选）　消费者有权自主选择提供商品或者服务的经营者，
首项明确行为的行使权利
-/
def check_daa5c4dc28a9_8 : Rule :=
  ⟨"消费者", "本分句依上下文确定的适用主体", "", "自主选择提供商品或者服务的经营者", .right⟩
theorem rule_daa5c4dc28a9_8 (e : Evidence) :
    review check_daa5c4dc28a9_8 e = outcome check_daa5c4dc28a9_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_daa5c4dc28a9_8.context = .yes ∧ e.party check_daa5c4dc28a9_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_daa5c4dc28a9_8.action = .yes ∧ qualification check_daa5c4dc28a9_8 e = .yes :=
  review_iff check_daa5c4dc28a9_8 e
example : tests check_daa5c4dc28a9_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第二十二条（节选）　工会依法维护职工生产安全的合法权益，对矿山企业违反有关安全的法律、法规或在生产过程中发现重大事故隐患和职业危害，有权提出意见，
首项明确行为的行使权利
-/
def check_536d3066d874_22 : Rule :=
  ⟨"工会依法维护职工生产安全的合法权益，对矿山企业违反有关安全的法律、法规或在生产过程中发现重大事故隐患和职业危害，", "本分句依上下文确定的适用主体", "", "提出意见", .right⟩
theorem rule_536d3066d874_22 (e : Evidence) :
    review check_536d3066d874_22 e = outcome check_536d3066d874_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_536d3066d874_22.context = .yes ∧ e.party check_536d3066d874_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_536d3066d874_22.action = .yes ∧ qualification check_536d3066d874_22 e = .yes :=
  review_iff check_536d3066d874_22 e
example : tests check_536d3066d874_22 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第十九条（节选）　调入地县级人民政府林业主管部门应当加强对进境林业植物及其产品调入地周边森林、林木的调查监测，
首项明确行为的履行义务
-/
def check_cdf282c000bd_19 : Rule :=
  ⟨"本条适用范围与共同条件", "调入地县级人民政府林业主管部门", "", "加强对进境林业植物及其产品调入地周边森林、林木的调查监测", .duty⟩
theorem rule_cdf282c000bd_19 (e : Evidence) :
    review check_cdf282c000bd_19 e = outcome check_cdf282c000bd_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_cdf282c000bd_19.context = .yes ∧ e.party check_cdf282c000bd_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cdf282c000bd_19.action = .yes ∧ qualification check_cdf282c000bd_19 e = .yes :=
  review_iff check_cdf282c000bd_19 e
example : tests check_cdf282c000bd_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第二十条（节选）　任何组织和个人使用文物保护单位或者明示保护的古建筑、纪念性建筑物，应当与当地文化行政管理部门签订《保护使用责任书》，
首项明确行为的履行义务
-/
def check_0bc4ca759e9e_20 : Rule :=
  ⟨"任何组织和个人使用文物保护单位或者明示保护的古建筑、纪念性建筑物，", "本分句依上下文确定的适用主体", "", "与当地文化行政管理部门签订《保护使用责任书》", .duty⟩
theorem rule_0bc4ca759e9e_20 (e : Evidence) :
    review check_0bc4ca759e9e_20 e = outcome check_0bc4ca759e9e_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bc4ca759e9e_20.context = .yes ∧ e.party check_0bc4ca759e9e_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bc4ca759e9e_20.action = .yes ∧ qualification check_0bc4ca759e9e_20 e = .yes :=
  review_iff check_0bc4ca759e9e_20 e
example : tests check_0bc4ca759e9e_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第二十九条（节选）　建立地理信息系统，应当采用全省统一标准的基础地理信息数据，
首项明确行为的履行义务
-/
def check_5ca802163610_29 : Rule :=
  ⟨"建立地理信息系统，", "本分句依上下文确定的适用主体", "", "采用全省统一标准的基础地理信息数据", .duty⟩
theorem rule_5ca802163610_29 (e : Evidence) :
    review check_5ca802163610_29 e = outcome check_5ca802163610_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ca802163610_29.context = .yes ∧ e.party check_5ca802163610_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ca802163610_29.action = .yes ∧ qualification check_5ca802163610_29 e = .yes :=
  review_iff check_5ca802163610_29 e
example : tests check_5ca802163610_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第十七条（节选）　限制开发区域的利用应当坚持保护为主，
首项明确行为的履行义务
-/
def check_f2574a4b8563_17 : Rule :=
  ⟨"限制开发区域的利用", "本分句依上下文确定的适用主体", "", "坚持保护为主", .duty⟩
theorem rule_f2574a4b8563_17 (e : Evidence) :
    review check_f2574a4b8563_17 e = outcome check_f2574a4b8563_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2574a4b8563_17.context = .yes ∧ e.party check_f2574a4b8563_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2574a4b8563_17.action = .yes ∧ qualification check_f2574a4b8563_17 e = .yes :=
  review_iff check_f2574a4b8563_17 e
example : tests check_f2574a4b8563_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第二十六条（节选）　沿海设区的市、县（市、区）人民政府有关部门应当按照各自职责建立生物物种入侵风险评估制度，
首项明确行为的履行义务
-/
def check_f2574a4b8563_26 : Rule :=
  ⟨"本条适用范围与共同条件", "沿海设区的市、县（市、区）人民政府有关部门", "", "按照各自职责建立生物物种入侵风险评估制度", .duty⟩
theorem rule_f2574a4b8563_26 (e : Evidence) :
    review check_f2574a4b8563_26 e = outcome check_f2574a4b8563_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2574a4b8563_26.context = .yes ∧ e.party check_f2574a4b8563_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2574a4b8563_26.action = .yes ∧ qualification check_f2574a4b8563_26 e = .yes :=
  review_iff check_f2574a4b8563_26 e
example : tests check_f2574a4b8563_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第三十四条（节选）　从事农家乐、民宿等经营活动的，应当落实防火分隔、安全疏散等消防安全措施，
首项明确行为的履行义务
-/
def check_ef8e53219b83_34 : Rule :=
  ⟨"从事农家乐、民宿等经营活动的，", "本分句依上下文确定的适用主体", "", "落实防火分隔、安全疏散等消防安全措施", .duty⟩
theorem rule_ef8e53219b83_34 (e : Evidence) :
    review check_ef8e53219b83_34 e = outcome check_ef8e53219b83_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef8e53219b83_34.context = .yes ∧ e.party check_ef8e53219b83_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef8e53219b83_34.action = .yes ∧ qualification check_ef8e53219b83_34 e = .yes :=
  review_iff check_ef8e53219b83_34 e
example : tests check_ef8e53219b83_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第十七条（节选）　娱乐场所和旅馆、洗浴、茶馆、酒吧、网吧、会所等经营服务场所的经营者、管理者，应当在场所显著位置设置禁毒警示标牌，
首项明确行为的履行义务
-/
def check_573f0acfc483_17 : Rule :=
  ⟨"娱乐场所和旅馆、洗浴、茶馆、酒吧、网吧、会所等经营服务场所的经营者、管理者，", "本分句依上下文确定的适用主体", "", "在场所显著位置设置禁毒警示标牌", .duty⟩
theorem rule_573f0acfc483_17 (e : Evidence) :
    review check_573f0acfc483_17 e = outcome check_573f0acfc483_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_573f0acfc483_17.context = .yes ∧ e.party check_573f0acfc483_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_573f0acfc483_17.action = .yes ∧ qualification check_573f0acfc483_17 e = .yes :=
  review_iff check_573f0acfc483_17 e
example : tests check_573f0acfc483_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第四十条（节选）　县级以上地方人民政府应当持续加大财政支持力度，
首项明确行为的履行义务
-/
def check_8bdf4ba8a836_40 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上地方人民政府", "", "持续加大财政支持力度", .duty⟩
theorem rule_8bdf4ba8a836_40 (e : Evidence) :
    review check_8bdf4ba8a836_40 e = outcome check_8bdf4ba8a836_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_8bdf4ba8a836_40.context = .yes ∧ e.party check_8bdf4ba8a836_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8bdf4ba8a836_40.action = .yes ∧ qualification check_8bdf4ba8a836_40 e = .yes :=
  review_iff check_8bdf4ba8a836_40 e
example : tests check_8bdf4ba8a836_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第三十三条（节选）　县级以上地方人民政府应当提高在艰苦、边远地区和在恶劣、危险环境中从事科学技术活动的科学技术人员的工作和生活待遇，
首项明确行为的履行义务
-/
def check_4463078aba46_33 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上地方人民政府", "", "提高在艰苦、边远地区和在恶劣、危险环境中从事科学技术活动的科学技术人员的工作和生活待遇", .duty⟩
theorem rule_4463078aba46_33 (e : Evidence) :
    review check_4463078aba46_33 e = outcome check_4463078aba46_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_4463078aba46_33.context = .yes ∧ e.party check_4463078aba46_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4463078aba46_33.action = .yes ∧ qualification check_4463078aba46_33 e = .yes :=
  review_iff check_4463078aba46_33 e
example : tests check_4463078aba46_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第四十八条（节选）　省人民政府应当将重大科学技术研究基础设施的建设纳入固定资产投资计划，
首项明确行为的履行义务
-/
def check_4463078aba46_48 : Rule :=
  ⟨"本条适用范围与共同条件", "省人民政府", "", "将重大科学技术研究基础设施的建设纳入固定资产投资计划", .duty⟩
theorem rule_4463078aba46_48 (e : Evidence) :
    review check_4463078aba46_48 e = outcome check_4463078aba46_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_4463078aba46_48.context = .yes ∧ e.party check_4463078aba46_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4463078aba46_48.action = .yes ∧ qualification check_4463078aba46_48 e = .yes :=
  review_iff check_4463078aba46_48 e
example : tests check_4463078aba46_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第十一条（节选）　国有土地出让或者划拨时，住房和城乡建设主管部门应当向自然资源主管部门提出绿色建筑等级要求等有关指标，
首项明确行为的履行义务
-/
def check_86fe564a3c5e_11 : Rule :=
  ⟨"国有土地出让或者划拨时", "住房和城乡建设主管部门", "", "向自然资源主管部门提出绿色建筑等级要求等有关指标", .duty⟩
theorem rule_86fe564a3c5e_11 (e : Evidence) :
    review check_86fe564a3c5e_11 e = outcome check_86fe564a3c5e_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_86fe564a3c5e_11.context = .yes ∧ e.party check_86fe564a3c5e_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_86fe564a3c5e_11.action = .yes ∧ qualification check_86fe564a3c5e_11 e = .yes :=
  review_iff check_86fe564a3c5e_11 e
example : tests check_86fe564a3c5e_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文节选
第二十二条（节选）　对国务院财政、价格主管部门或者会同有关部门制定的行政事业性收费规定，省人民政府有关业务主管部门应当结合本省实际提出执行标准，
首项明确行为的履行义务
-/
def check_f3d71c1a3787_22 : Rule :=
  ⟨"对国务院财政、价格主管部门或者会同有关部门制定的行政事业性收费规定", "省人民政府有关业务主管部门", "", "结合本省实际提出执行标准", .duty⟩
theorem rule_f3d71c1a3787_22 (e : Evidence) :
    review check_f3d71c1a3787_22 e = outcome check_f3d71c1a3787_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3d71c1a3787_22.context = .yes ∧ e.party check_f3d71c1a3787_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3d71c1a3787_22.action = .yes ∧ qualification check_f3d71c1a3787_22 e = .yes :=
  review_iff check_f3d71c1a3787_22 e
example : tests check_f3d71c1a3787_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第三十八条（节选）　行政执法机关对申请人提出的行政许可申请，对于依法可以当场作出行政许可决定，
首项明确行为的选择办理
-/
def check_10af3cef6da8_38 : Rule :=
  ⟨"行政执法机关对申请人提出的行政许可申请，对于依法", "本分句依上下文确定的适用主体", "", "当场作出行政许可决定", .choice⟩
theorem rule_10af3cef6da8_38 (e : Evidence) :
    review check_10af3cef6da8_38 e = outcome check_10af3cef6da8_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_10af3cef6da8_38.context = .yes ∧ e.party check_10af3cef6da8_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_10af3cef6da8_38.action = .yes ∧ qualification check_10af3cef6da8_38 e = .yes :=
  review_iff check_10af3cef6da8_38 e
example : tests check_10af3cef6da8_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第四十九条（节选）　行政许可、行政处罚、行政强制、行政征收等行政执法决定，行政执法机关应当在作出决定起七个工作日内公开执法机关、执法对象、执法类型、执法内容、执法结论等行政执法结果信息，
首项明确行为的履行义务
-/
def check_10af3cef6da8_49 : Rule :=
  ⟨"行政许可、行政处罚、行政强制、行政征收等行政执法决定", "行政执法机关", "", "在作出决定起七个工作日内公开执法机关、执法对象、执法类型、执法内容、执法结论等行政执法结果信息", .duty⟩
theorem rule_10af3cef6da8_49 (e : Evidence) :
    review check_10af3cef6da8_49 e = outcome check_10af3cef6da8_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_10af3cef6da8_49.context = .yes ∧ e.party check_10af3cef6da8_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_10af3cef6da8_49.action = .yes ∧ qualification check_10af3cef6da8_49 e = .yes :=
  review_iff check_10af3cef6da8_49 e
example : tests check_10af3cef6da8_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第三十条（节选）　确需引进的，应当进行风险分析，
首项明确行为的履行义务
-/
def check_73e408255b19_30 : Rule :=
  ⟨"确需引进的，", "本分句依上下文确定的适用主体", "", "进行风险分析", .duty⟩
theorem rule_73e408255b19_30 (e : Evidence) :
    review check_73e408255b19_30 e = outcome check_73e408255b19_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_73e408255b19_30.context = .yes ∧ e.party check_73e408255b19_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73e408255b19_30.action = .yes ∧ qualification check_73e408255b19_30 e = .yes :=
  review_iff check_73e408255b19_30 e
example : tests check_73e408255b19_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
