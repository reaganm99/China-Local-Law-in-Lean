import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文节选
第二十九条（节选）　单位被处十万元以上罚款，个人被处三千元以上罚款，当事人有权要求举行听证。
单独分句中的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_da67c7d32c61_29 : Rule :=
  ⟨"单位被处十万元以上罚款，个人被处三千元以上罚款", "当事人", "", "要求举行听证", .right⟩
theorem rule_da67c7d32c61_29 (e : Evidence) :
    review check_da67c7d32c61_29 e = outcome check_da67c7d32c61_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_da67c7d32c61_29.context = .yes ∧ e.party check_da67c7d32c61_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da67c7d32c61_29.action = .yes ∧ qualification check_da67c7d32c61_29 e = .yes :=
  review_iff check_da67c7d32c61_29 e
example : tests check_da67c7d32c61_29 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第八条（节选）　中医药行业组织应当建立健全行业规范，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c552c996af78_8 : Rule :=
  ⟨"本条适用范围与共同条件", "中医药行业组织", "", "建立健全行业规范", .duty⟩
theorem rule_c552c996af78_8 (e : Evidence) :
    review check_c552c996af78_8 e = outcome check_c552c996af78_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_c552c996af78_8.context = .yes ∧ e.party check_c552c996af78_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c552c996af78_8.action = .yes ∧ qualification check_c552c996af78_8 e = .yes :=
  review_iff check_c552c996af78_8 e
example : tests check_c552c996af78_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省中小学保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842c6820240
原文节选
第十三条（节选）　禁止在学校打架斗殴、赌博、酗酒或者其他滋扰教学秩序的行为。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4ad3348aae31_13 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在学校打架斗殴、赌博、酗酒或者其他滋扰教学秩序的行为", .ban⟩
theorem rule_4ad3348aae31_13 (e : Evidence) :
    review check_4ad3348aae31_13 e = outcome check_4ad3348aae31_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ad3348aae31_13.context = .yes ∧ e.party check_4ad3348aae31_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ad3348aae31_13.action = .yes ∧ qualification check_4ad3348aae31_13 e = .yes :=
  review_iff check_4ad3348aae31_13 e
example : tests check_4ad3348aae31_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828f87c46188f
原文节选
第二条（节选）　常务委员会组成人员必须高举中国特色社会主义伟大旗帜，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_91fc532e592d_2 : Rule :=
  ⟨"本条适用范围与共同条件", "常务委员会组成人员", "", "高举中国特色社会主义伟大旗帜", .duty⟩
theorem rule_91fc532e592d_2 (e : Evidence) :
    review check_91fc532e592d_2 e = outcome check_91fc532e592d_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_91fc532e592d_2.context = .yes ∧ e.party check_91fc532e592d_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91fc532e592d_2.action = .yes ∧ qualification check_91fc532e592d_2 e = .yes :=
  review_iff check_91fc532e592d_2 e
example : tests check_91fc532e592d_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828f87c46188f
原文节选
第十九条（节选）　常务委员会组成人员应当遵守有关保密的法律法规，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_91fc532e592d_19 : Rule :=
  ⟨"本条适用范围与共同条件", "常务委员会组成人员", "", "遵守有关保密的法律法规", .duty⟩
theorem rule_91fc532e592d_19 (e : Evidence) :
    review check_91fc532e592d_19 e = outcome check_91fc532e592d_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_91fc532e592d_19.context = .yes ∧ e.party check_91fc532e592d_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91fc532e592d_19.action = .yes ∧ qualification check_91fc532e592d_19 e = .yes :=
  review_iff check_91fc532e592d_19 e
example : tests check_91fc532e592d_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第二十二条（节选）　因特殊原因不能按期提交议案的，由主任会议决定，可以列入会议议程。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_52d9ef2a5f71_22 : Rule :=
  ⟨"因特殊原因不能按期提交议案的，由主任会议决定，", "本分句依上下文确定的适用主体", "", "列入会议议程", .choice⟩
theorem rule_52d9ef2a5f71_22 (e : Evidence) :
    review check_52d9ef2a5f71_22 e = outcome check_52d9ef2a5f71_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_52d9ef2a5f71_22.context = .yes ∧ e.party check_52d9ef2a5f71_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52d9ef2a5f71_22.action = .yes ∧ qualification check_52d9ef2a5f71_22 e = .yes :=
  review_iff check_52d9ef2a5f71_22 e
example : tests check_52d9ef2a5f71_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第六十条（节选）　价格主管部门依据本条例的规定，对个人处一万元以上、对单位处五十万元以上罚款，应当告知当事人有要求听证的权利。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1a4f310e09fc_60 : Rule :=
  ⟨"价格主管部门依据本条例的规定，对个人处一万元以上、对单位处五十万元以上罚款，", "本分句依上下文确定的适用主体", "", "告知当事人有要求听证的权利", .duty⟩
theorem rule_1a4f310e09fc_60 (e : Evidence) :
    review check_1a4f310e09fc_60 e = outcome check_1a4f310e09fc_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a4f310e09fc_60.context = .yes ∧ e.party check_1a4f310e09fc_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a4f310e09fc_60.action = .yes ∧ qualification check_1a4f310e09fc_60 e = .yes :=
  review_iff check_1a4f310e09fc_60 e
example : tests check_1a4f310e09fc_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第三十九条（节选）　当事人对仲裁裁决不服的,可以向人民法院提起诉讼。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0abbfd823baa_39 : Rule :=
  ⟨"当事人对仲裁裁决不服的,", "本分句依上下文确定的适用主体", "", "向人民法院提起诉讼", .choice⟩
theorem rule_0abbfd823baa_39 (e : Evidence) :
    review check_0abbfd823baa_39 e = outcome check_0abbfd823baa_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_0abbfd823baa_39.context = .yes ∧ e.party check_0abbfd823baa_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0abbfd823baa_39.action = .yes ∧ qualification check_0abbfd823baa_39 e = .yes :=
  review_iff check_0abbfd823baa_39 e
