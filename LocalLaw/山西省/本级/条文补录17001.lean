import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第二十六条（节选）　雁门关农牧交错带内设区的市、县（市、区）人民政府应当引导企业、农民专业合作社发展杂粮、马铃薯、食用菌、蔬果、中药材等优势特色产业。
同一主体整组行为的履行义务
-/
def check_a060a236c9e1_26 : Rule :=
  ⟨"本条适用范围与共同条件", "雁门关农牧交错带内设区的市、县（市、区）人民政府", "", "引导企业、农民专业合作社发展杂粮、马铃薯、食用菌、蔬果、中药材等优势特色产业", .duty⟩
theorem rule_a060a236c9e1_26 (e : Evidence) :
    review check_a060a236c9e1_26 e = outcome check_a060a236c9e1_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_a060a236c9e1_26.context = .yes ∧ e.party check_a060a236c9e1_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a060a236c9e1_26.action = .yes ∧ qualification check_a060a236c9e1_26 e = .yes :=
  review_iff check_a060a236c9e1_26 e
example : tests check_a060a236c9e1_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d4d517067d
原文节选
第二十四条（节选）　监狱、看守所、戒毒场所和社区矫正机构应当为监狱服刑人员、被羁押人员、戒毒人员和社区矫正对象提供阅读资源，组织开展阅读活动。
同一主体整组行为的履行义务
-/
def check_62cb0aeb1fbb_24 : Rule :=
  ⟨"本条适用范围与共同条件", "监狱、看守所、戒毒场所和社区矫正机构", "", "为监狱服刑人员、被羁押人员、戒毒人员和社区矫正对象提供阅读资源，组织开展阅读活动", .duty⟩
theorem rule_62cb0aeb1fbb_24 (e : Evidence) :
    review check_62cb0aeb1fbb_24 e = outcome check_62cb0aeb1fbb_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_62cb0aeb1fbb_24.context = .yes ∧ e.party check_62cb0aeb1fbb_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62cb0aeb1fbb_24.action = .yes ∧ qualification check_62cb0aeb1fbb_24 e = .yes :=
  review_iff check_62cb0aeb1fbb_24 e
example : tests check_62cb0aeb1fbb_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第十九条（节选）　在城镇，较大单位可以单独划分为一个或几个选区，没有工作单位的市民可按居住状况单独划分选区，也可与就近单位联合划分选区。
同一主体整组行为的选择办理
-/
def check_4d4f4eb0ccae_19 : Rule :=
  ⟨"在城镇", "较大单位", "", "单独划分为一个或几个选区，没有工作单位的市民可按居住状况单独划分选区，也可与就近单位联合划分选区", .choice⟩
theorem rule_4d4f4eb0ccae_19 (e : Evidence) :
    review check_4d4f4eb0ccae_19 e = outcome check_4d4f4eb0ccae_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d4f4eb0ccae_19.context = .yes ∧ e.party check_4d4f4eb0ccae_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d4f4eb0ccae_19.action = .yes ∧ qualification check_4d4f4eb0ccae_19 e = .yes :=
  review_iff check_4d4f4eb0ccae_19 e
example : tests check_4d4f4eb0ccae_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第六十六条（节选）　矿山、金属冶炼、城市轨道交通运营、建筑施工单位和危险物品的生产、经营、储存单位应当建立应急救援组织，配备必要的应急救援器材、设备和物资，并进行经常性维护、保养，保证正常运转。
同一主体整组行为的履行义务
-/
def check_d5ea0dcba52e_66 : Rule :=
  ⟨"本条适用范围与共同条件", "矿山、金属冶炼、城市轨道交通运营、建筑施工单位和危险物品的生产、经营、储存单位", "", "建立应急救援组织，配备必要的应急救援器材、设备和物资，并进行经常性维护、保养，保证正常运转", .duty⟩
theorem rule_d5ea0dcba52e_66 (e : Evidence) :
    review check_d5ea0dcba52e_66 e = outcome check_d5ea0dcba52e_66.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5ea0dcba52e_66.context = .yes ∧ e.party check_d5ea0dcba52e_66.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5ea0dcba52e_66.action = .yes ∧ qualification check_d5ea0dcba52e_66 e = .yes :=
  review_iff check_d5ea0dcba52e_66 e
example : tests check_d5ea0dcba52e_66 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a5f776d331b28
原文节选
第十七条（节选）　人民法院、人民检察院，公安、教育、民政、司法行政、卫生健康等部门，工会、共产主义青年团、妇女联合会、残疾人联合会等组织，应当坚持和完善服务管理制度，加强对吸毒人员、刑满释放人员、社区矫正对象、流浪乞讨人员、不良行为青少年和严重精神障碍患者等重点人群的管理与服务。
同一主体整组行为的履行义务
-/
def check_2398f0b83a2f_17 : Rule :=
  ⟨"人民法院、人民检察院，公安、教育、民政、司法行政、卫生健康等部门", "工会、共产主义青年团、妇女联合会、残疾人联合会等组织", "", "坚持和完善服务管理制度，加强对吸毒人员、刑满释放人员、社区矫正对象、流浪乞讨人员、不良行为青少年和严重精神障碍患者等重点人群的管理与服务", .duty⟩
