import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第三十七条（节选）　工会、职工或者其他有关组织和个人发现企业在订立、履行工资集体合同过程中违反本条例规定的，可以向人力资源社会保障行政部门投诉或者举报，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4a1dbb6d9782_37 : Rule :=
  ⟨"工会、职工或者其他有关组织和个人发现企业在订立、履行工资集体合同过程中违反本条例规定的，", "本分句依上下文确定的适用主体", "", "向人力资源社会保障行政部门投诉或者举报", .choice⟩
theorem rule_4a1dbb6d9782_37 (e : Evidence) :
    review check_4a1dbb6d9782_37 e = outcome check_4a1dbb6d9782_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a1dbb6d9782_37.context = .yes ∧ e.party check_4a1dbb6d9782_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a1dbb6d9782_37.action = .yes ∧ qualification check_4a1dbb6d9782_37 e = .yes :=
  review_iff check_4a1dbb6d9782_37 e
example : tests check_4a1dbb6d9782_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第十一条（节选）　主要农作物品种在推广前应当通过审定，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f5708e579131_11 : Rule :=
  ⟨"主要农作物品种在推广前", "本分句依上下文确定的适用主体", "", "通过审定", .duty⟩
theorem rule_f5708e579131_11 (e : Evidence) :
    review check_f5708e579131_11 e = outcome check_f5708e579131_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5708e579131_11.context = .yes ∧ e.party check_f5708e579131_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5708e579131_11.action = .yes ∧ qualification check_f5708e579131_11 e = .yes :=
  review_iff check_f5708e579131_11 e
example : tests check_f5708e579131_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区农村牧区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
原文节选
第二十一条（节选）　自治区对国家或者自治区确定的集中连片特困地区实行差别化产业政策，对上述地区的经济社会发展项目应当优先审批、实施。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c79355125bd7_21 : Rule :=
  ⟨"自治区对国家或者自治区确定的集中连片特困地区实行差别化产业政策", "对上述地区的经济社会发展项目", "优先", "审批、实施", .duty⟩
theorem rule_c79355125bd7_21 (e : Evidence) :
    review check_c79355125bd7_21 e = outcome check_c79355125bd7_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_c79355125bd7_21.context = .yes ∧ e.party check_c79355125bd7_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c79355125bd7_21.action = .yes ∧ qualification check_c79355125bd7_21 e = .yes :=
  review_iff check_c79355125bd7_21 e
example : tests check_c79355125bd7_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第四十三条（节选）　选举人对于代表候选人可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7af522fa468a_43 : Rule :=
  ⟨"选举人对于代表候选人", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_7af522fa468a_43 (e : Evidence) :
    review check_7af522fa468a_43 e = outcome check_7af522fa468a_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_7af522fa468a_43.context = .yes ∧ e.party check_7af522fa468a_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7af522fa468a_43.action = .yes ∧ qualification check_7af522fa468a_43 e = .yes :=
  review_iff check_7af522fa468a_43 e
example : tests check_7af522fa468a_43 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第四十一条（节选）　热用户有权就经营收费、供热服务等事项向供热单位、供热行政主管部门查询或者投诉；
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bf8296c44935_41 : Rule :=
  ⟨"热用户", "本分句依上下文确定的适用主体", "", "就经营收费、供热服务等事项向供热单位、供热行政主管部门查询或者投诉", .right⟩
theorem rule_bf8296c44935_41 (e : Evidence) :
    review check_bf8296c44935_41 e = outcome check_bf8296c44935_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf8296c44935_41.context = .yes ∧ e.party check_bf8296c44935_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf8296c44935_41.action = .yes ∧ qualification check_bf8296c44935_41 e = .yes :=
  review_iff check_bf8296c44935_41 e
example : tests check_bf8296c44935_41 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第四十九条（节选）　对违反协议规定的定点医疗机构和定点零售药店，视违约情形，可以采取拒付费用、限期整改、终止协议等措施予以处理。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0900a18a86fb_49 : Rule :=
  ⟨"对违反协议规定的定点医疗机构和定点零售药店，视违约情形，", "本分句依上下文确定的适用主体", "", "采取拒付费用、限期整改、终止协议等措施予以处理", .choice⟩
theorem rule_0900a18a86fb_49 (e : Evidence) :
    review check_0900a18a86fb_49 e = outcome check_0900a18a86fb_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_0900a18a86fb_49.context = .yes ∧ e.party check_0900a18a86fb_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0900a18a86fb_49.action = .yes ∧ qualification check_0900a18a86fb_49 e = .yes :=
  review_iff check_0900a18a86fb_49 e
