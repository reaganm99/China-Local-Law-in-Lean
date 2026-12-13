import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《江苏省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c
原文节选
第三十条（节选）　从事继续教育工作的人员不认真履行职责或者弄虚作假的，由其所在单位或者上级主管部门责令改正，并可以视情节轻重给予处分。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_f57fb986f099_30 : Rule :=
  ⟨"从事继续教育工作的人员不认真履行职责或者弄虚作假的", "由其所在单位或者上级主管部门责令改正，并可以视情节轻重给予处分", .assignment⟩
theorem rule_f57fb986f099_30 (e : Evidence) :
    applyRule check_f57fb986f099_30 e = result check_f57fb986f099_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f57fb986f099_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f57fb986f099_30.response = .yes :=
  triggered_iff check_f57fb986f099_30 e
example : tests check_f57fb986f099_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文节选
第十八条（节选）　对职务发明创造的发明人或者设计人的奖励、报酬，单位与其有约定的，从其约定；
条件或办理时点对应的完整前件与适用依据分支
-/
def check_7a93a91a588b_18 : Rule :=
  ⟨"对职务发明创造的发明人或者设计人的奖励、报酬，单位与其有约定的", "从其约定", .referral⟩
theorem rule_7a93a91a588b_18 (e : Evidence) :
    applyRule check_7a93a91a588b_18 e = result check_7a93a91a588b_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7a93a91a588b_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7a93a91a588b_18.response = .yes :=
  triggered_iff check_7a93a91a588b_18 e
example : tests check_7a93a91a588b_18 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第十七条（节选）　主席团第一次会议由省人民代表大会常务委员会主任或者受委托的副主任召集并主持，会议推选主席团常务主席后，由主席团常务主席主持。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_294b2a91c307_17 : Rule :=
  ⟨"主席团第一次会议由省人民代表大会常务委员会主任或者受委托的副主任召集并主持，会议推选主席团常务主席后", "由主席团常务主席主持", .assignment⟩
theorem rule_294b2a91c307_17 (e : Evidence) :
    applyRule check_294b2a91c307_17 e = result check_294b2a91c307_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_294b2a91c307_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_294b2a91c307_17.response = .yes :=
  triggered_iff check_294b2a91c307_17 e
example : tests check_294b2a91c307_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第二十五条（节选）　因见义勇为负伤人员在救治期间的医疗、交通、护理等有关费用，有加害人、责任人的，由加害人、责任人依法承担，行为发生地县级公安机关监督加害人或者责任人及时支付；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_2e4bcff4c1f2_25 : Rule :=
  ⟨"因见义勇为负伤人员在救治期间的医疗、交通、护理等有关费用，有加害人、责任人的", "由加害人、责任人依法承担，行为发生地县级公安机关监督加害人或者责任人及时支付", .assignment⟩
theorem rule_2e4bcff4c1f2_25 (e : Evidence) :
    applyRule check_2e4bcff4c1f2_25 e = result check_2e4bcff4c1f2_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2e4bcff4c1f2_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2e4bcff4c1f2_25.response = .yes :=
  triggered_iff check_2e4bcff4c1f2_25 e
example : tests check_2e4bcff4c1f2_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3
原文节选
第二十四条（节选）　工龄满二十五年以上的归侨女职工，退休时退休金不足原工资额百分之九十五的，由所在单位补足。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_1b8f62231854_24 : Rule :=
  ⟨"工龄满二十五年以上的归侨女职工，退休时退休金不足原工资额百分之九十五的", "由所在单位补足", .assignment⟩
theorem rule_1b8f62231854_24 (e : Evidence) :
    applyRule check_1b8f62231854_24 e = result check_1b8f62231854_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1b8f62231854_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1b8f62231854_24.response = .yes :=
  triggered_iff check_1b8f62231854_24 e
example : tests check_1b8f62231854_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
原文节选
第十六条（节选）　新兵的被装调拨至县（市、区）人民政府兵役机关指定地点后，由县（市、区）人民政府兵役机关在新兵起运前发给新兵。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_53d5586fa099_16 : Rule :=
  ⟨"新兵的被装调拨至县（市、区）人民政府兵役机关指定地点后", "由县（市、区）人民政府兵役机关在新兵起运前发给新兵", .assignment⟩