theorem rule_2398f0b83a2f_17 (e : Evidence) :
    review check_2398f0b83a2f_17 e = outcome check_2398f0b83a2f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_2398f0b83a2f_17.context = .yes ∧ e.party check_2398f0b83a2f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2398f0b83a2f_17.action = .yes ∧ qualification check_2398f0b83a2f_17 e = .yes :=
  review_iff check_2398f0b83a2f_17 e
example : tests check_2398f0b83a2f_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88
原文节选
第十七条（节选）　县级以上人民政府应当按照全省数字产业发展要求，结合本地实际，制定政策措施，加快发展电子信息制造业、软件和信息技术服务业、信息通信业、广播电视和卫星传输服务业、互联网服务业，重点推动大数据、信创、通用计算设备、光电信息、半导体、新型化学电池、人工智能及智能装备、网络安全、电磁防护等新一代信息技术产业发展，培育区块链、量子科技、虚拟现实等产业。
同一主体整组行为的履行义务
-/
def check_a5742c337488_17 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "按照全省数字产业发展要求，结合本地实际，制定政策措施，加快发展电子信息制造业、软件和信息技术服务业、信息通信业、广播电视和卫星传输服务业、互联网服务业，重点推动大数据、信创、通用计算设备、光电信息、半导体、新型化学电池、人工智能及智能装备、网络安全、电磁防护等新一代信息技术产业发展，培育区块链、量子科技、虚拟现实等产业", .duty⟩
theorem rule_a5742c337488_17 (e : Evidence) :
    review check_a5742c337488_17 e = outcome check_a5742c337488_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5742c337488_17.context = .yes ∧ e.party check_a5742c337488_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5742c337488_17.action = .yes ∧ qualification check_a5742c337488_17 e = .yes :=
  review_iff check_a5742c337488_17 e
example : tests check_a5742c337488_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
原文节选
第十四条（节选）　设区的市国家安全机关对涉及国家安全事项建设项目提出采取安全防范措施的，建设单位应当将安全防范措施作为建设项目的组成部分，同步设计、同步建设、同步运行，所需费用纳入建设项目预算。
同一主体整组行为的履行义务
-/
def check_7d93b769f2d4_14 : Rule :=
  ⟨"设区的市国家安全机关对涉及国家安全事项建设项目提出采取安全防范措施的", "建设单位", "", "将安全防范措施作为建设项目的组成部分，同步设计、同步建设、同步运行，所需费用纳入建设项目预算", .duty⟩
theorem rule_7d93b769f2d4_14 (e : Evidence) :
    review check_7d93b769f2d4_14 e = outcome check_7d93b769f2d4_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d93b769f2d4_14.context = .yes ∧ e.party check_7d93b769f2d4_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d93b769f2d4_14.action = .yes ∧ qualification check_7d93b769f2d4_14 e = .yes :=
  review_iff check_7d93b769f2d4_14 e
example : tests check_7d93b769f2d4_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第十一条（节选）　村（居）民委员会应当加强对村（居）民和流动人口的禁毒宣传教育，在村规民约、居民公约中规定禁毒的内容。
同一主体整组行为的履行义务
-/
def check_71629d58bdc4_11 : Rule :=
  ⟨"本条适用范围与共同条件", "村（居）民委员会", "", "加强对村（居）民和流动人口的禁毒宣传教育，在村规民约、居民公约中规定禁毒的内容", .duty⟩
theorem rule_71629d58bdc4_11 (e : Evidence) :
    review check_71629d58bdc4_11 e = outcome check_71629d58bdc4_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_71629d58bdc4_11.context = .yes ∧ e.party check_71629d58bdc4_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71629d58bdc4_11.action = .yes ∧ qualification check_71629d58bdc4_11 e = .yes :=
  review_iff check_71629d58bdc4_11 e
example : tests check_71629d58bdc4_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第十三条（节选）　国家机关、社会团体、企事业单位以及其他组织应当对其工作人员开展禁毒宣传教育。
同一主体整组行为的履行义务
-/
def check_71629d58bdc4_13 : Rule :=
  ⟨"本条适用范围与共同条件", "国家机关、社会团体、企事业单位以及其他组织", "", "对其工作人员开展禁毒宣传教育", .duty⟩
