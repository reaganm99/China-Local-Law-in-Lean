import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第二十八条（节选）　自贸试验区应当加强对重大金融风险的识别和系统性金融风险的防范，
首项明确行为的履行义务
-/
def check_655c23a0381a_28 : Rule :=
  ⟨"自贸试验区", "本分句依上下文确定的适用主体", "", "加强对重大金融风险的识别和系统性金融风险的防范", .duty⟩
theorem rule_655c23a0381a_28 (e : Evidence) :
    review check_655c23a0381a_28 e = outcome check_655c23a0381a_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_655c23a0381a_28.context = .yes ∧ e.party check_655c23a0381a_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_655c23a0381a_28.action = .yes ∧ qualification check_655c23a0381a_28 e = .yes :=
  review_iff check_655c23a0381a_28 e
example : tests check_655c23a0381a_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第四十三条（节选）　信息化工作应当坚持安全与发展并重，
首项明确行为的履行义务
-/
def check_c9b994ca9f88_43 : Rule :=
  ⟨"本条适用范围与共同条件", "信息化工作", "", "坚持安全与发展并重", .duty⟩
theorem rule_c9b994ca9f88_43 (e : Evidence) :
    review check_c9b994ca9f88_43 e = outcome check_c9b994ca9f88_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9b994ca9f88_43.context = .yes ∧ e.party check_c9b994ca9f88_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9b994ca9f88_43.action = .yes ∧ qualification check_c9b994ca9f88_43 e = .yes :=
  review_iff check_c9b994ca9f88_43 e
example : tests check_c9b994ca9f88_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文节选
第二十一条（节选）　河北雄安新区应当推动科技创新与产业创新深度融合，
首项明确行为的履行义务
-/
def check_094226f769fc_21 : Rule :=
  ⟨"河北雄安新区", "本分句依上下文确定的适用主体", "", "推动科技创新与产业创新深度融合", .duty⟩
theorem rule_094226f769fc_21 (e : Evidence) :
    review check_094226f769fc_21 e = outcome check_094226f769fc_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_094226f769fc_21.context = .yes ∧ e.party check_094226f769fc_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_094226f769fc_21.action = .yes ∧ qualification check_094226f769fc_21 e = .yes :=
  review_iff check_094226f769fc_21 e
example : tests check_094226f769fc_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第三十八条（节选）　公安机关应当加强对辅警遵守法律法规和履行职责情况的监督，
首项明确行为的履行义务
-/
def check_b4cb86695b0f_38 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关", "", "加强对辅警遵守法律法规和履行职责情况的监督", .duty⟩
theorem rule_b4cb86695b0f_38 (e : Evidence) :
    review check_b4cb86695b0f_38 e = outcome check_b4cb86695b0f_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4cb86695b0f_38.context = .yes ∧ e.party check_b4cb86695b0f_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4cb86695b0f_38.action = .yes ∧ qualification check_b4cb86695b0f_38 e = .yes :=
  review_iff check_b4cb86695b0f_38 e
example : tests check_b4cb86695b0f_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第八条（节选）　农民工有权依法参加工会，
首项明确行为的行使权利
-/
def check_452f45bcf5e9_8 : Rule :=
  ⟨"农民工", "本分句依上下文确定的适用主体", "依法", "参加工会", .right⟩
theorem rule_452f45bcf5e9_8 (e : Evidence) :
    review check_452f45bcf5e9_8 e = outcome check_452f45bcf5e9_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_452f45bcf5e9_8.context = .yes ∧ e.party check_452f45bcf5e9_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_452f45bcf5e9_8.action = .yes ∧ qualification check_452f45bcf5e9_8 e = .yes :=
  review_iff check_452f45bcf5e9_8 e
example : tests check_452f45bcf5e9_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .unusedRight, .pending] := by rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第十七条（节选）　综治机构对见义勇为行为进行调查核实时，见义勇为受益人以及其他知情人应当予以协助，
首项明确行为的履行义务
-/
def check_98777e5c8912_17 : Rule :=
  ⟨"综治机构对见义勇为行为进行调查核实时，见义勇为受益人以及其他知情人", "本分句依上下文确定的适用主体", "", "予以协助", .duty⟩