example : tests check_0abbfd823baa_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第十条（节选）　职工代表大会需要提前或者延期换届的，由职工代表大会或者其授权的机构决定，但提前或者延期换届时间不得超过半年。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e69b71c6de7d_10 : Rule :=
  ⟨"职工代表大会需要提前或者延期换届的，由职工代表大会或者其授权的机构决定，但提前或者延期换届时间", "本分句依上下文确定的适用主体", "", "超过半年", .ban⟩
theorem rule_e69b71c6de7d_10 (e : Evidence) :
    review check_e69b71c6de7d_10 e = outcome check_e69b71c6de7d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_e69b71c6de7d_10.context = .yes ∧ e.party check_e69b71c6de7d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e69b71c6de7d_10.action = .yes ∧ qualification check_e69b71c6de7d_10 e = .yes :=
  review_iff check_e69b71c6de7d_10 e
example : tests check_e69b71c6de7d_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第五十三条（节选）　依照本条例做出的责令停产整顿、吊销保健用品生产批准证书、对个人处五千元以上罚款或者对单位处十万元以上罚款处罚的决定，应当告知当事人有要求听证的权利。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_96f5d98f296a_53 : Rule :=
  ⟨"依照本条例做出的责令停产整顿、吊销保健用品生产批准证书、对个人处五千元以上罚款或者对单位处十万元以上罚款处罚的决定，", "本分句依上下文确定的适用主体", "", "告知当事人有要求听证的权利", .duty⟩
theorem rule_96f5d98f296a_53 (e : Evidence) :
    review check_96f5d98f296a_53 e = outcome check_96f5d98f296a_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_96f5d98f296a_53.context = .yes ∧ e.party check_96f5d98f296a_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96f5d98f296a_53.action = .yes ∧ qualification check_96f5d98f296a_53 e = .yes :=
  review_iff check_96f5d98f296a_53 e
example : tests check_96f5d98f296a_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省医疗纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fd0c4b63b0a
原文节选
第十八条（节选）　医疗纠纷人民调解委员会在调解过程中，对案件涉及专业性问题复杂或者医患双方对争议事实存在重大分歧或者患者死亡的，认为需要借助医学、法律等专业知识进行调解的，可以启动专家咨询程序。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_de60116f8dbe_18 : Rule :=
  ⟨"医疗纠纷人民调解委员会在调解过程中，对案件涉及专业性问题复杂或者医患双方对争议事实存在重大分歧或者患者死亡的，认为需要借助医学、法律等专业知识进行调解的，", "本分句依上下文确定的适用主体", "", "启动专家咨询程序", .choice⟩
theorem rule_de60116f8dbe_18 (e : Evidence) :
    review check_de60116f8dbe_18 e = outcome check_de60116f8dbe_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_de60116f8dbe_18.context = .yes ∧ e.party check_de60116f8dbe_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de60116f8dbe_18.action = .yes ∧ qualification check_de60116f8dbe_18 e = .yes :=
  review_iff check_de60116f8dbe_18 e
example : tests check_de60116f8dbe_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第三十九条（节选）　排放总量替代项目未完成拆除、关停被替代项目的，替代项目不得投入生产或者运行，设区的市级以上生态环境主管部门不予发放排污许可证。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_580eaeaf8397_39 : Rule :=
  ⟨"排放总量替代项目未完成拆除、关停被替代项目的", "替代项目", "", "投入生产或者运行，设区的市级以上生态环境主管部门不予发放排污许可证", .ban⟩
theorem rule_580eaeaf8397_39 (e : Evidence) :
    review check_580eaeaf8397_39 e = outcome check_580eaeaf8397_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_580eaeaf8397_39.context = .yes ∧ e.party check_580eaeaf8397_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_580eaeaf8397_39.action = .yes ∧ qualification check_580eaeaf8397_39 e = .yes :=
  review_iff check_580eaeaf8397_39 e
example : tests check_580eaeaf8397_39 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第三十一条（节选）　宗教团体、宗教院校、宗教活动场所合法使用的土地，合法所有、使用和管理的房屋、林木和其他建筑物、构筑物、设施、用品，以及其他合法财产、收益受法律保护，任何组织或者个人不得侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c35710361adb_31 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所合法使用的土地，合法所有、使用和管理的房屋、林木和其他建筑物、构筑物、设施、用品，以及其他合法财产、收益受法律保护", "任何组织或者个人", "", "侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分", .ban⟩
theorem rule_c35710361adb_31 (e : Evidence) :
    review check_c35710361adb_31 e = outcome check_c35710361adb_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_c35710361adb_31.context = .yes ∧ e.party check_c35710361adb_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c35710361adb_31.action = .yes ∧ qualification check_c35710361adb_31 e = .yes :=
  review_iff check_c35710361adb_31 e
example : tests check_c35710361adb_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第四十条（节选）　不得随意弃置病死动物尸体、病料。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ea4629deffd2_40 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "随意弃置病死动物尸体、病料", .ban⟩
theorem rule_ea4629deffd2_40 (e : Evidence) :
    review check_ea4629deffd2_40 e = outcome check_ea4629deffd2_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea4629deffd2_40.context = .yes ∧ e.party check_ea4629deffd2_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea4629deffd2_40.action = .yes ∧ qualification check_ea4629deffd2_40 e = .yes :=
  review_iff check_ea4629deffd2_40 e
example : tests check_ea4629deffd2_40 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f625b7edd
原文节选
第十条（节选）　直接面向公众服务的从业人员应当以普通话为基本服务用语。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c41f018e438d_10 : Rule :=
  ⟨"本条适用范围与共同条件", "直接面向公众服务的从业人员", "", "以普通话为基本服务用语", .duty⟩
