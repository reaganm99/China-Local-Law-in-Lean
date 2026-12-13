import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f927fb39d6
原文节选
第八条（节选）　省人大常委会闭会期间，急需处理许可对省人民代表大会代表逮捕、刑事审判或者采取法律规定的其他限制人身自由的措施申请，可以先由省人大常委会主任会议讨论、决定，再由主任会议提请省人大常委会下次会议确认。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_20dd169fba70_8 : Rule :=
  ⟨"省人大常委会闭会期间，急需处理许可对省人民代表大会代表逮捕、刑事审判或者采取法律规定的其他限制人身自由的措施申请，", "本分句依上下文确定的适用主体", "", "先由省人大常委会主任会议讨论、决定，再由主任会议提请省人大常委会下次会议确认", .choice⟩
theorem rule_20dd169fba70_8 (e : Evidence) :
    review check_20dd169fba70_8 e = outcome check_20dd169fba70_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_20dd169fba70_8.context = .yes ∧ e.party check_20dd169fba70_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20dd169fba70_8.action = .yes ∧ qualification check_20dd169fba70_8 e = .yes :=
  review_iff check_20dd169fba70_8 e
example : tests check_20dd169fba70_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文节选
第八条（节选）　开展前款工作依法需要具备相应资质的，应当取得相应资质。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1f63e24732fc_8 : Rule :=
  ⟨"开展前款工作依法需要具备相应资质的，", "本分句依上下文确定的适用主体", "", "取得相应资质", .duty⟩
theorem rule_1f63e24732fc_8 (e : Evidence) :
    review check_1f63e24732fc_8 e = outcome check_1f63e24732fc_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f63e24732fc_8.context = .yes ∧ e.party check_1f63e24732fc_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f63e24732fc_8.action = .yes ∧ qualification check_1f63e24732fc_8 e = .yes :=
  review_iff check_1f63e24732fc_8 e
example : tests check_1f63e24732fc_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文节选
第十八条（节选）　对违反捐赠人捐赠意愿的行为，捐赠人有权质询和投诉，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cd9f468901c0_18 : Rule :=
  ⟨"对违反捐赠人捐赠意愿的行为，捐赠人", "本分句依上下文确定的适用主体", "", "质询和投诉", .right⟩
theorem rule_cd9f468901c0_18 (e : Evidence) :
    review check_cd9f468901c0_18 e = outcome check_cd9f468901c0_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd9f468901c0_18.context = .yes ∧ e.party check_cd9f468901c0_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd9f468901c0_18.action = .yes ∧ qualification check_cd9f468901c0_18 e = .yes :=
  review_iff check_cd9f468901c0_18 e
example : tests check_cd9f468901c0_18 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第十五条（节选）　聚居境内同一少数民族的总人口数不足境内总人口数百分之十五的，每一代表所代表的人口数可以适当少于当地人民代表大会每一代表所代表的人口数，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0c99e12c1a6d_15 : Rule :=
  ⟨"聚居境内同一少数民族的总人口数不足境内总人口数百分之十五的，每一代表所代表的人口数", "本分句依上下文确定的适用主体", "", "适当少于当地人民代表大会每一代表所代表的人口数", .choice⟩
theorem rule_0c99e12c1a6d_15 (e : Evidence) :
    review check_0c99e12c1a6d_15 e = outcome check_0c99e12c1a6d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c99e12c1a6d_15.context = .yes ∧ e.party check_0c99e12c1a6d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c99e12c1a6d_15.action = .yes ∧ qualification check_0c99e12c1a6d_15 e = .yes :=
  review_iff check_0c99e12c1a6d_15 e
example : tests check_0c99e12c1a6d_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第二十一条（节选）　设在乡、镇的不属于县级以下人民政府领导的企业事业单位的人员，可以只参加县级人民代表大会代表的选举，不参加乡、镇的人民代表大会代表的选举。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0c99e12c1a6d_21 : Rule :=
  ⟨"设在乡、镇的不属于县级以下人民政府领导的企业事业单位的人员，", "本分句依上下文确定的适用主体", "", "只参加县级人民代表大会代表的选举，不参加乡、镇的人民代表大会代表的选举", .choice⟩