theorem rule_98777e5c8912_17 (e : Evidence) :
    review check_98777e5c8912_17 e = outcome check_98777e5c8912_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_98777e5c8912_17.context = .yes ∧ e.party check_98777e5c8912_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98777e5c8912_17.action = .yes ∧ qualification check_98777e5c8912_17 e = .yes :=
  review_iff check_98777e5c8912_17 e
example : tests check_98777e5c8912_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第二十条（节选）　生产经营单位应当加强班组建设，
首项明确行为的履行义务
-/
def check_16c5d607e5bb_20 : Rule :=
  ⟨"本条适用范围与共同条件", "生产经营单位", "", "加强班组建设", .duty⟩
theorem rule_16c5d607e5bb_20 (e : Evidence) :
    review check_16c5d607e5bb_20 e = outcome check_16c5d607e5bb_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_16c5d607e5bb_20.context = .yes ∧ e.party check_16c5d607e5bb_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16c5d607e5bb_20.action = .yes ∧ qualification check_16c5d607e5bb_20 e = .yes :=
  review_iff check_16c5d607e5bb_20 e
example : tests check_16c5d607e5bb_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第六十三条（节选）　宗教团体、宗教院校或者宗教活动场所有前款行为，情节严重的，有关部门应当采取必要的措施对其进行整顿，
首项明确行为的履行义务
-/
def check_111af4b3a8ea_63 : Rule :=
  ⟨"宗教团体、宗教院校或者宗教活动场所有前款行为，情节严重的", "有关部门", "", "采取必要的措施对其进行整顿", .duty⟩
theorem rule_111af4b3a8ea_63 (e : Evidence) :
    review check_111af4b3a8ea_63 e = outcome check_111af4b3a8ea_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_111af4b3a8ea_63.context = .yes ∧ e.party check_111af4b3a8ea_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_111af4b3a8ea_63.action = .yes ∧ qualification check_111af4b3a8ea_63 e = .yes :=
  review_iff check_111af4b3a8ea_63 e
example : tests check_111af4b3a8ea_63 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第三十五条（节选）　常务委员会实施执法检查，应当组成执法检查组，
首项明确行为的履行义务
-/
def check_8d5e0ad5b425_35 : Rule :=
  ⟨"常务委员会实施执法检查，", "本分句依上下文确定的适用主体", "", "组成执法检查组", .duty⟩
theorem rule_8d5e0ad5b425_35 (e : Evidence) :
    review check_8d5e0ad5b425_35 e = outcome check_8d5e0ad5b425_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d5e0ad5b425_35.context = .yes ∧ e.party check_8d5e0ad5b425_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d5e0ad5b425_35.action = .yes ∧ qualification check_8d5e0ad5b425_35 e = .yes :=
  review_iff check_8d5e0ad5b425_35 e
example : tests check_8d5e0ad5b425_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第五十五条（节选）　常务委员会组成人员提出询问、质询案，要求有关机关提供相关材料的，有关机关应当如实提供，
首项明确行为的履行义务
-/
def check_8d5e0ad5b425_55 : Rule :=
  ⟨"常务委员会组成人员提出询问、质询案，要求有关机关提供相关材料的", "有关机关", "", "如实提供", .duty⟩
theorem rule_8d5e0ad5b425_55 (e : Evidence) :
    review check_8d5e0ad5b425_55 e = outcome check_8d5e0ad5b425_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d5e0ad5b425_55.context = .yes ∧ e.party check_8d5e0ad5b425_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d5e0ad5b425_55.action = .yes ∧ qualification check_8d5e0ad5b425_55 e = .yes :=
  review_iff check_8d5e0ad5b425_55 e
example : tests check_8d5e0ad5b425_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第八条（节选）　依法应当登记的非机动车，
首项明确行为的履行义务
-/
def check_50416c5d08e1_8 : Rule :=
  ⟨"依法", "本分句依上下文确定的适用主体", "", "登记的非机动车", .duty⟩
theorem rule_50416c5d08e1_8 (e : Evidence) :
    review check_50416c5d08e1_8 e = outcome check_50416c5d08e1_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_50416c5d08e1_8.context = .yes ∧ e.party check_50416c5d08e1_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50416c5d08e1_8.action = .yes ∧ qualification check_50416c5d08e1_8 e = .yes :=
  review_iff check_50416c5d08e1_8 e