theorem rule_c41f018e438d_10 (e : Evidence) :
    review check_c41f018e438d_10 e = outcome check_c41f018e438d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_c41f018e438d_10.context = .yes ∧ e.party check_c41f018e438d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c41f018e438d_10.action = .yes ∧ qualification check_c41f018e438d_10 e = .yes :=
  review_iff check_c41f018e438d_10 e
example : tests check_c41f018e438d_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第五十五条（节选）　农村村民经批准在新的宅基地上建造住宅的，原宅基地应当交回农村集体经济组织;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1882bff3fd14_55 : Rule :=
  ⟨"农村村民经批准在新的宅基地上建造住宅的，原宅基地", "本分句依上下文确定的适用主体", "", "交回农村集体经济组织", .duty⟩
theorem rule_1882bff3fd14_55 (e : Evidence) :
    review check_1882bff3fd14_55 e = outcome check_1882bff3fd14_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_1882bff3fd14_55.context = .yes ∧ e.party check_1882bff3fd14_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1882bff3fd14_55.action = .yes ∧ qualification check_1882bff3fd14_55 e = .yes :=
  review_iff check_1882bff3fd14_55 e
example : tests check_1882bff3fd14_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434c08bba0020
原文节选
第二十条（节选）　居民委员会有经济收入的，经居民会议同意，可以从中给予适当补助。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2d59d7ef1b29_20 : Rule :=
  ⟨"居民委员会有经济收入的，经居民会议同意，", "本分句依上下文确定的适用主体", "", "从中给予适当补助", .choice⟩
theorem rule_2d59d7ef1b29_20 (e : Evidence) :
    review check_2d59d7ef1b29_20 e = outcome check_2d59d7ef1b29_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d59d7ef1b29_20.context = .yes ∧ e.party check_2d59d7ef1b29_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d59d7ef1b29_20.action = .yes ∧ qualification check_2d59d7ef1b29_20 e = .yes :=
  review_iff check_2d59d7ef1b29_20 e
example : tests check_2d59d7ef1b29_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第九条（节选）　未成年人的父母或者其他监护人应当增加对未成年人的陪伴时间，通过共同参与互动游戏、亲子阅读、体育锻炼、劳动实践、志愿服务等活动，提高陪伴质量。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_46d9e6c60d7d_9 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "增加对未成年人的陪伴时间，通过共同参与互动游戏、亲子阅读、体育锻炼、劳动实践、志愿服务等活动，提高陪伴质量", .duty⟩
theorem rule_46d9e6c60d7d_9 (e : Evidence) :
    review check_46d9e6c60d7d_9 e = outcome check_46d9e6c60d7d_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_46d9e6c60d7d_9.context = .yes ∧ e.party check_46d9e6c60d7d_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46d9e6c60d7d_9.action = .yes ∧ qualification check_46d9e6c60d7d_9 e = .yes :=
  review_iff check_46d9e6c60d7d_9 e
example : tests check_46d9e6c60d7d_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第十三条（节选）　未成年人的父母或者其他监护人应当保障未成年人的睡眠、娱乐、休闲和体育锻炼时间，合理安排学习时间，避免加重未成年人学习负担。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_46d9e6c60d7d_13 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "保障未成年人的睡眠、娱乐、休闲和体育锻炼时间，合理安排学习时间，避免加重未成年人学习负担", .duty⟩
theorem rule_46d9e6c60d7d_13 (e : Evidence) :
    review check_46d9e6c60d7d_13 e = outcome check_46d9e6c60d7d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_46d9e6c60d7d_13.context = .yes ∧ e.party check_46d9e6c60d7d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46d9e6c60d7d_13.action = .yes ∧ qualification check_46d9e6c60d7d_13 e = .yes :=
  review_iff check_46d9e6c60d7d_13 e
example : tests check_46d9e6c60d7d_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第十四条（节选）　未成年人父母或者其他监护人应当树立性别平等观念，引导、培养未成年人正确的性别意识，在家庭角色分工、家庭资源分配、教育机会提供等方面，为未成年人营造健康平等的成长环境。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_46d9e6c60d7d_14 : Rule :=
  ⟨"未成年人父母或者其他监护人", "本分句依上下文确定的适用主体", "", "树立性别平等观念，引导、培养未成年人正确的性别意识，在家庭角色分工、家庭资源分配、教育机会提供等方面，为未成年人营造健康平等的成长环境", .duty⟩
theorem rule_46d9e6c60d7d_14 (e : Evidence) :
    review check_46d9e6c60d7d_14 e = outcome check_46d9e6c60d7d_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_46d9e6c60d7d_14.context = .yes ∧ e.party check_46d9e6c60d7d_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46d9e6c60d7d_14.action = .yes ∧ qualification check_46d9e6c60d7d_14 e = .yes :=
  review_iff check_46d9e6c60d7d_14 e
example : tests check_46d9e6c60d7d_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第五十条（节选）　其他项目，招标人可以自行决定不再进行招标。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cea0dbc5abea_50 : Rule :=
  ⟨"其他项目，招标人", "本分句依上下文确定的适用主体", "", "自行决定不再进行招标", .choice⟩
theorem rule_cea0dbc5abea_50 (e : Evidence) :
    review check_cea0dbc5abea_50 e = outcome check_cea0dbc5abea_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_cea0dbc5abea_50.context = .yes ∧ e.party check_cea0dbc5abea_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cea0dbc5abea_50.action = .yes ∧ qualification check_cea0dbc5abea_50 e = .yes :=
  review_iff check_cea0dbc5abea_50 e
example : tests check_cea0dbc5abea_50 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第二条（节选）　应当坚持最有利于未成年人的原则，依法保障未成年人平等享有生存权、发展权、受保护权、参与权等权利。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_22c5cd8c48b6_2 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "坚持最有利于未成年人的原则，依法保障未成年人平等享有生存权、发展权、受保护权、参与权等权利", .duty⟩
theorem rule_22c5cd8c48b6_2 (e : Evidence) :
    review check_22c5cd8c48b6_2 e = outcome check_22c5cd8c48b6_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_22c5cd8c48b6_2.context = .yes ∧ e.party check_22c5cd8c48b6_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22c5cd8c48b6_2.action = .yes ∧ qualification check_22c5cd8c48b6_2 e = .yes :=
  review_iff check_22c5cd8c48b6_2 e