example : tests check_0900a18a86fb_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第三十四条（节选）　生产经营单位委托其他单位进行前款规定的危险作业时，应当在作业前与受委托方签订安全生产管理协议，明确各自的安全生产管理责任。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fafc701849f9_34 : Rule :=
  ⟨"生产经营单位委托其他单位进行前款规定的危险作业时，", "本分句依上下文确定的适用主体", "", "在作业前与受委托方签订安全生产管理协议，明确各自的安全生产管理责任", .duty⟩
theorem rule_fafc701849f9_34 (e : Evidence) :
    review check_fafc701849f9_34 e = outcome check_fafc701849f9_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_fafc701849f9_34.context = .yes ∧ e.party check_fafc701849f9_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fafc701849f9_34.action = .yes ∧ qualification check_fafc701849f9_34 e = .yes :=
  review_iff check_fafc701849f9_34 e
example : tests check_fafc701849f9_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第二十二条（节选）　代表参加本级人民代表大会表决，可以表示赞成，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_527de15b9cc5_22 : Rule :=
  ⟨"代表参加本级人民代表大会表决，", "本分句依上下文确定的适用主体", "", "表示赞成", .choice⟩
theorem rule_527de15b9cc5_22 (e : Evidence) :
    review check_527de15b9cc5_22 e = outcome check_527de15b9cc5_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_527de15b9cc5_22.context = .yes ∧ e.party check_527de15b9cc5_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_527de15b9cc5_22.action = .yes ∧ qualification check_527de15b9cc5_22 e = .yes :=
  review_iff check_527de15b9cc5_22 e
example : tests check_527de15b9cc5_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第三十条（节选）　登记参加选举的嘎查村民对候选人可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_701d4899eb57_30 : Rule :=
  ⟨"登记参加选举的嘎查村民对候选人", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_701d4899eb57_30 (e : Evidence) :
    review check_701d4899eb57_30 e = outcome check_701d4899eb57_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_701d4899eb57_30.context = .yes ∧ e.party check_701d4899eb57_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_701d4899eb57_30.action = .yes ∧ qualification check_701d4899eb57_30 e = .yes :=
  review_iff check_701d4899eb57_30 e
example : tests check_701d4899eb57_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第二十四条（节选）　未成年人的父母或者其他监护人应当依法履行监护和教育职责，增强监护责任意识和能力，以文明的方式进行家庭教育，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_96cd3e3aa08c_24 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "依法", "履行监护和教育职责，增强监护责任意识和能力，以文明的方式进行家庭教育", .duty⟩
theorem rule_96cd3e3aa08c_24 (e : Evidence) :
    review check_96cd3e3aa08c_24 e = outcome check_96cd3e3aa08c_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_96cd3e3aa08c_24.context = .yes ∧ e.party check_96cd3e3aa08c_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96cd3e3aa08c_24.action = .yes ∧ qualification check_96cd3e3aa08c_24 e = .yes :=
  review_iff check_96cd3e3aa08c_24 e
example : tests check_96cd3e3aa08c_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第三条（节选）　开展志愿服务，应当坚持中国共产党的领导，践行社会主义核心价值观，铸牢中华民族共同体意识，遵循自愿、无偿、平等、诚信、合法的原则，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_14c79919037a_3 : Rule :=
  ⟨"开展志愿服务，", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导，践行社会主义核心价值观，铸牢中华民族共同体意识，遵循自愿、无偿、平等、诚信、合法的原则", .duty⟩
theorem rule_14c79919037a_3 (e : Evidence) :
    review check_14c79919037a_3 e = outcome check_14c79919037a_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_14c79919037a_3.context = .yes ∧ e.party check_14c79919037a_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14c79919037a_3.action = .yes ∧ qualification check_14c79919037a_3 e = .yes :=
  review_iff check_14c79919037a_3 e
example : tests check_14c79919037a_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第四条（节选）　一切机关、组织和个人都有依法保护文物的义务，并有权对违反文物保护法律、法规的行为进行制止、投诉、举报。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7a8372014cb8_4 : Rule :=
  ⟨"一切机关、组织和个人都有依法保护文物的义务，并", "本分句依上下文确定的适用主体", "", "对违反文物保护法律、法规的行为进行制止、投诉、举报", .right⟩
theorem rule_7a8372014cb8_4 (e : Evidence) :
    review check_7a8372014cb8_4 e = outcome check_7a8372014cb8_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a8372014cb8_4.context = .yes ∧ e.party check_7a8372014cb8_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a8372014cb8_4.action = .yes ∧ qualification check_7a8372014cb8_4 e = .yes :=
  review_iff check_7a8372014cb8_4 e