example : tests check_50416c5d08e1_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第十四条（节选）　规划行政主管部门在审批城市道路沿线的大型建筑以及其他重大建设项目时，应当会同公安机关交通管理等部门进行交通影响评价，
首项明确行为的履行义务
-/
def check_50416c5d08e1_14 : Rule :=
  ⟨"规划行政主管部门在审批城市道路沿线的大型建筑以及其他重大建设项目时，", "本分句依上下文确定的适用主体", "", "会同公安机关交通管理等部门进行交通影响评价", .duty⟩
theorem rule_50416c5d08e1_14 (e : Evidence) :
    review check_50416c5d08e1_14 e = outcome check_50416c5d08e1_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_50416c5d08e1_14.context = .yes ∧ e.party check_50416c5d08e1_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50416c5d08e1_14.action = .yes ∧ qualification check_50416c5d08e1_14 e = .yes :=
  review_iff check_50416c5d08e1_14 e
example : tests check_50416c5d08e1_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第六十三条（节选）　上级公安机关交通管理部门应当对下级公安机关交通管理部门加强监督，
首项明确行为的履行义务
-/
def check_50416c5d08e1_63 : Rule :=
  ⟨"本条适用范围与共同条件", "上级公安机关交通管理部门", "", "对下级公安机关交通管理部门加强监督", .duty⟩
theorem rule_50416c5d08e1_63 (e : Evidence) :
    review check_50416c5d08e1_63 e = outcome check_50416c5d08e1_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_50416c5d08e1_63.context = .yes ∧ e.party check_50416c5d08e1_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50416c5d08e1_63.action = .yes ∧ qualification check_50416c5d08e1_63 e = .yes :=
  review_iff check_50416c5d08e1_63 e
example : tests check_50416c5d08e1_63 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b
原文节选
第十八条（节选）　人力资源社会保障、卫生和计划生育等部门应当完善基本医疗保险政策，
首项明确行为的履行义务
-/
def check_4a5cec0e75f6_18 : Rule :=
  ⟨"本条适用范围与共同条件", "人力资源社会保障、卫生和计划生育等部门", "", "完善基本医疗保险政策", .duty⟩
theorem rule_4a5cec0e75f6_18 (e : Evidence) :
    review check_4a5cec0e75f6_18 e = outcome check_4a5cec0e75f6_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a5cec0e75f6_18.context = .yes ∧ e.party check_4a5cec0e75f6_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a5cec0e75f6_18.action = .yes ∧ qualification check_4a5cec0e75f6_18 e = .yes :=
  review_iff check_4a5cec0e75f6_18 e
example : tests check_4a5cec0e75f6_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第四十五条（节选）　村民委员会、居民委员会应当协助乡镇人民政府、街道办事处开展平安建设工作，
首项明确行为的履行义务
-/
def check_64f30e7d3c81_45 : Rule :=
  ⟨"本条适用范围与共同条件", "村民委员会、居民委员会", "", "协助乡镇人民政府、街道办事处开展平安建设工作", .duty⟩
theorem rule_64f30e7d3c81_45 (e : Evidence) :
    review check_64f30e7d3c81_45 e = outcome check_64f30e7d3c81_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_64f30e7d3c81_45.context = .yes ∧ e.party check_64f30e7d3c81_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64f30e7d3c81_45.action = .yes ∧ qualification check_64f30e7d3c81_45 e = .yes :=
  review_iff check_64f30e7d3c81_45 e
example : tests check_64f30e7d3c81_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第十五条（节选）　县级人民政府兵役机关应当组织核验男性公民初次兵役登记信息，
首项明确行为的履行义务
-/
def check_e6db9c955604_15 : Rule :=
  ⟨"本条适用范围与共同条件", "县级人民政府兵役机关", "", "组织核验男性公民初次兵役登记信息", .duty⟩
theorem rule_e6db9c955604_15 (e : Evidence) :
    review check_e6db9c955604_15 e = outcome check_e6db9c955604_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6db9c955604_15.context = .yes ∧ e.party check_e6db9c955604_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6db9c955604_15.action = .yes ∧ qualification check_e6db9c955604_15 e = .yes :=
  review_iff check_e6db9c955604_15 e
example : tests check_e6db9c955604_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第十八条（节选）　县级以上人民政府兵役机关和教育、人力资源社会保障等部门以及共产主义青年团应当建立健全兵员预征预储工作机制，
首项明确行为的履行义务
-/
def check_e6db9c955604_18 : Rule :=
  ⟨"县级以上人民政府兵役机关和教育、人力资源社会保障等部门以及共产主义青年团", "本分句依上下文确定的适用主体", "", "建立健全兵员预征预储工作机制", .duty⟩
