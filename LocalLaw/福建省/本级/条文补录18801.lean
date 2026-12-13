import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第六条（节选）　本条例由公安机关负责监督实施。
事项与原文指定办理方
-/
def check_cb1dedc137d1_6 : Rule :=
  ⟨"本条例", "由公安机关负责监督实施", .assignment⟩
theorem rule_cb1dedc137d1_6 (e : Evidence) :
    applyRule check_cb1dedc137d1_6 e = result check_cb1dedc137d1_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cb1dedc137d1_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cb1dedc137d1_6.response = .yes :=
  triggered_iff check_cb1dedc137d1_6 e
example : tests check_cb1dedc137d1_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第二十五条（节选）　对贯彻执行本条例成绩显著的单位或者个人，由单位或者主管机关、公安机关、人民政府给予表彰、奖励。
事项与原文指定办理方
-/
def check_cb1dedc137d1_25 : Rule :=
  ⟨"对贯彻执行本条例成绩显著的单位或者个人，", "由单位或者主管机关、公安机关、人民政府给予表彰、奖励", .assignment⟩
theorem rule_cb1dedc137d1_25 (e : Evidence) :
    applyRule check_cb1dedc137d1_25 e = result check_cb1dedc137d1_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cb1dedc137d1_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cb1dedc137d1_25.response = .yes :=
  triggered_iff check_cb1dedc137d1_25 e
example : tests check_cb1dedc137d1_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第二十四条（节选）　农业机械服务组织实施跨区机耕、机收等作业，由农业机械管理部门负责具体组织协调，并发放农业农村部统一制作的跨区作业证；
事项与原文指定办理方
-/
def check_258f51bbffcd_24 : Rule :=
  ⟨"农业机械服务组织实施跨区机耕、机收等作业，", "由农业机械管理部门负责具体组织协调，并发放农业农村部统一制作的跨区作业证", .assignment⟩
theorem rule_258f51bbffcd_24 (e : Evidence) :
    applyRule check_258f51bbffcd_24 e = result check_258f51bbffcd_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_258f51bbffcd_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_258f51bbffcd_24.response = .yes :=
  triggered_iff check_258f51bbffcd_24 e
example : tests check_258f51bbffcd_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第四十三条（节选）　无明确责任人或者责任人已不具备责任能力的危险废物或者疑似危险废物，由所在地县级人民政府安排资金，采取措施，按照国家有关规定和标准进行处置，并治理被污染的环境。
事项与原文指定办理方
-/
def check_6ab292aad60d_43 : Rule :=
  ⟨"无明确责任人或者责任人已不具备责任能力的危险废物或者疑似危险废物，", "由所在地县级人民政府安排资金，采取措施，按照国家有关规定和标准进行处置，并治理被污染的环境", .assignment⟩
theorem rule_6ab292aad60d_43 (e : Evidence) :
    applyRule check_6ab292aad60d_43 e = result check_6ab292aad60d_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6ab292aad60d_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6ab292aad60d_43.response = .yes :=
  triggered_iff check_6ab292aad60d_43 e
example : tests check_6ab292aad60d_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718711c594629a
原文节选
第十七条（节选）　用人单位未按规定及时为职工办理生育保险并足额缴费，或者中断缴费致使女职工无法享受保险待遇的，女职工生育津贴和生育医疗费用由用人单位按照国家和本省规定的项目和标准支付。
事项与原文指定办理方
-/
def check_6c1afcf18f76_17 : Rule :=
  ⟨"用人单位未按规定及时为职工办理生育保险并足额缴费，或者中断缴费致使女职工无法享受保险待遇的，女职工生育津贴和生育医疗费用", "由用人单位按照国家和本省规定的项目和标准支付", .assignment⟩
theorem rule_6c1afcf18f76_17 (e : Evidence) :
    applyRule check_6c1afcf18f76_17 e = result check_6c1afcf18f76_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6c1afcf18f76_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6c1afcf18f76_17.response = .yes :=
  triggered_iff check_6c1afcf18f76_17 e
example : tests check_6c1afcf18f76_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第三十七条（节选）　重度残疾人、城乡低保残疾人参加城镇居民基本医疗保险和新型农村合作医疗保险的，其个人缴费部分由政府承担。
事项与原文指定办理方
-/
def check_1b7ae0a399a8_37 : Rule :=
  ⟨"重度残疾人、城乡低保残疾人参加城镇居民基本医疗保险和新型农村合作医疗保险的，其个人缴费部分", "由政府承担", .assignment⟩
theorem rule_1b7ae0a399a8_37 (e : Evidence) :
    applyRule check_1b7ae0a399a8_37 e = result check_1b7ae0a399a8_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1b7ae0a399a8_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1b7ae0a399a8_37.response = .yes :=
  triggered_iff check_1b7ae0a399a8_37 e