example : tests check_22c5cd8c48b6_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第九条（节选）　未成年人的父母或者其他监护人应当关注未成年人心理状况和情感需求，及时沟通交流；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_22c5cd8c48b6_9 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "关注未成年人心理状况和情感需求，及时沟通交流", .duty⟩
theorem rule_22c5cd8c48b6_9 (e : Evidence) :
    review check_22c5cd8c48b6_9 e = outcome check_22c5cd8c48b6_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_22c5cd8c48b6_9.context = .yes ∧ e.party check_22c5cd8c48b6_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22c5cd8c48b6_9.action = .yes ∧ qualification check_22c5cd8c48b6_9 e = .yes :=
  review_iff check_22c5cd8c48b6_9 e
example : tests check_22c5cd8c48b6_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第二十五条（节选）　村民自治章程、村规民约以及村民会议或者村民代表会议的决定不得与宪法、法律、法规和国家政策相抵触，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_30bb1f1dd100_25 : Rule :=
  ⟨"本条适用范围与共同条件", "村民自治章程、村规民约以及村民会议或者村民代表会议的决定", "", "与宪法、法律、法规和国家政策相抵触", .ban⟩
theorem rule_30bb1f1dd100_25 (e : Evidence) :
    review check_30bb1f1dd100_25 e = outcome check_30bb1f1dd100_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_30bb1f1dd100_25.context = .yes ∧ e.party check_30bb1f1dd100_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30bb1f1dd100_25.action = .yes ∧ qualification check_30bb1f1dd100_25 e = .yes :=
  review_iff check_30bb1f1dd100_25 e
example : tests check_30bb1f1dd100_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第九条（节选）　母婴保健服务机构对婚前医学检查中不能确诊的项目，应当转至上级卫生健康主管部门许可的母婴保健服务机构进行确诊。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9bcc500c60e1_9 : Rule :=
  ⟨"母婴保健服务机构对婚前医学检查中不能确诊的项目，", "本分句依上下文确定的适用主体", "", "转至上级卫生健康主管部门许可的母婴保健服务机构进行确诊", .duty⟩
theorem rule_9bcc500c60e1_9 (e : Evidence) :
    review check_9bcc500c60e1_9 e = outcome check_9bcc500c60e1_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_9bcc500c60e1_9.context = .yes ∧ e.party check_9bcc500c60e1_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9bcc500c60e1_9.action = .yes ∧ qualification check_9bcc500c60e1_9 e = .yes :=
  review_iff check_9bcc500c60e1_9 e
example : tests check_9bcc500c60e1_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第十一条（节选）　医疗、保健机构应当为其治疗提供医学咨询和医疗服务。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9bcc500c60e1_11 : Rule :=
  ⟨"本条适用范围与共同条件", "医疗、保健机构", "", "为其治疗提供医学咨询和医疗服务", .duty⟩
theorem rule_9bcc500c60e1_11 (e : Evidence) :
    review check_9bcc500c60e1_11 e = outcome check_9bcc500c60e1_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_9bcc500c60e1_11.context = .yes ∧ e.party check_9bcc500c60e1_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9bcc500c60e1_11.action = .yes ∧ qualification check_9bcc500c60e1_11 e = .yes :=
  review_iff check_9bcc500c60e1_11 e
example : tests check_9bcc500c60e1_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第三十五条（节选）　未取得母婴保健技术服务执业许可证的机构、未取得母婴保健技术考核合格证的人员，不得从事相应的母婴保健技术服务。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9bcc500c60e1_35 : Rule :=
  ⟨"未取得母婴保健技术服务执业许可证的机构、未取得母婴保健技术考核合格证的人员，", "本分句依上下文确定的适用主体", "", "从事相应的母婴保健技术服务", .ban⟩
theorem rule_9bcc500c60e1_35 (e : Evidence) :
    review check_9bcc500c60e1_35 e = outcome check_9bcc500c60e1_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_9bcc500c60e1_35.context = .yes ∧ e.party check_9bcc500c60e1_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9bcc500c60e1_35.action = .yes ∧ qualification check_9bcc500c60e1_35 e = .yes :=
  review_iff check_9bcc500c60e1_35 e
example : tests check_9bcc500c60e1_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第四十四条（节选）　对个人罚款三千元以上，对单位罚款五千元以上，以及取消母婴保健工作人员执业资格的行政处罚，当事人有权要求举行听证。
单独分句中的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9bcc500c60e1_44 : Rule :=
  ⟨"对个人罚款三千元以上，对单位罚款五千元以上，以及取消母婴保健工作人员执业资格的行政处罚", "当事人", "", "要求举行听证", .right⟩
theorem rule_9bcc500c60e1_44 (e : Evidence) :
    review check_9bcc500c60e1_44 e = outcome check_9bcc500c60e1_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_9bcc500c60e1_44.context = .yes ∧ e.party check_9bcc500c60e1_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9bcc500c60e1_44.action = .yes ∧ qualification check_9bcc500c60e1_44 e = .yes :=
  review_iff check_9bcc500c60e1_44 e
example : tests check_9bcc500c60e1_44 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文节选
第二十三条（节选）　禁止向渔业水域排放、倾倒、弃置超过国家规定标准的污染物和废弃物；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_94e5dbdee1f6_23 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "向渔业水域排放、倾倒、弃置超过国家规定标准的污染物和废弃物", .ban⟩
theorem rule_94e5dbdee1f6_23 (e : Evidence) :
    review check_94e5dbdee1f6_23 e = outcome check_94e5dbdee1f6_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_94e5dbdee1f6_23.context = .yes ∧ e.party check_94e5dbdee1f6_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94e5dbdee1f6_23.action = .yes ∧ qualification check_94e5dbdee1f6_23 e = .yes :=
  review_iff check_94e5dbdee1f6_23 e