theorem rule_e6db9c955604_18 (e : Evidence) :
    review check_e6db9c955604_18 e = outcome check_e6db9c955604_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6db9c955604_18.context = .yes ∧ e.party check_e6db9c955604_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6db9c955604_18.action = .yes ∧ qualification check_e6db9c955604_18 e = .yes :=
  review_iff check_e6db9c955604_18 e
example : tests check_e6db9c955604_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第三十五条（节选）　县级人民政府征兵办公室应当组织召开会议集体审定新兵，
首项明确行为的履行义务
-/
def check_e6db9c955604_35 : Rule :=
  ⟨"县级人民政府征兵办公室", "本分句依上下文确定的适用主体", "", "组织召开会议集体审定新兵", .duty⟩
theorem rule_e6db9c955604_35 (e : Evidence) :
    review check_e6db9c955604_35 e = outcome check_e6db9c955604_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6db9c955604_35.context = .yes ∧ e.party check_e6db9c955604_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6db9c955604_35.action = .yes ∧ qualification check_e6db9c955604_35 e = .yes :=
  review_iff check_e6db9c955604_35 e
example : tests check_e6db9c955604_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ada367b5042b
原文节选
第十一条（节选）　参加基本医疗保险的京津冀社会保障卡持卡人，可以持社会保障卡在三地的定点医药机构就医购药，
首项明确行为的选择办理
-/
def check_e02e09e1c7c2_11 : Rule :=
  ⟨"参加基本医疗保险的京津冀社会保障卡持卡人，", "本分句依上下文确定的适用主体", "", "持社会保障卡在三地的定点医药机构就医购药", .choice⟩
theorem rule_e02e09e1c7c2_11 (e : Evidence) :
    review check_e02e09e1c7c2_11 e = outcome check_e02e09e1c7c2_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_e02e09e1c7c2_11.context = .yes ∧ e.party check_e02e09e1c7c2_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e02e09e1c7c2_11.action = .yes ∧ qualification check_e02e09e1c7c2_11 e = .yes :=
  review_iff check_e02e09e1c7c2_11 e
example : tests check_e02e09e1c7c2_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第十三条（节选）　公民应当维护社区文明，
首项明确行为的履行义务
-/
def check_011995cd4a72_13 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "维护社区文明", .duty⟩
theorem rule_011995cd4a72_13 (e : Evidence) :
    review check_011995cd4a72_13 e = outcome check_011995cd4a72_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_011995cd4a72_13.context = .yes ∧ e.party check_011995cd4a72_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_011995cd4a72_13.action = .yes ∧ qualification check_011995cd4a72_13 e = .yes :=
  review_iff check_011995cd4a72_13 e
example : tests check_011995cd4a72_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第十五条（节选）　公民应当文明使用网络，
首项明确行为的履行义务
-/
def check_011995cd4a72_15 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "文明使用网络", .duty⟩
theorem rule_011995cd4a72_15 (e : Evidence) :
    review check_011995cd4a72_15 e = outcome check_011995cd4a72_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_011995cd4a72_15.context = .yes ∧ e.party check_011995cd4a72_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_011995cd4a72_15.action = .yes ∧ qualification check_011995cd4a72_15 e = .yes :=
  review_iff check_011995cd4a72_15 e
example : tests check_011995cd4a72_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第四十条（节选）　公民违反本条例的规定实施不文明行为，情节严重、社会影响恶劣的，有关行政执法部门可以向其所在单位、居住社区通报或者采取适当方式、在适当范围和时限内向社会公布其行为事实、证据等信息，
首项明确行为的选择办理
-/
def check_011995cd4a72_40 : Rule :=
  ⟨"公民违反本条例的规定实施不文明行为，情节严重、社会影响恶劣的", "有关行政执法部门", "", "向其所在单位、居住社区通报或者采取适当方式、在适当范围和时限内向社会公布其行为事实、证据等信息", .choice⟩
theorem rule_011995cd4a72_40 (e : Evidence) :
    review check_011995cd4a72_40 e = outcome check_011995cd4a72_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_011995cd4a72_40.context = .yes ∧ e.party check_011995cd4a72_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_011995cd4a72_40.action = .yes ∧ qualification check_011995cd4a72_40 e = .yes :=
  review_iff check_011995cd4a72_40 e