example : tests check_1b7ae0a399a8_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128507e5d103e
原文节选
第五条（节选）　婚前医学检查服务，由设区的市人民政府卫生行政部门许可的妇幼保健机构和其他医疗机构承担。
事项与原文指定办理方
-/
def check_66e0ce365311_5 : Rule :=
  ⟨"婚前医学检查服务，", "由设区的市人民政府卫生行政部门许可的妇幼保健机构和其他医疗机构承担", .assignment⟩
theorem rule_66e0ce365311_5 (e : Evidence) :
    applyRule check_66e0ce365311_5 e = result check_66e0ce365311_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_66e0ce365311_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_66e0ce365311_5.response = .yes :=
  triggered_iff check_66e0ce365311_5 e
example : tests check_66e0ce365311_5 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第二十八条（节选）　矿山企业已为职工投工伤保险的，在矿山事故中伤亡的职工，由保险部门按国家有关规定给予工伤保险待遇。
事项与原文指定办理方
-/
def check_536d3066d874_28 : Rule :=
  ⟨"矿山企业已为职工投工伤保险的，在矿山事故中伤亡的职工，", "由保险部门按国家有关规定给予工伤保险待遇", .assignment⟩
theorem rule_536d3066d874_28 (e : Evidence) :
    applyRule check_536d3066d874_28 e = result check_536d3066d874_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_536d3066d874_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_536d3066d874_28.response = .yes :=
  triggered_iff check_536d3066d874_28 e
example : tests check_536d3066d874_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef05a52ed8
原文节选
第二十二条（节选）　前款所规定场所的具体周边距离，由各市、县人民政府具体划定，报省人民政府批准。
事项与原文指定办理方
-/
def check_1f0192212018_22 : Rule :=
  ⟨"前款所规定场所的具体周边距离，", "由各市、县人民政府具体划定，报省人民政府批准", .assignment⟩
theorem rule_1f0192212018_22 (e : Evidence) :
    applyRule check_1f0192212018_22 e = result check_1f0192212018_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1f0192212018_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1f0192212018_22.response = .yes :=
  triggered_iff check_1f0192212018_22 e
example : tests check_1f0192212018_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文节选
第六条（节选）　在征兵工作中作出显著成绩的单位和个人，由各级地方人民政府或者兵役机关给予表彰、奖励。
事项与原文指定办理方
-/
def check_39a786f2b6fd_6 : Rule :=
  ⟨"在征兵工作中作出显著成绩的单位和个人，", "由各级地方人民政府或者兵役机关给予表彰、奖励", .assignment⟩
theorem rule_39a786f2b6fd_6 (e : Evidence) :
    applyRule check_39a786f2b6fd_6 e = result check_39a786f2b6fd_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_39a786f2b6fd_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_39a786f2b6fd_6.response = .yes :=
  triggered_iff check_39a786f2b6fd_6 e
example : tests check_39a786f2b6fd_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文节选
第三十条（节选）　义务兵服役期间及其家庭的优待，以及符合国家安置政策的退役士兵的安置工作，由县（市、区）人民政府民政等相关部门负责，同级人民政府兵役机关给予配合。
事项与原文指定办理方
-/
def check_39a786f2b6fd_30 : Rule :=
  ⟨"义务兵服役期间及其家庭的优待，以及符合国家安置政策的退役士兵的安置工作，", "由县（市、区）人民政府民政等相关部门负责，同级人民政府兵役机关给予配合", .assignment⟩
theorem rule_39a786f2b6fd_30 (e : Evidence) :
    applyRule check_39a786f2b6fd_30 e = result check_39a786f2b6fd_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_39a786f2b6fd_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_39a786f2b6fd_30.response = .yes :=
  triggered_iff check_39a786f2b6fd_30 e
example : tests check_39a786f2b6fd_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文节选
第三十七条（节选）　县（市、区）人民政府依照有关兵役法律、行政法规及本条例实施的行政处罚，由县（市、区）兵役机关具体办理。
事项与原文指定办理方
-/
def check_39a786f2b6fd_37 : Rule :=
  ⟨"县（市、区）人民政府依照有关兵役法律、行政法规及本条例实施的行政处罚，", "由县（市、区）兵役机关具体办理", .assignment⟩
theorem rule_39a786f2b6fd_37 (e : Evidence) :
    applyRule check_39a786f2b6fd_37 e = result check_39a786f2b6fd_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_39a786f2b6fd_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_39a786f2b6fd_37.response = .yes :=
  triggered_iff check_39a786f2b6fd_37 e
example : tests check_39a786f2b6fd_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第九条（节选）　国家级森林和野生动物类型自然保护区、国家级森林公园和国有林场经营的森林、林木和林地，由省人民政府登记造册，发放证书，并通知所在地的市、县人民政府。
事项与原文指定办理方
-/
def check_16e65e9f344c_9 : Rule :=
  ⟨"国家级森林和野生动物类型自然保护区、国家级森林公园和国有林场经营的森林、林木和林地，", "由省人民政府登记造册，发放证书，并通知所在地的市、县人民政府", .assignment⟩