example : tests check_94e5dbdee1f6_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c510b105e5
原文节选
第十六条（节选）　禁止利用统计调查窃取国家秘密，损害社会公共利益或者进行欺诈活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6130e969ab9d_16 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "利用统计调查窃取国家秘密，损害社会公共利益或者进行欺诈活动", .ban⟩
theorem rule_6130e969ab9d_16 (e : Evidence) :
    review check_6130e969ab9d_16 e = outcome check_6130e969ab9d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6130e969ab9d_16.context = .yes ∧ e.party check_6130e969ab9d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6130e969ab9d_16.action = .yes ∧ qualification check_6130e969ab9d_16 e = .yes :=
  review_iff check_6130e969ab9d_16 e
example : tests check_6130e969ab9d_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第七十七条（节选）　上一级公安机关交通管理部门，对下级公安机关交通管理部门作出的有错误的交通事故认定书，应当予以撤销并责令重新认定。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d4eb0b0ee6bd_77 : Rule :=
  ⟨"上一级公安机关交通管理部门，对下级公安机关交通管理部门作出的有错误的交通事故认定书，", "本分句依上下文确定的适用主体", "", "予以撤销并责令重新认定", .duty⟩
theorem rule_d4eb0b0ee6bd_77 (e : Evidence) :
    review check_d4eb0b0ee6bd_77 e = outcome check_d4eb0b0ee6bd_77.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4eb0b0ee6bd_77.context = .yes ∧ e.party check_d4eb0b0ee6bd_77.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4eb0b0ee6bd_77.action = .yes ∧ qualification check_d4eb0b0ee6bd_77 e = .yes :=
  review_iff check_d4eb0b0ee6bd_77 e
example : tests check_d4eb0b0ee6bd_77 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第九十七条（节选）　县级以上交通运输部门应当责令建筑垃圾清运单位限期改正；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d4eb0b0ee6bd_97 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上交通运输部门", "", "责令建筑垃圾清运单位限期改正", .duty⟩
theorem rule_d4eb0b0ee6bd_97 (e : Evidence) :
    review check_d4eb0b0ee6bd_97 e = outcome check_d4eb0b0ee6bd_97.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4eb0b0ee6bd_97.context = .yes ∧ e.party check_d4eb0b0ee6bd_97.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4eb0b0ee6bd_97.action = .yes ∧ qualification check_d4eb0b0ee6bd_97 e = .yes :=
  review_iff check_d4eb0b0ee6bd_97 e
example : tests check_d4eb0b0ee6bd_97 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第十条（节选）　禁止破坏野生动物栖息地，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0c9f6a7a60d7_10 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "破坏野生动物栖息地", .ban⟩
theorem rule_0c9f6a7a60d7_10 (e : Evidence) :
    review check_0c9f6a7a60d7_10 e = outcome check_0c9f6a7a60d7_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c9f6a7a60d7_10.context = .yes ∧ e.party check_0c9f6a7a60d7_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c9f6a7a60d7_10.action = .yes ∧ qualification check_0c9f6a7a60d7_10 e = .yes :=
  review_iff check_0c9f6a7a60d7_10 e
example : tests check_0c9f6a7a60d7_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第二十二条（节选）　禁止食用陆生野生动物和国家重点保护水生野生动物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0c9f6a7a60d7_22 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "食用陆生野生动物和国家重点保护水生野生动物", .ban⟩
theorem rule_0c9f6a7a60d7_22 (e : Evidence) :
    review check_0c9f6a7a60d7_22 e = outcome check_0c9f6a7a60d7_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c9f6a7a60d7_22.context = .yes ∧ e.party check_0c9f6a7a60d7_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c9f6a7a60d7_22.action = .yes ∧ qualification check_0c9f6a7a60d7_22 e = .yes :=
  review_iff check_0c9f6a7a60d7_22 e
example : tests check_0c9f6a7a60d7_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第二十四条（节选）　禁止出售、购买、利用国家重点保护野生动物及其制品。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0c9f6a7a60d7_24 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "出售、购买、利用国家重点保护野生动物及其制品", .ban⟩
theorem rule_0c9f6a7a60d7_24 (e : Evidence) :
    review check_0c9f6a7a60d7_24 e = outcome check_0c9f6a7a60d7_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c9f6a7a60d7_24.context = .yes ∧ e.party check_0c9f6a7a60d7_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c9f6a7a60d7_24.action = .yes ∧ qualification check_0c9f6a7a60d7_24 e = .yes :=
  review_iff check_0c9f6a7a60d7_24 e
example : tests check_0c9f6a7a60d7_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第二十五条（节选）　禁止为违法出售、购买、利用野生动物制品发布广告。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0c9f6a7a60d7_25 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "为违法出售、购买、利用野生动物制品发布广告", .ban⟩
theorem rule_0c9f6a7a60d7_25 (e : Evidence) :
    review check_0c9f6a7a60d7_25 e = outcome check_0c9f6a7a60d7_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c9f6a7a60d7_25.context = .yes ∧ e.party check_0c9f6a7a60d7_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c9f6a7a60d7_25.action = .yes ∧ qualification check_0c9f6a7a60d7_25 e = .yes :=
  review_iff check_0c9f6a7a60d7_25 e
example : tests check_0c9f6a7a60d7_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省封山禁牧条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201743438e3467a63
原文节选
第二十一条（节选）　当事人确有经济困难，需要延期或者分期缴纳罚款的，经当事人申请和行政机关批准，可以暂缓或者分期缴纳。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_75cde207c4a6_21 : Rule :=
  ⟨"当事人确有经济困难，需要延期或者分期缴纳罚款的，经当事人申请和行政机关批准，", "本分句依上下文确定的适用主体", "", "暂缓或者分期缴纳", .choice⟩