example : tests check_011995cd4a72_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文节选
第四十四条（节选）　县级以上人民政府及其科学技术、发展改革、能源等部门应当完善支持新能源创新发展的体制机制和政策措施，
首项明确行为的履行义务
-/
def check_d5f07b27a876_44 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府及其科学技术、发展改革、能源等部门", "", "完善支持新能源创新发展的体制机制和政策措施", .duty⟩
theorem rule_d5f07b27a876_44 (e : Evidence) :
    review check_d5f07b27a876_44 e = outcome check_d5f07b27a876_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5f07b27a876_44.context = .yes ∧ e.party check_d5f07b27a876_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5f07b27a876_44.action = .yes ∧ qualification check_d5f07b27a876_44 e = .yes :=
  review_iff check_d5f07b27a876_44 e
example : tests check_d5f07b27a876_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第二十五条（节选）　从事儿童保教和膳食工作的人员应当定期到县级以上医疗保健机构进行体格检查，
首项明确行为的履行义务
-/
def check_78aeaaba71f9_25 : Rule :=
  ⟨"本条适用范围与共同条件", "从事儿童保教和膳食工作的人员", "定期", "到县级以上医疗保健机构进行体格检查", .duty⟩
theorem rule_78aeaaba71f9_25 (e : Evidence) :
    review check_78aeaaba71f9_25 e = outcome check_78aeaaba71f9_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_78aeaaba71f9_25.context = .yes ∧ e.party check_78aeaaba71f9_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78aeaaba71f9_25.action = .yes ∧ qualification check_78aeaaba71f9_25 e = .yes :=
  review_iff check_78aeaaba71f9_25 e
example : tests check_78aeaaba71f9_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文节选
第十五条（节选）　建筑装饰装修需要动用明火或者进行焊接作业的，施工单位和装修人应当建立并遵守动火审批和消防安全制度，
首项明确行为的履行义务
-/
def check_a922e41480ae_15 : Rule :=
  ⟨"建筑装饰装修需要动用明火或者进行焊接作业的，施工单位和装修人", "本分句依上下文确定的适用主体", "", "建立并遵守动火审批和消防安全制度", .duty⟩
theorem rule_a922e41480ae_15 (e : Evidence) :
    review check_a922e41480ae_15 e = outcome check_a922e41480ae_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_a922e41480ae_15.context = .yes ∧ e.party check_a922e41480ae_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a922e41480ae_15.action = .yes ∧ qualification check_a922e41480ae_15 e = .yes :=
  review_iff check_a922e41480ae_15 e
example : tests check_a922e41480ae_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省河湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
原文节选
第三十七条（节选）　穿、跨、临河湖以及穿堤的桥梁、码头、道路、渡口、管道、缆线、取水、排水、监测等工程设施的建设单位、产权单位或者使用单位，应当对设施进行日常检查和维护，
首项明确行为的履行义务
-/
def check_35e914854612_37 : Rule :=
  ⟨"穿、跨、临河湖以及穿堤的桥梁、码头、道路、渡口、管道、缆线、取水、排水、监测等工程设施的建设单位、产权单位或者使用单位，", "本分句依上下文确定的适用主体", "", "对设施进行日常检查和维护", .duty⟩
theorem rule_35e914854612_37 (e : Evidence) :
    review check_35e914854612_37 e = outcome check_35e914854612_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_35e914854612_37.context = .yes ∧ e.party check_35e914854612_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35e914854612_37.action = .yes ∧ qualification check_35e914854612_37 e = .yes :=
  review_iff check_35e914854612_37 e
example : tests check_35e914854612_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文节选
第四条（节选）　省和沿海的设区的市、县（市、区）人民政府应当加强对沿海船舶边防治安管理工作的领导，
首项明确行为的履行义务
-/
def check_5fe9abf6c46b_4 : Rule :=
  ⟨"本条适用范围与共同条件", "省和沿海的设区的市、县（市、区）人民政府", "", "加强对沿海船舶边防治安管理工作的领导", .duty⟩