theorem rule_0c99e12c1a6d_21 (e : Evidence) :
    review check_0c99e12c1a6d_21 e = outcome check_0c99e12c1a6d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c99e12c1a6d_21.context = .yes ∧ e.party check_0c99e12c1a6d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c99e12c1a6d_21.action = .yes ∧ qualification check_0c99e12c1a6d_21 e = .yes :=
  review_iff check_0c99e12c1a6d_21 e
example : tests check_0c99e12c1a6d_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第四十三条（节选）　选民对于代表候选人可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0c99e12c1a6d_43 : Rule :=
  ⟨"选民对于代表候选人", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_0c99e12c1a6d_43 (e : Evidence) :
    review check_0c99e12c1a6d_43 e = outcome check_0c99e12c1a6d_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c99e12c1a6d_43.context = .yes ∧ e.party check_0c99e12c1a6d_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c99e12c1a6d_43.action = .yes ∧ qualification check_0c99e12c1a6d_43 e = .yes :=
  review_iff check_0c99e12c1a6d_43 e
example : tests check_0c99e12c1a6d_43 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第三十一条（节选）　本条第一款和第二款规定的事项应当向社会公布。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_42f4603e0bfc_31 : Rule :=
  ⟨"本条适用范围与共同条件", "本条第一款和第二款规定的事项", "", "向社会公布", .duty⟩
theorem rule_42f4603e0bfc_31 (e : Evidence) :
    review check_42f4603e0bfc_31 e = outcome check_42f4603e0bfc_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_42f4603e0bfc_31.context = .yes ∧ e.party check_42f4603e0bfc_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42f4603e0bfc_31.action = .yes ∧ qualification check_42f4603e0bfc_31 e = .yes :=
  review_iff check_42f4603e0bfc_31 e
example : tests check_42f4603e0bfc_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第三十九条（节选）　医疗保障经办机构违反前款规定的，医疗保障行政部门应当予以纠正；
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_42f4603e0bfc_39 : Rule :=
  ⟨"医疗保障经办机构违反前款规定的", "医疗保障行政部门", "", "予以纠正", .duty⟩
theorem rule_42f4603e0bfc_39 (e : Evidence) :
    review check_42f4603e0bfc_39 e = outcome check_42f4603e0bfc_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_42f4603e0bfc_39.context = .yes ∧ e.party check_42f4603e0bfc_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42f4603e0bfc_39.action = .yes ∧ qualification check_42f4603e0bfc_39 e = .yes :=
  review_iff check_42f4603e0bfc_39 e
example : tests check_42f4603e0bfc_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文节选
第二十一条（节选）　离婚妇女和丧偶妇女有权处分个人所有的财产，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ca28d14acef3_21 : Rule :=
  ⟨"离婚妇女和丧偶妇女", "本分句依上下文确定的适用主体", "", "处分个人所有的财产", .right⟩
theorem rule_ca28d14acef3_21 (e : Evidence) :
    review check_ca28d14acef3_21 e = outcome check_ca28d14acef3_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca28d14acef3_21.context = .yes ∧ e.party check_ca28d14acef3_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca28d14acef3_21.action = .yes ∧ qualification check_ca28d14acef3_21 e = .yes :=
  review_iff check_ca28d14acef3_21 e
example : tests check_ca28d14acef3_21 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文节选
第二十三条（节选）　依托救助管理机构设立的临时庇护场所，应当与救助场所分设，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e7f397a13336_23 : Rule :=
  ⟨"依托救助管理机构设立的临时庇护场所，", "本分句依上下文确定的适用主体", "", "与救助场所分设", .duty⟩
theorem rule_e7f397a13336_23 (e : Evidence) :
    review check_e7f397a13336_23 e = outcome check_e7f397a13336_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7f397a13336_23.context = .yes ∧ e.party check_e7f397a13336_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7f397a13336_23.action = .yes ∧ qualification check_e7f397a13336_23 e = .yes :=
  review_iff check_e7f397a13336_23 e
example : tests check_e7f397a13336_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d50347f2655
原文节选
第六条（节选）　气象台站在确保公众气象预报、灾害性天气警报等公益性气象无偿服务的前提下，可以依法开展气象有偿服务。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_39ea35ecfdcb_6 : Rule :=
  ⟨"气象台站在确保公众气象预报、灾害性天气警报等公益性气象无偿服务的前提下，", "本分句依上下文确定的适用主体", "依法", "开展气象有偿服务", .choice⟩