theorem rule_75cde207c4a6_21 (e : Evidence) :
    review check_75cde207c4a6_21 e = outcome check_75cde207c4a6_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_75cde207c4a6_21.context = .yes ∧ e.party check_75cde207c4a6_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75cde207c4a6_21.action = .yes ∧ qualification check_75cde207c4a6_21 e = .yes :=
  review_iff check_75cde207c4a6_21 e
example : tests check_75cde207c4a6_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第十四条（节选）　预定征集的应征公民所在的机关、团体、企业事业组织应当督促其按时应征，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bdb3d05b3392_14 : Rule :=
  ⟨"本条适用范围与共同条件", "预定征集的应征公民所在的机关、团体、企业事业组织", "", "督促其按时应征", .duty⟩
theorem rule_bdb3d05b3392_14 (e : Evidence) :
    review check_bdb3d05b3392_14 e = outcome check_bdb3d05b3392_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_bdb3d05b3392_14.context = .yes ∧ e.party check_bdb3d05b3392_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bdb3d05b3392_14.action = .yes ∧ qualification check_bdb3d05b3392_14 e = .yes :=
  review_iff check_bdb3d05b3392_14 e
example : tests check_bdb3d05b3392_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第六十六条（节选）　行政机关依照本条例对单位处五万元以上罚款，对个人处五千元以上罚款，应当告知当事人有要求听证的权利。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3d8e0b707c23_66 : Rule :=
  ⟨"行政机关依照本条例对单位处五万元以上罚款，对个人处五千元以上罚款，", "本分句依上下文确定的适用主体", "", "告知当事人有要求听证的权利", .duty⟩
theorem rule_3d8e0b707c23_66 (e : Evidence) :
    review check_3d8e0b707c23_66 e = outcome check_3d8e0b707c23_66.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d8e0b707c23_66.context = .yes ∧ e.party check_3d8e0b707c23_66.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d8e0b707c23_66.action = .yes ∧ qualification check_3d8e0b707c23_66 e = .yes :=
  review_iff check_3d8e0b707c23_66 e
example : tests check_3d8e0b707c23_66 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第九条（节选）　受理部门应当按照国家规定调查处理，并将处理情况告知检举、控告或者投诉人。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_66410aa3f088_9 : Rule :=
  ⟨"本条适用范围与共同条件", "受理部门", "", "按照国家规定调查处理，并将处理情况告知检举、控告或者投诉人", .duty⟩
theorem rule_66410aa3f088_9 (e : Evidence) :
    review check_66410aa3f088_9 e = outcome check_66410aa3f088_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_66410aa3f088_9.context = .yes ∧ e.party check_66410aa3f088_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66410aa3f088_9.action = .yes ∧ qualification check_66410aa3f088_9 e = .yes :=
  review_iff check_66410aa3f088_9 e
example : tests check_66410aa3f088_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第二十七条（节选）　禁止将松材线虫寄主植物及其制品调入松材线虫病重点预防区。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c71534bd0c83_27 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "将松材线虫寄主植物及其制品调入松材线虫病重点预防区", .ban⟩
theorem rule_c71534bd0c83_27 (e : Evidence) :
    review check_c71534bd0c83_27 e = outcome check_c71534bd0c83_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_c71534bd0c83_27.context = .yes ∧ e.party check_c71534bd0c83_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c71534bd0c83_27.action = .yes ∧ qualification check_c71534bd0c83_27 e = .yes :=
  review_iff check_c71534bd0c83_27 e
example : tests check_c71534bd0c83_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第四十六条（节选）　确需移动、占用、拆除的，应当经所在地县级林业行政主管部门同意。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c71534bd0c83_46 : Rule :=
  ⟨"确需移动、占用、拆除的，", "本分句依上下文确定的适用主体", "", "经所在地县级林业行政主管部门同意", .duty⟩
theorem rule_c71534bd0c83_46 (e : Evidence) :
    review check_c71534bd0c83_46 e = outcome check_c71534bd0c83_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_c71534bd0c83_46.context = .yes ∧ e.party check_c71534bd0c83_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c71534bd0c83_46.action = .yes ∧ qualification check_c71534bd0c83_46 e = .yes :=
  review_iff check_c71534bd0c83_46 e
example : tests check_c71534bd0c83_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第十九条（节选）　禁止生产、经营假、劣果树种子苗木；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b0d0a0fc89a5_19 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "生产、经营假、劣果树种子苗木", .ban⟩
theorem rule_b0d0a0fc89a5_19 (e : Evidence) :
    review check_b0d0a0fc89a5_19 e = outcome check_b0d0a0fc89a5_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b0d0a0fc89a5_19.context = .yes ∧ e.party check_b0d0a0fc89a5_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b0d0a0fc89a5_19.action = .yes ∧ qualification check_b0d0a0fc89a5_19 e = .yes :=
  review_iff check_b0d0a0fc89a5_19 e
example : tests check_b0d0a0fc89a5_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第三十三条（节选）　船舶航行、停泊、作业时应当遵守《中华人民共和国内河避碰规则》、水路交通管制区的特殊规定和交通运输主管部门发布的有关通告，正确使用声、光信号和其他信号。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6a6d80b280cc_33 : Rule :=
  ⟨"船舶航行、停泊、作业时", "本分句依上下文确定的适用主体", "", "遵守《中华人民共和国内河避碰规则》、水路交通管制区的特殊规定和交通运输主管部门发布的有关通告，正确使用声、光信号和其他信号", .duty⟩
theorem rule_6a6d80b280cc_33 (e : Evidence) :
    review check_6a6d80b280cc_33 e = outcome check_6a6d80b280cc_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a6d80b280cc_33.context = .yes ∧ e.party check_6a6d80b280cc_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a6d80b280cc_33.action = .yes ∧ qualification check_6a6d80b280cc_33 e = .yes :=
  review_iff check_6a6d80b280cc_33 e