theorem rule_5fe9abf6c46b_4 (e : Evidence) :
    review check_5fe9abf6c46b_4 e = outcome check_5fe9abf6c46b_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fe9abf6c46b_4.context = .yes ∧ e.party check_5fe9abf6c46b_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fe9abf6c46b_4.action = .yes ∧ qualification check_5fe9abf6c46b_4 e = .yes :=
  review_iff check_5fe9abf6c46b_4 e
example : tests check_5fe9abf6c46b_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文节选
第二十四条（节选）　出海生产作业人员应当接受公安边防机关的检查，
首项明确行为的履行义务
-/
def check_5fe9abf6c46b_24 : Rule :=
  ⟨"本条适用范围与共同条件", "出海生产作业人员", "", "接受公安边防机关的检查", .duty⟩
theorem rule_5fe9abf6c46b_24 (e : Evidence) :
    review check_5fe9abf6c46b_24 e = outcome check_5fe9abf6c46b_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fe9abf6c46b_24.context = .yes ∧ e.party check_5fe9abf6c46b_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fe9abf6c46b_24.action = .yes ∧ qualification check_5fe9abf6c46b_24 e = .yes :=
  review_iff check_5fe9abf6c46b_24 e
example : tests check_5fe9abf6c46b_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第三十七条（节选）　需要动用明火作业的，应当事先按规定办理审批手续，
首项明确行为的履行义务
-/
def check_7f6d626aee9b_37 : Rule :=
  ⟨"需要动用明火作业的，", "本分句依上下文确定的适用主体", "事先", "按规定办理审批手续", .duty⟩
theorem rule_7f6d626aee9b_37 (e : Evidence) :
    review check_7f6d626aee9b_37 e = outcome check_7f6d626aee9b_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f6d626aee9b_37.context = .yes ∧ e.party check_7f6d626aee9b_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f6d626aee9b_37.action = .yes ∧ qualification check_7f6d626aee9b_37 e = .yes :=
  review_iff check_7f6d626aee9b_37 e
example : tests check_7f6d626aee9b_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第四十九条（节选）　县级以上人民政府渔业行政主管部门和质量技术监督、工商行政管理部门，应当加强对水产品质量的监督管理，
首项明确行为的履行义务
-/
def check_02a90266dee8_49 : Rule :=
  ⟨"县级以上人民政府渔业行政主管部门和质量技术监督、工商行政管理部门，", "本分句依上下文确定的适用主体", "", "加强对水产品质量的监督管理", .duty⟩
theorem rule_02a90266dee8_49 (e : Evidence) :
    review check_02a90266dee8_49 e = outcome check_02a90266dee8_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_02a90266dee8_49.context = .yes ∧ e.party check_02a90266dee8_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_02a90266dee8_49.action = .yes ∧ qualification check_02a90266dee8_49 e = .yes :=
  review_iff check_02a90266dee8_49 e
example : tests check_02a90266dee8_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第四十九条（节选）　渔业船舶的船员在船工作期间应当服从船长管理，
首项明确行为的履行义务
-/
def check_aadfa7586b43_49 : Rule :=
  ⟨"渔业船舶的船员在船工作期间", "本分句依上下文确定的适用主体", "", "服从船长管理", .duty⟩
theorem rule_aadfa7586b43_49 (e : Evidence) :
    review check_aadfa7586b43_49 e = outcome check_aadfa7586b43_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_aadfa7586b43_49.context = .yes ∧ e.party check_aadfa7586b43_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aadfa7586b43_49.action = .yes ∧ qualification check_aadfa7586b43_49 e = .yes :=
  review_iff check_aadfa7586b43_49 e
example : tests check_aadfa7586b43_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第二十三条（节选）　重要湿地责任主体应当开展鸟类保护和监测，
首项明确行为的履行义务
-/
def check_a1e3bca57542_23 : Rule :=
  ⟨"本条适用范围与共同条件", "重要湿地责任主体", "", "开展鸟类保护和监测", .duty⟩
theorem rule_a1e3bca57542_23 (e : Evidence) :
    review check_a1e3bca57542_23 e = outcome check_a1e3bca57542_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1e3bca57542_23.context = .yes ∧ e.party check_a1e3bca57542_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1e3bca57542_23.action = .yes ∧ qualification check_a1e3bca57542_23 e = .yes :=
  review_iff check_a1e3bca57542_23 e