theorem rule_39ea35ecfdcb_6 (e : Evidence) :
    review check_39ea35ecfdcb_6 e = outcome check_39ea35ecfdcb_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_39ea35ecfdcb_6.context = .yes ∧ e.party check_39ea35ecfdcb_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39ea35ecfdcb_6.action = .yes ∧ qualification check_39ea35ecfdcb_6 e = .yes :=
  review_iff check_39ea35ecfdcb_6 e
example : tests check_39ea35ecfdcb_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第九条（节选）　机动车安全技术检验机构应当按照国家有关技术标准开展安全技术检验工作，建立受检车辆安全技术检验档案和信息共享平台，接受公安机关交通管理部门的监督检查，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e83476478a4d_9 : Rule :=
  ⟨"本条适用范围与共同条件", "机动车安全技术检验机构", "", "按照国家有关技术标准开展安全技术检验工作，建立受检车辆安全技术检验档案和信息共享平台，接受公安机关交通管理部门的监督检查", .duty⟩
theorem rule_e83476478a4d_9 (e : Evidence) :
    review check_e83476478a4d_9 e = outcome check_e83476478a4d_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_e83476478a4d_9.context = .yes ∧ e.party check_e83476478a4d_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e83476478a4d_9.action = .yes ∧ qualification check_e83476478a4d_9 e = .yes :=
  review_iff check_e83476478a4d_9 e
example : tests check_e83476478a4d_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第三十条（节选）　旅游景区从业人员、旅游者因有本规定第二十八条、第二十九条规定的行为受到行政处罚、法院判决其承担法律责任或者造成严重社会不良影响的，应当按照国家有关规定纳入旅游不文明行为记录，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1b2cdf90fd3b_30 : Rule :=
  ⟨"旅游景区从业人员、旅游者因有本规定第二十八条、第二十九条规定的行为受到行政处罚、法院判决其承担法律责任或者造成严重社会不良影响的，", "本分句依上下文确定的适用主体", "", "按照国家有关规定纳入旅游不文明行为记录", .duty⟩
theorem rule_1b2cdf90fd3b_30 (e : Evidence) :
    review check_1b2cdf90fd3b_30 e = outcome check_1b2cdf90fd3b_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b2cdf90fd3b_30.context = .yes ∧ e.party check_1b2cdf90fd3b_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b2cdf90fd3b_30.action = .yes ∧ qualification check_1b2cdf90fd3b_30 e = .yes :=
  review_iff check_1b2cdf90fd3b_30 e
example : tests check_1b2cdf90fd3b_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第三十条（节选）　新闻媒体采访报道涉及未成年人事件应当客观、审慎和适度，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_211c1696d7b9_30 : Rule :=
  ⟨"新闻媒体采访报道涉及未成年人事件", "本分句依上下文确定的适用主体", "", "客观、审慎和适度", .duty⟩
theorem rule_211c1696d7b9_30 (e : Evidence) :
    review check_211c1696d7b9_30 e = outcome check_211c1696d7b9_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_211c1696d7b9_30.context = .yes ∧ e.party check_211c1696d7b9_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_211c1696d7b9_30.action = .yes ∧ qualification check_211c1696d7b9_30 e = .yes :=
  review_iff check_211c1696d7b9_30 e
example : tests check_211c1696d7b9_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文节选
第十七条（节选）　任何单位和个人对违法采挖、捕捞、出售、购买、利用、运输、携带、寄递珊瑚礁、砗磲的行为，有权向当地海洋、渔业、交通运输、工商、公安、海警、海关、海事、边防、邮政等部门举报。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d6b24cae87af_17 : Rule :=
  ⟨"任何单位和个人对违法采挖、捕捞、出售、购买、利用、运输、携带、寄递珊瑚礁、砗磲的行为，", "本分句依上下文确定的适用主体", "", "向当地海洋、渔业、交通运输、工商、公安、海警、海关、海事、边防、邮政等部门举报", .right⟩