example : tests check_6a6d80b280cc_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省汉江丹江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fc6ef6a0f622b
原文节选
第二十二条（节选）　实行排污许可管理的企业事业单位和其他生产经营者排放水污染物不得超过国家和地方规定的标准，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_57107dad1d56_22 : Rule :=
  ⟨"实行排污许可管理的企业事业单位和其他生产经营者排放水污染物", "本分句依上下文确定的适用主体", "", "超过国家和地方规定的标准", .ban⟩
theorem rule_57107dad1d56_22 (e : Evidence) :
    review check_57107dad1d56_22 e = outcome check_57107dad1d56_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_57107dad1d56_22.context = .yes ∧ e.party check_57107dad1d56_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57107dad1d56_22.action = .yes ∧ qualification check_57107dad1d56_22 e = .yes :=
  review_iff check_57107dad1d56_22 e
example : tests check_57107dad1d56_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第二十四条（节选）　禁止超重、超限等影响堤防安全的机动车在堤顶行驶；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5ad3c0fecc48_24 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "超重、超限等影响堤防安全的机动车在堤顶行驶", .ban⟩
theorem rule_5ad3c0fecc48_24 (e : Evidence) :
    review check_5ad3c0fecc48_24 e = outcome check_5ad3c0fecc48_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ad3c0fecc48_24.context = .yes ∧ e.party check_5ad3c0fecc48_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ad3c0fecc48_24.action = .yes ∧ qualification check_5ad3c0fecc48_24 e = .yes :=
  review_iff check_5ad3c0fecc48_24 e
example : tests check_5ad3c0fecc48_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第八十一条（节选）　依照本条例规定，对经营者处十万元以上罚款，应当告知当事人有要求听证的权利。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_79513a30ca8f_81 : Rule :=
  ⟨"依照本条例规定，对经营者处十万元以上罚款，", "本分句依上下文确定的适用主体", "", "告知当事人有要求听证的权利", .duty⟩
theorem rule_79513a30ca8f_81 (e : Evidence) :
    review check_79513a30ca8f_81 e = outcome check_79513a30ca8f_81.mode true ↔ e.sameEvent = true ∧
    e.applies check_79513a30ca8f_81.context = .yes ∧ e.party check_79513a30ca8f_81.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79513a30ca8f_81.action = .yes ∧ qualification check_79513a30ca8f_81 e = .yes :=
  review_iff check_79513a30ca8f_81 e
example : tests check_79513a30ca8f_81 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第三十二条（节选）　不具备回收利用条件确需排放的，应当经过充分燃烧或者采取其他污染防治措施，达到国家或者地方规定的标准。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_92a292533651_32 : Rule :=
  ⟨"不具备回收利用条件确需排放的，", "本分句依上下文确定的适用主体", "", "经过充分燃烧或者采取其他污染防治措施，达到国家或者地方规定的标准", .duty⟩
theorem rule_92a292533651_32 (e : Evidence) :
    review check_92a292533651_32 e = outcome check_92a292533651_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_92a292533651_32.context = .yes ∧ e.party check_92a292533651_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92a292533651_32.action = .yes ∧ qualification check_92a292533651_32 e = .yes :=
  review_iff check_92a292533651_32 e
example : tests check_92a292533651_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第四十四条（节选）　业主委员会成员人数为单数，其任期除议事规则另有规定外一般为三年，可以连选连任。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8fbd45f5ed53_44 : Rule :=
  ⟨"业主委员会成员人数为单数，其任期除议事规则另有规定外一般为三年，", "本分句依上下文确定的适用主体", "", "连选连任", .choice⟩
theorem rule_8fbd45f5ed53_44 (e : Evidence) :
    review check_8fbd45f5ed53_44 e = outcome check_8fbd45f5ed53_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_8fbd45f5ed53_44.context = .yes ∧ e.party check_8fbd45f5ed53_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8fbd45f5ed53_44.action = .yes ∧ qualification check_8fbd45f5ed53_44 e = .yes :=
  review_iff check_8fbd45f5ed53_44 e
example : tests check_8fbd45f5ed53_44 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第二十五条（节选）　通过互感器窃电的，计算窃电量时还应当乘以相应的互感器倍率。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4fd6db380f87_25 : Rule :=
  ⟨"通过互感器窃电的，计算窃电量时还", "本分句依上下文确定的适用主体", "", "乘以相应的互感器倍率", .duty⟩
theorem rule_4fd6db380f87_25 (e : Evidence) :
    review check_4fd6db380f87_25 e = outcome check_4fd6db380f87_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fd6db380f87_25.context = .yes ∧ e.party check_4fd6db380f87_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fd6db380f87_25.action = .yes ∧ qualification check_4fd6db380f87_25 e = .yes :=
  review_iff check_4fd6db380f87_25 e
example : tests check_4fd6db380f87_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第三十四条（节选）　人民法院、人民检察院、公安机关在刑事案件办理过程中，应当按照有关规定统一知识产权刑事案件立案、追诉和裁判标准并向社会公开；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4c67cd539f8b_34 : Rule :=
  ⟨"人民法院、人民检察院、公安机关在刑事案件办理过程中，", "本分句依上下文确定的适用主体", "", "按照有关规定统一知识产权刑事案件立案、追诉和裁判标准并向社会公开", .duty⟩
theorem rule_4c67cd539f8b_34 (e : Evidence) :
    review check_4c67cd539f8b_34 e = outcome check_4c67cd539f8b_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c67cd539f8b_34.context = .yes ∧ e.party check_4c67cd539f8b_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c67cd539f8b_34.action = .yes ∧ qualification check_4c67cd539f8b_34 e = .yes :=
  review_iff check_4c67cd539f8b_34 e