theorem rule_16e65e9f344c_9 (e : Evidence) :
    applyRule check_16e65e9f344c_9 e = result check_16e65e9f344c_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16e65e9f344c_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16e65e9f344c_9.response = .yes :=
  triggered_iff check_16e65e9f344c_9 e
example : tests check_16e65e9f344c_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第四十七条（节选）　本条例规定的行政处罚，由县级以上人民政府林业主管部门或者其依法委托的组织实施。
事项与原文指定办理方
-/
def check_16e65e9f344c_47 : Rule :=
  ⟨"本条例规定的行政处罚，", "由县级以上人民政府林业主管部门或者其依法委托的组织实施", .assignment⟩
theorem rule_16e65e9f344c_47 (e : Evidence) :
    applyRule check_16e65e9f344c_47 e = result check_16e65e9f344c_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16e65e9f344c_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16e65e9f344c_47.response = .yes :=
  triggered_iff check_16e65e9f344c_47 e
example : tests check_16e65e9f344c_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第四十八条（节选）　林区的范围由省人民政府或者其授权的林业主管部门确定后公布。
事项与原文指定办理方
-/
def check_16e65e9f344c_48 : Rule :=
  ⟨"林区的范围", "由省人民政府或者其授权的林业主管部门确定后公布", .assignment⟩
theorem rule_16e65e9f344c_48 (e : Evidence) :
    applyRule check_16e65e9f344c_48 e = result check_16e65e9f344c_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16e65e9f344c_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16e65e9f344c_48.response = .yes :=
  triggered_iff check_16e65e9f344c_48 e
example : tests check_16e65e9f344c_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文节选
第三十五条（节选）　对查获的无船名船号或者船舶识别牌号、无船舶证书、无船籍港的船舶，由公安、海洋渔业、海事、海关、海警等部门或者机构以及乡镇人民政府、街道办事处按照各自职责依法处置。
事项与原文指定办理方
-/
def check_2a297d8fe7c6_35 : Rule :=
  ⟨"对查获的无船名船号或者船舶识别牌号、无船舶证书、无船籍港的船舶，", "由公安、海洋渔业、海事、海关、海警等部门或者机构以及乡镇人民政府、街道办事处按照各自职责依法处置", .assignment⟩
theorem rule_2a297d8fe7c6_35 (e : Evidence) :
    applyRule check_2a297d8fe7c6_35 e = result check_2a297d8fe7c6_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2a297d8fe7c6_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2a297d8fe7c6_35.response = .yes :=
  triggered_iff check_2a297d8fe7c6_35 e
example : tests check_2a297d8fe7c6_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803a8c64552
原文节选
第十九条（节选）　在爱国卫生工作中取得显著成绩的单位和个人，由各级爱卫会按有关规定给予表彰奖励。
事项与原文指定办理方
-/
def check_25d68d00f837_19 : Rule :=
  ⟨"在爱国卫生工作中取得显著成绩的单位和个人，", "由各级爱卫会按有关规定给予表彰奖励", .assignment⟩
theorem rule_25d68d00f837_19 (e : Evidence) :
    applyRule check_25d68d00f837_19 e = result check_25d68d00f837_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_25d68d00f837_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_25d68d00f837_19.response = .yes :=
  triggered_iff check_25d68d00f837_19 e
example : tests check_25d68d00f837_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第三十一条（节选）　具体办法由省人民政府公安机关会同有关部门制定。
事项与原文指定办理方
-/
def check_573f0acfc483_31 : Rule :=
  ⟨"具体办法", "由省人民政府公安机关会同有关部门制定", .assignment⟩
theorem rule_573f0acfc483_31 (e : Evidence) :
    applyRule check_573f0acfc483_31 e = result check_573f0acfc483_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_573f0acfc483_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_573f0acfc483_31.response = .yes :=
  triggered_iff check_573f0acfc483_31 e
example : tests check_573f0acfc483_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省重要水生动物苗种和亲体管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871977f2fa9
原文节选
第四条（节选）　县级以上人民政府渔业行政主管部门负责本辖区内苗种、亲体的管理工作，具体监督管理工作由其所属的渔政监督管理机构负责。
事项与原文指定办理方
-/
def check_5620425e5eb3_4 : Rule :=
  ⟨"县级以上人民政府渔业行政主管部门负责本辖区内苗种、亲体的管理工作，具体监督管理工作", "由其所属的渔政监督管理机构负责", .assignment⟩
theorem rule_5620425e5eb3_4 (e : Evidence) :
    applyRule check_5620425e5eb3_4 e = result check_5620425e5eb3_4.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5620425e5eb3_4.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5620425e5eb3_4.response = .yes :=
  triggered_iff check_5620425e5eb3_4 e
example : tests check_5620425e5eb3_4 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