theorem rule_71629d58bdc4_13 (e : Evidence) :
    review check_71629d58bdc4_13 e = outcome check_71629d58bdc4_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_71629d58bdc4_13.context = .yes ∧ e.party check_71629d58bdc4_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71629d58bdc4_13.action = .yes ∧ qualification check_71629d58bdc4_13 e = .yes :=
  review_iff check_71629d58bdc4_13 e
example : tests check_71629d58bdc4_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第二十四条（节选）　文化旅游、市场监督管理、行政审批服务管理等部门应当配合公安机关对娱乐场所的投资人、拟任的法定代表人和其他负责人进行涉毒背景审查。
同一主体整组行为的履行义务
-/
def check_71629d58bdc4_24 : Rule :=
  ⟨"本条适用范围与共同条件", "文化旅游、市场监督管理、行政审批服务管理等部门", "", "配合公安机关对娱乐场所的投资人、拟任的法定代表人和其他负责人进行涉毒背景审查", .duty⟩
theorem rule_71629d58bdc4_24 (e : Evidence) :
    review check_71629d58bdc4_24 e = outcome check_71629d58bdc4_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_71629d58bdc4_24.context = .yes ∧ e.party check_71629d58bdc4_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71629d58bdc4_24.action = .yes ∧ qualification check_71629d58bdc4_24 e = .yes :=
  review_iff check_71629d58bdc4_24 e
example : tests check_71629d58bdc4_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第三十三条（节选）　公安机关、司法行政部门应当根据实际需要确定专门的强制隔离戒毒场所，或者在强制隔离戒毒场所内开辟专门区域，用于收治病残强制隔离戒毒人员。
同一主体整组行为的履行义务
-/
def check_71629d58bdc4_33 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关、司法行政部门", "", "根据实际需要确定专门的强制隔离戒毒场所，或者在强制隔离戒毒场所内开辟专门区域，用于收治病残强制隔离戒毒人员", .duty⟩
theorem rule_71629d58bdc4_33 (e : Evidence) :
    review check_71629d58bdc4_33 e = outcome check_71629d58bdc4_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_71629d58bdc4_33.context = .yes ∧ e.party check_71629d58bdc4_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71629d58bdc4_33.action = .yes ∧ qualification check_71629d58bdc4_33 e = .yes :=
  review_iff check_71629d58bdc4_33 e
example : tests check_71629d58bdc4_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
原文节选
第十八条（节选）　私营企业工会有权参加对职工伤亡事故和其他严重危害职工安全与健康问题的调查，并向有关部门提出处理意见。
同一主体整组行为的行使权利
-/
def check_8ebf19f43179_18 : Rule :=
  ⟨"本条适用范围与共同条件", "私营企业工会", "", "参加对职工伤亡事故和其他严重危害职工安全与健康问题的调查，并向有关部门提出处理意见", .right⟩
theorem rule_8ebf19f43179_18 (e : Evidence) :
    review check_8ebf19f43179_18 e = outcome check_8ebf19f43179_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ebf19f43179_18.context = .yes ∧ e.party check_8ebf19f43179_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ebf19f43179_18.action = .yes ∧ qualification check_8ebf19f43179_18 e = .yes :=
  review_iff check_8ebf19f43179_18 e
example : tests check_8ebf19f43179_18 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文节选
第二十五条（节选）　交通运输部门和公安机关交通管理部门应当保证应急处置车辆的线路畅通和优先通行，必要时开辟专用通道;
同一主体整组行为的履行义务
-/
def check_3b529a425401_25 : Rule :=
  ⟨"本条适用范围与共同条件", "交通运输部门和公安机关交通管理部门", "", "保证应急处置车辆的线路畅通和优先通行，必要时开辟专用通道", .duty⟩
theorem rule_3b529a425401_25 (e : Evidence) :
    review check_3b529a425401_25 e = outcome check_3b529a425401_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b529a425401_25.context = .yes ∧ e.party check_3b529a425401_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b529a425401_25.action = .yes ∧ qualification check_3b529a425401_25 e = .yes :=
  review_iff check_3b529a425401_25 e
example : tests check_3b529a425401_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文节选
第三十六条（节选）　突发事件发生后，事发地县（市、区）人民政府应当迅速先行采取应急救援和处置措施，控制事态发展或者灾情蔓延。
同一主体整组行为的履行义务
-/
def check_3b529a425401_36 : Rule :=
  ⟨"突发事件发生后", "事发地县（市、区）人民政府", "", "迅速先行采取应急救援和处置措施，控制事态发展或者灾情蔓延", .duty⟩
theorem rule_3b529a425401_36 (e : Evidence) :
    review check_3b529a425401_36 e = outcome check_3b529a425401_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b529a425401_36.context = .yes ∧ e.party check_3b529a425401_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b529a425401_36.action = .yes ∧ qualification check_3b529a425401_36 e = .yes :=
  review_iff check_3b529a425401_36 e
example : tests check_3b529a425401_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
