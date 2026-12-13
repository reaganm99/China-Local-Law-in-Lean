import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第四十四条（节选）　审判机关、检察机关和司法行政部门辅警的招聘、监督和保障，参照本条例有关规定执行，其具体职责、权利和义务由省高级人民法院、省人民检察院和省司法行政部门参照本条例确定的原则另行规定。
事项与原文指定办理方
-/
def check_8259e09b21f0_44 : Rule :=
  ⟨"审判机关、检察机关和司法行政部门辅警的招聘、监督和保障，参照本条例有关规定执行，其具体职责、权利和义务", "由省高级人民法院、省人民检察院和省司法行政部门参照本条例确定的原则另行规定", .assignment⟩
theorem rule_8259e09b21f0_44 (e : Evidence) :
    applyRule check_8259e09b21f0_44 e = result check_8259e09b21f0_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8259e09b21f0_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8259e09b21f0_44.response = .yes :=
  triggered_iff check_8259e09b21f0_44 e
example : tests check_8259e09b21f0_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第四十五条（节选）　公路路产赔偿或者补偿的收取具体办法和标准，由省交通运输主管部门会同省财政、价格主管部门制定。
事项与原文指定办理方
-/
def check_15f3f914075c_45 : Rule :=
  ⟨"公路路产赔偿或者补偿的收取具体办法和标准，", "由省交通运输主管部门会同省财政、价格主管部门制定", .assignment⟩
theorem rule_15f3f914075c_45 (e : Evidence) :
    applyRule check_15f3f914075c_45 e = result check_15f3f914075c_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_15f3f914075c_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_15f3f914075c_45.response = .yes :=
  triggered_iff check_15f3f914075c_45 e
example : tests check_15f3f914075c_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第二条（节选）　本省地方病病种的增加或者减少以及病（疫）区的确定，由省人民政府卫生行政管理部门根据法律、法规的规定和本省地方病流行、控制的情况提出，报省人民政府批准后公布。
事项与原文指定办理方
-/
def check_1a5f89e11c3b_2 : Rule :=
  ⟨"本省地方病病种的增加或者减少以及病（疫）区的确定，", "由省人民政府卫生行政管理部门根据法律、法规的规定和本省地方病流行、控制的情况提出，报省人民政府批准后公布", .assignment⟩
theorem rule_1a5f89e11c3b_2 (e : Evidence) :
    applyRule check_1a5f89e11c3b_2 e = result check_1a5f89e11c3b_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1a5f89e11c3b_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1a5f89e11c3b_2.response = .yes :=
  triggered_iff check_1a5f89e11c3b_2 e
example : tests check_1a5f89e11c3b_2 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第十条（节选）　选举委员会的印章，由县级人民代表大会常务委员会制发。
事项与原文指定办理方
-/
def check_3f133be2ef77_10 : Rule :=
  ⟨"选举委员会的印章，", "由县级人民代表大会常务委员会制发", .assignment⟩
theorem rule_3f133be2ef77_10 (e : Evidence) :
    applyRule check_3f133be2ef77_10 e = result check_3f133be2ef77_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3f133be2ef77_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3f133be2ef77_10.response = .yes :=
  triggered_iff check_3f133be2ef77_10 e
example : tests check_3f133be2ef77_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第十八条（节选）　代表名额由本级人民代表大会常务委员会或者本级选举委员会，根据本行政区域所辖的下一级各行政区域或者各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配。
事项与原文指定办理方
-/
def check_3f133be2ef77_18 : Rule :=
  ⟨"代表名额", "由本级人民代表大会常务委员会或者本级选举委员会，根据本行政区域所辖的下一级各行政区域或者各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配", .assignment⟩
theorem rule_3f133be2ef77_18 (e : Evidence) :
    applyRule check_3f133be2ef77_18 e = result check_3f133be2ef77_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3f133be2ef77_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3f133be2ef77_18.response = .yes :=
  triggered_iff check_3f133be2ef77_18 e
example : tests check_3f133be2ef77_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第二十八条（节选）　情节较重的，对有关责任人由其所在单位或者政府主管部门给予行政处分；
事项与原文指定办理方
-/
def check_3bce4ed058a1_28 : Rule :=
  ⟨"情节较重的，对有关责任人", "由其所在单位或者政府主管部门给予行政处分", .assignment⟩
theorem rule_3bce4ed058a1_28 (e : Evidence) :
    applyRule check_3bce4ed058a1_28 e = result check_3bce4ed058a1_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3bce4ed058a1_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3bce4ed058a1_28.response = .yes :=
  triggered_iff check_3bce4ed058a1_28 e
example : tests check_3bce4ed058a1_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第三十三条（节选）　单位管辖范围内允许社会机动车通行的地方，在公安机关交通管理部门指导下，由单位负责设置、维护、管理交通安全设施和交通标志、标线。
事项与原文指定办理方
-/
def check_066e86fbdc3a_33 : Rule :=
  ⟨"单位管辖范围内允许社会机动车通行的地方，在公安机关交通管理部门指导下，", "由单位负责设置、维护、管理交通安全设施和交通标志、标线", .assignment⟩
theorem rule_066e86fbdc3a_33 (e : Evidence) :
    applyRule check_066e86fbdc3a_33 e = result check_066e86fbdc3a_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_066e86fbdc3a_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_066e86fbdc3a_33.response = .yes :=
  triggered_iff check_066e86fbdc3a_33 e