example : tests check_7a8372014cb8_4 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第四十二条（节选）　个人在景区提供前款规定的具有危险性的旅游项目服务的，应当与景区签订合同，服从景区管理。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0a3696357db0_42 : Rule :=
  ⟨"个人在景区提供前款规定的具有危险性的旅游项目服务的，", "本分句依上下文确定的适用主体", "", "与景区签订合同，服从景区管理", .duty⟩
theorem rule_0a3696357db0_42 (e : Evidence) :
    review check_0a3696357db0_42 e = outcome check_0a3696357db0_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a3696357db0_42.context = .yes ∧ e.party check_0a3696357db0_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a3696357db0_42.action = .yes ∧ qualification check_0a3696357db0_42 e = .yes :=
  review_iff check_0a3696357db0_42 e
example : tests check_0a3696357db0_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第二十条（节选）　住宅物业由业主自行管理的，业主大会、业主委员会应当参照前款规定履行消防安全职责；
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f1006d1b24f5_20 : Rule :=
  ⟨"住宅物业由业主自行管理的", "业主大会、业主委员会", "", "参照前款规定履行消防安全职责", .duty⟩
theorem rule_f1006d1b24f5_20 (e : Evidence) :
    review check_f1006d1b24f5_20 e = outcome check_f1006d1b24f5_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1006d1b24f5_20.context = .yes ∧ e.party check_f1006d1b24f5_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1006d1b24f5_20.action = .yes ∧ qualification check_f1006d1b24f5_20 e = .yes :=
  review_iff check_f1006d1b24f5_20 e
example : tests check_f1006d1b24f5_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第二十八条（节选）　禁止在储粮、堆放柴草等具有火灾危险的场所吸烟、使用明火，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f1006d1b24f5_28 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在储粮、堆放柴草等具有火灾危险的场所吸烟、使用明火", .ban⟩
theorem rule_f1006d1b24f5_28 (e : Evidence) :
    review check_f1006d1b24f5_28 e = outcome check_f1006d1b24f5_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1006d1b24f5_28.context = .yes ∧ e.party check_f1006d1b24f5_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1006d1b24f5_28.action = .yes ∧ qualification check_f1006d1b24f5_28 e = .yes :=
  review_iff check_f1006d1b24f5_28 e
example : tests check_f1006d1b24f5_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第五十三条（节选）　前款中的志愿消防队、微型消防站应当定期开展灭火技能训练，掌握防火、灭火知识和消防器材使用方法，提高扑救初起火灾的能力。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f1006d1b24f5_53 : Rule :=
  ⟨"前款中的志愿消防队、微型消防站", "本分句依上下文确定的适用主体", "定期", "开展灭火技能训练，掌握防火、灭火知识和消防器材使用方法，提高扑救初起火灾的能力", .duty⟩
theorem rule_f1006d1b24f5_53 (e : Evidence) :
    review check_f1006d1b24f5_53 e = outcome check_f1006d1b24f5_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1006d1b24f5_53.context = .yes ∧ e.party check_f1006d1b24f5_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1006d1b24f5_53.action = .yes ∧ qualification check_f1006d1b24f5_53 e = .yes :=
  review_iff check_f1006d1b24f5_53 e
example : tests check_f1006d1b24f5_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文节选
第四条（节选）　在边远和交通不便的农村、牧区、林区，可以设置仅限于向本地市场供应畜禽产品的小型畜禽屠宰场点。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d307f81e550e_4 : Rule :=
  ⟨"在边远和交通不便的农村、牧区、林区，", "本分句依上下文确定的适用主体", "", "设置仅限于向本地市场供应畜禽产品的小型畜禽屠宰场点", .choice⟩
theorem rule_d307f81e550e_4 (e : Evidence) :
    review check_d307f81e550e_4 e = outcome check_d307f81e550e_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_d307f81e550e_4.context = .yes ∧ e.party check_d307f81e550e_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d307f81e550e_4.action = .yes ∧ qualification check_d307f81e550e_4 e = .yes :=
  review_iff check_d307f81e550e_4 e
example : tests check_d307f81e550e_4 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文节选
第二十五条（节选）　禁止任何单位和个人为未经定点违法从事畜禽屠宰活动的单位和个人提供畜禽屠宰场所或者畜禽产品储存设施，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d307f81e550e_25 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位和个人为未经定点违法从事畜禽屠宰活动的单位和个人提供畜禽屠宰场所或者畜禽产品储存设施", .ban⟩
theorem rule_d307f81e550e_25 (e : Evidence) :
    review check_d307f81e550e_25 e = outcome check_d307f81e550e_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_d307f81e550e_25.context = .yes ∧ e.party check_d307f81e550e_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d307f81e550e_25.action = .yes ∧ qualification check_d307f81e550e_25 e = .yes :=
  review_iff check_d307f81e550e_25 e