example : tests check_4c67cd539f8b_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第三十一条（节选）　禁止任何组织和个人以科普为名，组织反科学、伪科学和迷信活动，骗取钱财，扰乱社会秩序。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e3264b2340ff_31 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何组织和个人以科普为名，组织反科学、伪科学和迷信活动，骗取钱财，扰乱社会秩序", .ban⟩
theorem rule_e3264b2340ff_31 (e : Evidence) :
    review check_e3264b2340ff_31 e = outcome check_e3264b2340ff_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3264b2340ff_31.context = .yes ∧ e.party check_e3264b2340ff_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3264b2340ff_31.action = .yes ∧ qualification check_e3264b2340ff_31 e = .yes :=
  review_iff check_e3264b2340ff_31 e
example : tests check_e3264b2340ff_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第二十七条（节选）　经本人或者其亲属同意，对手术病人可以进行术前艾滋病检测。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cd25b39cb4e5_27 : Rule :=
  ⟨"经本人或者其亲属同意，对手术病人", "本分句依上下文确定的适用主体", "", "进行术前艾滋病检测", .choice⟩
theorem rule_cd25b39cb4e5_27 (e : Evidence) :
    review check_cd25b39cb4e5_27 e = outcome check_cd25b39cb4e5_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd25b39cb4e5_27.context = .yes ∧ e.party check_cd25b39cb4e5_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd25b39cb4e5_27.action = .yes ∧ qualification check_cd25b39cb4e5_27 e = .yes :=
  review_iff check_cd25b39cb4e5_27 e
example : tests check_cd25b39cb4e5_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第六十八条（节选）　省邮政管理部门依照《中华人民共和国邮政法》和本条例做出对个人五千元以上、对单位五万元以上罚款的处罚决定，应当告知当事人有要求举行听证的权利。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1dd78c77459d_68 : Rule :=
  ⟨"省邮政管理部门依照《中华人民共和国邮政法》和本条例做出对个人五千元以上、对单位五万元以上罚款的处罚决定，", "本分句依上下文确定的适用主体", "", "告知当事人有要求举行听证的权利", .duty⟩
theorem rule_1dd78c77459d_68 (e : Evidence) :
    review check_1dd78c77459d_68 e = outcome check_1dd78c77459d_68.mode true ↔ e.sameEvent = true ∧
    e.applies check_1dd78c77459d_68.context = .yes ∧ e.party check_1dd78c77459d_68.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1dd78c77459d_68.action = .yes ∧ qualification check_1dd78c77459d_68 e = .yes :=
  review_iff check_1dd78c77459d_68 e
example : tests check_1dd78c77459d_68 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文节选
第三十二条（节选）　依照本条例规定，对个人处三万元以上、对单位处十万元以上的罚款，应当告知当事人有要求听证的权利。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_dfa9e110d150_32 : Rule :=
  ⟨"依照本条例规定，对个人处三万元以上、对单位处十万元以上的罚款，", "本分句依上下文确定的适用主体", "", "告知当事人有要求听证的权利", .duty⟩
theorem rule_dfa9e110d150_32 (e : Evidence) :
    review check_dfa9e110d150_32 e = outcome check_dfa9e110d150_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_dfa9e110d150_32.context = .yes ∧ e.party check_dfa9e110d150_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dfa9e110d150_32.action = .yes ∧ qualification check_dfa9e110d150_32 e = .yes :=
  review_iff check_dfa9e110d150_32 e
example : tests check_dfa9e110d150_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第五十六条（节选）　临震应急期一般为十日，必要时可以延长十日。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0e4ea36d8450_56 : Rule :=
  ⟨"临震应急期一般为十日，必要时", "本分句依上下文确定的适用主体", "", "延长十日", .choice⟩
theorem rule_0e4ea36d8450_56 (e : Evidence) :
    review check_0e4ea36d8450_56 e = outcome check_0e4ea36d8450_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e4ea36d8450_56.context = .yes ∧ e.party check_0e4ea36d8450_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e4ea36d8450_56.action = .yes ∧ qualification check_0e4ea36d8450_56 e = .yes :=
  review_iff check_0e4ea36d8450_56 e
example : tests check_0e4ea36d8450_56 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第三十二条（节选）　使用非物质文化遗产，利用非物质文化遗产代表性项目进行创作、改编、出版、表演、展示、产品开发、旅游等活动，应当尊重其形式和内涵，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cd97ca87bbe7_32 : Rule :=
  ⟨"使用非物质文化遗产，利用非物质文化遗产代表性项目进行创作、改编、出版、表演、展示、产品开发、旅游等活动，", "本分句依上下文确定的适用主体", "", "尊重其形式和内涵", .duty⟩
theorem rule_cd97ca87bbe7_32 (e : Evidence) :
    review check_cd97ca87bbe7_32 e = outcome check_cd97ca87bbe7_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd97ca87bbe7_32.context = .yes ∧ e.party check_cd97ca87bbe7_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd97ca87bbe7_32.action = .yes ∧ qualification check_cd97ca87bbe7_32 e = .yes :=
  review_iff check_cd97ca87bbe7_32 e
example : tests check_cd97ca87bbe7_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第二十一条（节选）　经认定的高新技术产业发展项目新建生产经营用房的，经企业所在地设区的市人民政府同意后，可以免缴城市基础设施配套费；
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_28b65dc24aef_21 : Rule :=
  ⟨"经认定的高新技术产业发展项目新建生产经营用房的，经企业所在地设区的市人民政府同意后，", "本分句依上下文确定的适用主体", "", "免缴城市基础设施配套费", .choice⟩
theorem rule_28b65dc24aef_21 (e : Evidence) :
    review check_28b65dc24aef_21 e = outcome check_28b65dc24aef_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_28b65dc24aef_21.context = .yes ∧ e.party check_28b65dc24aef_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28b65dc24aef_21.action = .yes ∧ qualification check_28b65dc24aef_21 e = .yes :=
  review_iff check_28b65dc24aef_21 e
example : tests check_28b65dc24aef_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