example : tests check_066e86fbdc3a_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第七十五条（节选）　本办法应用中的具体问题由省人民政府公安行政管理部门负责解释。
事项与原文指定办理方
-/
def check_066e86fbdc3a_75 : Rule :=
  ⟨"本办法应用中的具体问题", "由省人民政府公安行政管理部门负责解释", .assignment⟩
theorem rule_066e86fbdc3a_75 (e : Evidence) :
    applyRule check_066e86fbdc3a_75 e = result check_066e86fbdc3a_75.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_066e86fbdc3a_75.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_066e86fbdc3a_75.response = .yes :=
  triggered_iff check_066e86fbdc3a_75 e
example : tests check_066e86fbdc3a_75 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第二十五条（节选）　出口国家及省级重点保护野生动物及其产品的，进出口国际公约所限制进出口的野生动物及其产品的，须经省野生动物行政主管部门审核，报林业部批准，取得允许进出口证明书，由省野生动物行政主管部门核发准运证。
事项与原文指定办理方
-/
def check_af9bf155eacf_25 : Rule :=
  ⟨"出口国家及省级重点保护野生动物及其产品的，进出口国际公约所限制进出口的野生动物及其产品的，须经省野生动物行政主管部门审核，报林业部批准，取得允许进出口证明书，", "由省野生动物行政主管部门核发准运证", .assignment⟩
theorem rule_af9bf155eacf_25 (e : Evidence) :
    applyRule check_af9bf155eacf_25 e = result check_af9bf155eacf_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_af9bf155eacf_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_af9bf155eacf_25.response = .yes :=
  triggered_iff check_af9bf155eacf_25 e
example : tests check_af9bf155eacf_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802569143f4
原文节选
第九条（节选）　残疾人证由残疾人本人或者其监护人向户口所在地残疾人联合会提出申请，免费办理。
事项与原文指定办理方
-/
def check_73df013f4bfe_9 : Rule :=
  ⟨"残疾人证", "由残疾人本人或者其监护人向户口所在地残疾人联合会提出申请，免费办理", .assignment⟩
theorem rule_73df013f4bfe_9 (e : Evidence) :
    applyRule check_73df013f4bfe_9 e = result check_73df013f4bfe_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_73df013f4bfe_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_73df013f4bfe_9.response = .yes :=
  triggered_iff check_73df013f4bfe_9 e
example : tests check_73df013f4bfe_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第十五条（节选）　运输机场外的供水、供电、供气、通信、道路等基础设施由运输机场所在地县级以上人民政府统一规划、统筹建设，并保障机场内外用水、用电、用气、通信、道路等基础设施的衔接。
事项与原文指定办理方
-/
def check_a87929740bc3_15 : Rule :=
  ⟨"运输机场外的供水、供电、供气、通信、道路等基础设施", "由运输机场所在地县级以上人民政府统一规划、统筹建设，并保障机场内外用水、用电、用气、通信、道路等基础设施的衔接", .assignment⟩
theorem rule_a87929740bc3_15 (e : Evidence) :
    applyRule check_a87929740bc3_15 e = result check_a87929740bc3_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a87929740bc3_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a87929740bc3_15.response = .yes :=
  triggered_iff check_a87929740bc3_15 e
example : tests check_a87929740bc3_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第五十二条（节选）　违反本条例第三十九条、第四十四条规定，由机场管理机构予以制止，并通知机场所在地县级以上人民政府公安、自然资源、生态环境、住房城乡建设等有关部门按照相关法律、法规规定予以处罚。
事项与原文指定办理方
-/
def check_a87929740bc3_52 : Rule :=
  ⟨"违反本条例第三十九条、第四十四条规定，", "由机场管理机构予以制止，并通知机场所在地县级以上人民政府公安、自然资源、生态环境、住房城乡建设等有关部门按照相关法律、法规规定予以处罚", .assignment⟩
theorem rule_a87929740bc3_52 (e : Evidence) :
    applyRule check_a87929740bc3_52 e = result check_a87929740bc3_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a87929740bc3_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a87929740bc3_52.response = .yes :=
  triggered_iff check_a87929740bc3_52 e
example : tests check_a87929740bc3_52 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffadc140e9
原文节选
第二十二条（节选）　公安部门、国家安全部门和司法行政部门的编制实行单列管理，由省机构编制工作部门在国家下达的专项编制数额内，实行总量控制。
事项与原文指定办理方
-/
def check_889904a46535_22 : Rule :=
  ⟨"公安部门、国家安全部门和司法行政部门的编制实行单列管理，", "由省机构编制工作部门在国家下达的专项编制数额内，实行总量控制", .assignment⟩
theorem rule_889904a46535_22 (e : Evidence) :
    applyRule check_889904a46535_22 e = result check_889904a46535_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_889904a46535_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_889904a46535_22.response = .yes :=
  triggered_iff check_889904a46535_22 e
example : tests check_889904a46535_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文节选
第二十一条（节选）　应急响应的调整和解除，由原决定机关决定并宣布。
事项与原文指定办理方
-/
def check_58cc30052bb3_21 : Rule :=
  ⟨"应急响应的调整和解除，", "由原决定机关决定并宣布", .assignment⟩
theorem rule_58cc30052bb3_21 (e : Evidence) :
    applyRule check_58cc30052bb3_21 e = result check_58cc30052bb3_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_58cc30052bb3_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_58cc30052bb3_21.response = .yes :=
  triggered_iff check_58cc30052bb3_21 e
example : tests check_58cc30052bb3_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