example : tests check_a1e3bca57542_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第三十三条（节选）　畜禽定点屠宰厂（点）应当建立产品质量安全追溯制度和产品召回制度，
首项明确行为的履行义务
-/
def check_66b50374a6d6_33 : Rule :=
  ⟨"畜禽定点屠宰厂（点）", "本分句依上下文确定的适用主体", "", "建立产品质量安全追溯制度和产品召回制度", .duty⟩
theorem rule_66b50374a6d6_33 (e : Evidence) :
    review check_66b50374a6d6_33 e = outcome check_66b50374a6d6_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_66b50374a6d6_33.context = .yes ∧ e.party check_66b50374a6d6_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66b50374a6d6_33.action = .yes ∧ qualification check_66b50374a6d6_33 e = .yes :=
  review_iff check_66b50374a6d6_33 e
example : tests check_66b50374a6d6_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第十八条（节选）　娱乐场所和旅馆、洗浴、酒吧、网吧、会所等经营服务场所的经营者、管理者，应当在场所显著位置设置禁毒警示标牌，
首项明确行为的履行义务
-/
def check_4797477adf6c_18 : Rule :=
  ⟨"娱乐场所和旅馆、洗浴、酒吧、网吧、会所等经营服务场所的经营者、管理者，", "本分句依上下文确定的适用主体", "", "在场所显著位置设置禁毒警示标牌", .duty⟩
theorem rule_4797477adf6c_18 (e : Evidence) :
    review check_4797477adf6c_18 e = outcome check_4797477adf6c_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_4797477adf6c_18.context = .yes ∧ e.party check_4797477adf6c_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4797477adf6c_18.action = .yes ∧ qualification check_4797477adf6c_18 e = .yes :=
  review_iff check_4797477adf6c_18 e
example : tests check_4797477adf6c_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第二十五条（节选）　邮政、快递、物流和仓储等单位应当加强对其分支机构、末端网点的监管，
首项明确行为的履行义务
-/
def check_4797477adf6c_25 : Rule :=
  ⟨"本条适用范围与共同条件", "邮政、快递、物流和仓储等单位", "", "加强对其分支机构、末端网点的监管", .duty⟩
theorem rule_4797477adf6c_25 (e : Evidence) :
    review check_4797477adf6c_25 e = outcome check_4797477adf6c_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_4797477adf6c_25.context = .yes ∧ e.party check_4797477adf6c_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4797477adf6c_25.action = .yes ∧ qualification check_4797477adf6c_25 e = .yes :=
  review_iff check_4797477adf6c_25 e
example : tests check_4797477adf6c_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第三十二条（节选）　公安机关对执法活动中发现的吸毒人员应当进行吸毒成瘾认定，
首项明确行为的履行义务
-/
def check_4797477adf6c_32 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关对执法活动中发现的吸毒人员", "", "进行吸毒成瘾认定", .duty⟩
theorem rule_4797477adf6c_32 (e : Evidence) :
    review check_4797477adf6c_32 e = outcome check_4797477adf6c_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_4797477adf6c_32.context = .yes ∧ e.party check_4797477adf6c_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4797477adf6c_32.action = .yes ∧ qualification check_4797477adf6c_32 e = .yes :=
  review_iff check_4797477adf6c_32 e
example : tests check_4797477adf6c_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第五十三条（节选）　县级以上禁毒委员会应当推进禁毒工作信息化建设，
首项明确行为的履行义务
-/
def check_4797477adf6c_53 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上禁毒委员会", "", "推进禁毒工作信息化建设", .duty⟩
theorem rule_4797477adf6c_53 (e : Evidence) :
    review check_4797477adf6c_53 e = outcome check_4797477adf6c_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_4797477adf6c_53.context = .yes ∧ e.party check_4797477adf6c_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4797477adf6c_53.action = .yes ∧ qualification check_4797477adf6c_53 e = .yes :=
  review_iff check_4797477adf6c_53 e
example : tests check_4797477adf6c_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第七十三条（节选）　县级以上人民政府农业农村、林业草原、渔业主管部门应当推进品种试验、测试、生产经营等全产业链信息的数字化、智能化管理，
首项明确行为的履行义务
-/
def check_072129e34398_73 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府农业农村、林业草原、渔业主管部门", "", "推进品种试验、测试、生产经营等全产业链信息的数字化、智能化管理", .duty⟩
theorem rule_072129e34398_73 (e : Evidence) :
    review check_072129e34398_73 e = outcome check_072129e34398_73.mode true ↔ e.sameEvent = true ∧
    e.applies check_072129e34398_73.context = .yes ∧ e.party check_072129e34398_73.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_072129e34398_73.action = .yes ∧ qualification check_072129e34398_73 e = .yes :=
  review_iff check_072129e34398_73 e