theorem rule_53d5586fa099_16 (e : Evidence) :
    applyRule check_53d5586fa099_16 e = result check_53d5586fa099_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_53d5586fa099_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_53d5586fa099_16.response = .yes :=
  triggered_iff check_53d5586fa099_16 e
example : tests check_53d5586fa099_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
原文节选
第十七条（节选）　退兵结束后，县级以上地方人民政府征兵办公室应当会同本级卫生健康、公安等部门，对因未按照国家规定开展体格检查、政治考核等原因造成退兵的相关责任进行认定。
条件或办理时点对应的完整前件与应办分支
-/
def check_53d5586fa099_17 : Rule :=
  ⟨"退兵结束后", "县级以上地方人民政府征兵办公室应当会同本级卫生健康、公安等部门，对因未按照国家规定开展体格检查、政治考核等原因造成退兵的相关责任进行认定", .duty⟩
theorem rule_53d5586fa099_17 (e : Evidence) :
    applyRule check_53d5586fa099_17 e = result check_53d5586fa099_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_53d5586fa099_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_53d5586fa099_17.response = .yes :=
  triggered_iff check_53d5586fa099_17 e
example : tests check_53d5586fa099_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第四十八条（节选）　构成违反治安管理行为的，由公安机关依法给予治安管理处罚；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_64d5cea611c1_48 : Rule :=
  ⟨"构成违反治安管理行为的", "由公安机关依法给予治安管理处罚", .assignment⟩
theorem rule_64d5cea611c1_48 (e : Evidence) :
    applyRule check_64d5cea611c1_48 e = result check_64d5cea611c1_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_64d5cea611c1_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_64d5cea611c1_48.response = .yes :=
  triggered_iff check_64d5cea611c1_48 e
example : tests check_64d5cea611c1_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7
原文节选
第四十三条（节选）　各级广播、电视台站拒不插播、增播重大或者突发灾害性天气气候警报的，由主管机关或者所在单位对直接负责的主管人员和其他直接责任人员依法给予处分。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_4eaed6f18972_43 : Rule :=
  ⟨"各级广播、电视台站拒不插播、增播重大或者突发灾害性天气气候警报的", "由主管机关或者所在单位对直接负责的主管人员和其他直接责任人员依法给予处分", .assignment⟩
theorem rule_4eaed6f18972_43 (e : Evidence) :
    applyRule check_4eaed6f18972_43 e = result check_4eaed6f18972_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4eaed6f18972_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4eaed6f18972_43.response = .yes :=
  triggered_iff check_4eaed6f18972_43 e
example : tests check_4eaed6f18972_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第三十三条（节选）　需要国家搜救力量和省外搜救力量参加水上搜寻救助行动的，由省水上搜救中心统一协调。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_87c1b1e47fd8_33 : Rule :=
  ⟨"需要国家搜救力量和省外搜救力量参加水上搜寻救助行动的", "由省水上搜救中心统一协调", .assignment⟩
theorem rule_87c1b1e47fd8_33 (e : Evidence) :
    applyRule check_87c1b1e47fd8_33 e = result check_87c1b1e47fd8_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_87c1b1e47fd8_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_87c1b1e47fd8_33.response = .yes :=
  triggered_iff check_87c1b1e47fd8_33 e
example : tests check_87c1b1e47fd8_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文节选
第三十八条（节选）　对涉及生活饮用水的水源地保护、水污染防治、供水管理以及应急处置，法律、法规另有规定的，还应当依照其规定执行。
条件或办理时点对应的完整前件与应办分支
-/
def check_9ee561c83228_38 : Rule :=
  ⟨"对涉及生活饮用水的水源地保护、水污染防治、供水管理以及应急处置，法律、法规另有规定的", "还应当依照其规定执行", .duty⟩
theorem rule_9ee561c83228_38 (e : Evidence) :
    applyRule check_9ee561c83228_38 e = result check_9ee561c83228_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9ee561c83228_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9ee561c83228_38.response = .yes :=
  triggered_iff check_9ee561c83228_38 e
example : tests check_9ee561c83228_38 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