theorem rule_d6b24cae87af_17 (e : Evidence) :
    review check_d6b24cae87af_17 e = outcome check_d6b24cae87af_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6b24cae87af_17.context = .yes ∧ e.party check_d6b24cae87af_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6b24cae87af_17.action = .yes ∧ qualification check_d6b24cae87af_17 e = .yes :=
  review_iff check_d6b24cae87af_17 e
example : tests check_d6b24cae87af_17 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《海南省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdea0d1276e9b
原文节选
第二十四条（节选）　税务机关应当依法征税，落实税收优惠政策，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4aad6caace83_24 : Rule :=
  ⟨"本条适用范围与共同条件", "税务机关", "依法", "征税，落实税收优惠政策", .duty⟩
theorem rule_4aad6caace83_24 (e : Evidence) :
    review check_4aad6caace83_24 e = outcome check_4aad6caace83_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_4aad6caace83_24.context = .yes ∧ e.party check_4aad6caace83_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4aad6caace83_24.action = .yes ∧ qualification check_4aad6caace83_24 e = .yes :=
  review_iff check_4aad6caace83_24 e
example : tests check_4aad6caace83_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《海南省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280713c348d6
原文节选
第十二条（节选）　县级以上红十字会可以按照国家有关规定和本行政区域卫生发展规划，开办或者合办与红十字会宗旨相符的红十字医院、急救中心（站），从事人道主义救助工作。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_71b23470f524_12 : Rule :=
  ⟨"县级以上红十字会", "本分句依上下文确定的适用主体", "", "按照国家有关规定和本行政区域卫生发展规划，开办或者合办与红十字会宗旨相符的红十字医院、急救中心（站），从事人道主义救助工作", .choice⟩
theorem rule_71b23470f524_12 (e : Evidence) :
    review check_71b23470f524_12 e = outcome check_71b23470f524_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_71b23470f524_12.context = .yes ∧ e.party check_71b23470f524_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71b23470f524_12.action = .yes ∧ qualification check_71b23470f524_12 e = .yes :=
  review_iff check_71b23470f524_12 e
example : tests check_71b23470f524_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《海南省统计管理规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501898c6d8d2e6e91
原文节选
第十条（节选）　国家机关、企业事业单位、个体工商户以及其他组织和个人等统计调查对象，应当按照国家有关规定和统计调查制度，通过国家统计联网直报系统、海南统计大数据平台等渠道真实、准确、完整、及时地提供统计调查所需的资料，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e80af3bbafce_10 : Rule :=
  ⟨"国家机关、企业事业单位、个体工商户以及其他组织和个人等统计调查对象，", "本分句依上下文确定的适用主体", "", "按照国家有关规定和统计调查制度，通过国家统计联网直报系统、海南统计大数据平台等渠道真实、准确、完整、及时地提供统计调查所需的资料", .duty⟩
theorem rule_e80af3bbafce_10 (e : Evidence) :
    review check_e80af3bbafce_10 e = outcome check_e80af3bbafce_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_e80af3bbafce_10.context = .yes ∧ e.party check_e80af3bbafce_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e80af3bbafce_10.action = .yes ∧ qualification check_e80af3bbafce_10 e = .yes :=
  review_iff check_e80af3bbafce_10 e
example : tests check_e80af3bbafce_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第七条（节选）　省邮政管理部门可以根据本省经济和社会发展实际，对交通不便的边远地区的邮政营业时间和投递频次、乡镇政府所在地以外农村地区的邮政营业时间和投递频次、本省行政区域范围内邮件互寄时限等方面制定地方标准，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_54f7ec134c97_7 : Rule :=
  ⟨"本条适用范围与共同条件", "省邮政管理部门", "", "根据本省经济和社会发展实际，对交通不便的边远地区的邮政营业时间和投递频次、乡镇政府所在地以外农村地区的邮政营业时间和投递频次、本省行政区域范围内邮件互寄时限等方面制定地方标准", .choice⟩
theorem rule_54f7ec134c97_7 (e : Evidence) :
    review check_54f7ec134c97_7 e = outcome check_54f7ec134c97_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_54f7ec134c97_7.context = .yes ∧ e.party check_54f7ec134c97_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54f7ec134c97_7.action = .yes ∧ qualification check_54f7ec134c97_7 e = .yes :=
  review_iff check_54f7ec134c97_7 e
example : tests check_54f7ec134c97_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