example : tests check_072129e34398_73 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第二十九条（节选）　县级以上人民政府统计机构和有关部门应当利用统计调查成果开展统计分析和监测评价，
首项明确行为的履行义务
-/
def check_874a5b5acecb_29 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府统计机构和有关部门", "", "利用统计调查成果开展统计分析和监测评价", .duty⟩
theorem rule_874a5b5acecb_29 (e : Evidence) :
    review check_874a5b5acecb_29 e = outcome check_874a5b5acecb_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_874a5b5acecb_29.context = .yes ∧ e.party check_874a5b5acecb_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_874a5b5acecb_29.action = .yes ∧ qualification check_874a5b5acecb_29 e = .yes :=
  review_iff check_874a5b5acecb_29 e
example : tests check_874a5b5acecb_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第三十五条（节选）　公安机关应当会同教育、司法行政、卫生健康等部门，
首项明确行为的履行义务
-/
def check_b7359f663cf3_35 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关", "", "会同教育、司法行政、卫生健康等部门", .duty⟩
theorem rule_b7359f663cf3_35 (e : Evidence) :
    review check_b7359f663cf3_35 e = outcome check_b7359f663cf3_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7359f663cf3_35.context = .yes ∧ e.party check_b7359f663cf3_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7359f663cf3_35.action = .yes ∧ qualification check_b7359f663cf3_35 e = .yes :=
  review_iff check_b7359f663cf3_35 e
example : tests check_b7359f663cf3_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第二十八条（节选）　雄安新区应当实施人才优先发展战略，
首项明确行为的履行义务
-/
def check_c3cbbfd622d8_28 : Rule :=
  ⟨"雄安新区", "本分句依上下文确定的适用主体", "", "实施人才优先发展战略", .duty⟩
theorem rule_c3cbbfd622d8_28 (e : Evidence) :
    review check_c3cbbfd622d8_28 e = outcome check_c3cbbfd622d8_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3cbbfd622d8_28.context = .yes ∧ e.party check_c3cbbfd622d8_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3cbbfd622d8_28.action = .yes ∧ qualification check_c3cbbfd622d8_28 e = .yes :=
  review_iff check_c3cbbfd622d8_28 e
example : tests check_c3cbbfd622d8_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第四十四条（节选）　雄安新区应当推进海关通关智能化、信息化建设，
首项明确行为的履行义务
-/
def check_c3cbbfd622d8_44 : Rule :=
  ⟨"雄安新区", "本分句依上下文确定的适用主体", "", "推进海关通关智能化、信息化建设", .duty⟩
theorem rule_c3cbbfd622d8_44 (e : Evidence) :
    review check_c3cbbfd622d8_44 e = outcome check_c3cbbfd622d8_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3cbbfd622d8_44.context = .yes ∧ e.party check_c3cbbfd622d8_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3cbbfd622d8_44.action = .yes ∧ qualification check_c3cbbfd622d8_44 e = .yes :=
  review_iff check_c3cbbfd622d8_44 e
example : tests check_c3cbbfd622d8_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第三十七条（节选）　衡水市、自然保护区内县级人民政府农业农村、自然资源、林业和草原等有关主管部门以及自然保护区管理机构应当采取有效措施防范外来物种入侵，
首项明确行为的履行义务
-/
def check_98953e5f8e97_37 : Rule :=
  ⟨"本条适用范围与共同条件", "衡水市、自然保护区内县级人民政府农业农村、自然资源、林业和草原等有关主管部门以及自然保护区管理机构", "", "采取有效措施防范外来物种入侵", .duty⟩
theorem rule_98953e5f8e97_37 (e : Evidence) :
    review check_98953e5f8e97_37 e = outcome check_98953e5f8e97_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_98953e5f8e97_37.context = .yes ∧ e.party check_98953e5f8e97_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98953e5f8e97_37.action = .yes ∧ qualification check_98953e5f8e97_37 e = .yes :=
  review_iff check_98953e5f8e97_37 e
example : tests check_98953e5f8e97_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