example : tests check_d307f81e550e_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第二十九条（节选）　调解矛盾纠纷在不违反法律、法规的前提下，可以适用行业规范、交易习惯、村规民约、居民公约、道德规范和善良风俗。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e2f459ca545e_29 : Rule :=
  ⟨"调解矛盾纠纷在不违反法律、法规的前提下，", "本分句依上下文确定的适用主体", "", "适用行业规范、交易习惯、村规民约、居民公约、道德规范和善良风俗", .choice⟩
theorem rule_e2f459ca545e_29 (e : Evidence) :
    review check_e2f459ca545e_29 e = outcome check_e2f459ca545e_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2f459ca545e_29.context = .yes ∧ e.party check_e2f459ca545e_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2f459ca545e_29.action = .yes ∧ qualification check_e2f459ca545e_29 e = .yes :=
  review_iff check_e2f459ca545e_29 e
example : tests check_e2f459ca545e_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第五十二条（节选）　任何单位和个人对违反矿产资源法律、法规的行为，有权向旗县级以上人民政府自然资源主管部门和其他有关部门举报，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4b2c6d067d90_52 : Rule :=
  ⟨"任何单位和个人对违反矿产资源法律、法规的行为，", "本分句依上下文确定的适用主体", "", "向旗县级以上人民政府自然资源主管部门和其他有关部门举报", .right⟩
theorem rule_4b2c6d067d90_52 (e : Evidence) :
    review check_4b2c6d067d90_52 e = outcome check_4b2c6d067d90_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b2c6d067d90_52.context = .yes ∧ e.party check_4b2c6d067d90_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b2c6d067d90_52.action = .yes ∧ qualification check_4b2c6d067d90_52 e = .yes :=
  review_iff check_4b2c6d067d90_52 e
example : tests check_4b2c6d067d90_52 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第三十六条（节选）　吸毒人员自愿接受强制隔离戒毒的，经强制隔离戒毒场所所在地公安机关同意，可以到强制隔离戒毒场所戒毒。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ebdd3694c9a4_36 : Rule :=
  ⟨"吸毒人员自愿接受强制隔离戒毒的，经强制隔离戒毒场所所在地公安机关同意，", "本分句依上下文确定的适用主体", "", "到强制隔离戒毒场所戒毒", .choice⟩
theorem rule_ebdd3694c9a4_36 (e : Evidence) :
    review check_ebdd3694c9a4_36 e = outcome check_ebdd3694c9a4_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebdd3694c9a4_36.context = .yes ∧ e.party check_ebdd3694c9a4_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebdd3694c9a4_36.action = .yes ∧ qualification check_ebdd3694c9a4_36 e = .yes :=
  review_iff check_ebdd3694c9a4_36 e
example : tests check_ebdd3694c9a4_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第六十九条（节选）　旗县级以上人民政府根据国防动员实施的需要，可以动员符合法定条件的公民和组织担负国防勤务，并明确其规模、专业和具体任务。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_18b607b76238_69 : Rule :=
  ⟨"旗县级以上人民政府根据国防动员实施的需要，", "本分句依上下文确定的适用主体", "", "动员符合法定条件的公民和组织担负国防勤务，并明确其规模、专业和具体任务", .choice⟩
theorem rule_18b607b76238_69 (e : Evidence) :
    review check_18b607b76238_69 e = outcome check_18b607b76238_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_18b607b76238_69.context = .yes ∧ e.party check_18b607b76238_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18b607b76238_69.action = .yes ∧ qualification check_18b607b76238_69 e = .yes :=
  review_iff check_18b607b76238_69 e
example : tests check_18b607b76238_69 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846ab3005c6
原文节选
第四条（节选）　任何单位和个人不得以任何方式窃电，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e2c2f9f0e4c1_4 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "以任何方式窃电", .ban⟩
theorem rule_e2c2f9f0e4c1_4 (e : Evidence) :
    review check_e2c2f9f0e4c1_4 e = outcome check_e2c2f9f0e4c1_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2c2f9f0e4c1_4.context = .yes ∧ e.party check_e2c2f9f0e4c1_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2c2f9f0e4c1_4.action = .yes ∧ qualification check_e2c2f9f0e4c1_4 e = .yes :=
  review_iff check_e2c2f9f0e4c1_4 e
example : tests check_e2c2f9f0e4c1_4 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
