import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第三十四条（节选）　乡镇人民代表大会代表由选民直接选举产生。
事项与原文指定办理方
-/
def check_3a51a5bc3d4f_34 : Rule :=
  ⟨"乡镇人民代表大会代表", "由选民直接选举产生", .assignment⟩
theorem rule_3a51a5bc3d4f_34 (e : Evidence) :
    applyRule check_3a51a5bc3d4f_34 e = result check_3a51a5bc3d4f_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3a51a5bc3d4f_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3a51a5bc3d4f_34.response = .yes :=
  triggered_iff check_3a51a5bc3d4f_34 e
example : tests check_3a51a5bc3d4f_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第十三条（节选）　复核检验费用由企业承担。
事项与原文指定办理方
-/
def check_96f5d98f296a_13 : Rule :=
  ⟨"复核检验费用", "由企业承担", .assignment⟩
theorem rule_96f5d98f296a_13 (e : Evidence) :
    applyRule check_96f5d98f296a_13 e = result check_96f5d98f296a_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_96f5d98f296a_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_96f5d98f296a_13.response = .yes :=
  triggered_iff check_96f5d98f296a_13 e
example : tests check_96f5d98f296a_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第四十四条（节选）　重要公路桥梁和公路隧道的名录由省人民政府确定。
事项与原文指定办理方
-/
def check_d932bb9df816_44 : Rule :=
  ⟨"重要公路桥梁和公路隧道的名录", "由省人民政府确定", .assignment⟩
theorem rule_d932bb9df816_44 (e : Evidence) :
    applyRule check_d932bb9df816_44 e = result check_d932bb9df816_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d932bb9df816_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d932bb9df816_44.response = .yes :=
  triggered_iff check_d932bb9df816_44 e
example : tests check_d932bb9df816_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第五十八条（节选）　违反本条例规定，涉及违反社会治安、交通安全、质量技术监督、税务、价格、工商行政管理等法律法规的行为，由有关行政主管部门依法处理。
事项与原文指定办理方
-/
def check_10a1aa0ae19d_58 : Rule :=
  ⟨"违反本条例规定，涉及违反社会治安、交通安全、质量技术监督、税务、价格、工商行政管理等法律法规的行为，", "由有关行政主管部门依法处理", .assignment⟩
theorem rule_10a1aa0ae19d_58 (e : Evidence) :
    applyRule check_10a1aa0ae19d_58 e = result check_10a1aa0ae19d_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_10a1aa0ae19d_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_10a1aa0ae19d_58.response = .yes :=
  triggered_iff check_10a1aa0ae19d_58 e
example : tests check_10a1aa0ae19d_58 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第八条（节选）　直接从事危险废物、生活垃圾收集、清运、处置的人员，由用人单位对其进行岗位职业培训，配备必要的劳动保护条件，定期组织职业健康体检，保障从业人员健康和安全。
事项与原文指定办理方
-/
def check_6f3bf14badb0_8 : Rule :=
  ⟨"直接从事危险废物、生活垃圾收集、清运、处置的人员，", "由用人单位对其进行岗位职业培训，配备必要的劳动保护条件，定期组织职业健康体检，保障从业人员健康和安全", .assignment⟩
theorem rule_6f3bf14badb0_8 (e : Evidence) :
    applyRule check_6f3bf14badb0_8 e = result check_6f3bf14badb0_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6f3bf14badb0_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6f3bf14badb0_8.response = .yes :=
  triggered_iff check_6f3bf14badb0_8 e
example : tests check_6f3bf14badb0_8 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第三十九条（节选）　依照本办法规定应收取的土地使用权出让金，统一由市、县人民政府土地管理部门收缴，全部上交财政，主要用于城市建设和土地开发。
事项与原文指定办理方
-/
def check_550fe6edd2e0_39 : Rule :=
  ⟨"依照本办法规定应收取的土地使用权出让金，统一", "由市、县人民政府土地管理部门收缴，全部上交财政，主要用于城市建设和土地开发", .assignment⟩
theorem rule_550fe6edd2e0_39 (e : Evidence) :
    applyRule check_550fe6edd2e0_39 e = result check_550fe6edd2e0_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_550fe6edd2e0_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_550fe6edd2e0_39.response = .yes :=
  triggered_iff check_550fe6edd2e0_39 e
example : tests check_550fe6edd2e0_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第二十七条（节选）　公共消防用水设施由公安消防机构监督和使用；
事项与原文指定办理方
-/
def check_d676c5667999_27 : Rule :=
  ⟨"公共消防用水设施", "由公安消防机构监督和使用", .assignment⟩
theorem rule_d676c5667999_27 (e : Evidence) :
    applyRule check_d676c5667999_27 e = result check_d676c5667999_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d676c5667999_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d676c5667999_27.response = .yes :=
  triggered_iff check_d676c5667999_27 e
example : tests check_d676c5667999_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第十二条（节选）　畜禽标识由省农业农村行政主管部门负责统一组织，免费供应。
事项与原文指定办理方
-/
def check_ea4629deffd2_12 : Rule :=
  ⟨"畜禽标识", "由省农业农村行政主管部门负责统一组织，免费供应", .assignment⟩
theorem rule_ea4629deffd2_12 (e : Evidence) :
    applyRule check_ea4629deffd2_12 e = result check_ea4629deffd2_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ea4629deffd2_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ea4629deffd2_12.response = .yes :=
  triggered_iff check_ea4629deffd2_12 e
example : tests check_ea4629deffd2_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第六十五条（节选）　本办法规定的行政处罚，由有关行政监督部门实施。
事项与原文指定办理方
-/
def check_cea0dbc5abea_65 : Rule :=
  ⟨"本办法规定的行政处罚，", "由有关行政监督部门实施", .assignment⟩
theorem rule_cea0dbc5abea_65 (e : Evidence) :
    applyRule check_cea0dbc5abea_65 e = result check_cea0dbc5abea_65.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cea0dbc5abea_65.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cea0dbc5abea_65.response = .yes :=
  triggered_iff check_cea0dbc5abea_65 e
example : tests check_cea0dbc5abea_65 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第三十条（节选）　母婴保健医学技术鉴定收费标准，由省价格主管部门会同省卫生健康主管部门制定。
事项与原文指定办理方
-/
def check_9bcc500c60e1_30 : Rule :=
  ⟨"母婴保健医学技术鉴定收费标准，", "由省价格主管部门会同省卫生健康主管部门制定", .assignment⟩
theorem rule_9bcc500c60e1_30 (e : Evidence) :
    applyRule check_9bcc500c60e1_30 e = result check_9bcc500c60e1_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9bcc500c60e1_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9bcc500c60e1_30.response = .yes :=
  triggered_iff check_9bcc500c60e1_30 e
example : tests check_9bcc500c60e1_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文节选
第十五条（节选）　具体办法由省人民政府制定。
事项与原文指定办理方
-/
def check_94e5dbdee1f6_15 : Rule :=
  ⟨"具体办法", "由省人民政府制定", .assignment⟩
theorem rule_94e5dbdee1f6_15 (e : Evidence) :
    applyRule check_94e5dbdee1f6_15 e = result check_94e5dbdee1f6_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_94e5dbdee1f6_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_94e5dbdee1f6_15.response = .yes :=
  triggered_iff check_94e5dbdee1f6_15 e
example : tests check_94e5dbdee1f6_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第二十七条（节选）　对已建成的壅水、阻水严重的桥梁、引道、管道、码头和不符合防洪安全要求的涵洞、水闸等建筑物，按照河道管理权限，由水行政主管部门根据国家规定的防洪标准提出处理意见，报同级人民政府批准，责成原建设单位限期改建或者拆除。
事项与原文指定办理方
-/
def check_5ad3c0fecc48_27 : Rule :=
  ⟨"对已建成的壅水、阻水严重的桥梁、引道、管道、码头和不符合防洪安全要求的涵洞、水闸等建筑物，按照河道管理权限，", "由水行政主管部门根据国家规定的防洪标准提出处理意见，报同级人民政府批准，责成原建设单位限期改建或者拆除", .assignment⟩
theorem rule_5ad3c0fecc48_27 (e : Evidence) :
    applyRule check_5ad3c0fecc48_27 e = result check_5ad3c0fecc48_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5ad3c0fecc48_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5ad3c0fecc48_27.response = .yes :=
  triggered_iff check_5ad3c0fecc48_27 e
example : tests check_5ad3c0fecc48_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第七十三条（节选）　单位专职消防队、志愿消防队、微型消防站和其他社会救援组织在消防救援部门统一调度下参与非本单位或者责任区域以外的火灾扑救及相关应急救援工作，所产生的燃料、灭火剂、器材装备等损耗由灾害事故发生地县级人民政府给予补偿。
事项与原文指定办理方
-/
def check_a983eb2c3aed_73 : Rule :=
  ⟨"单位专职消防队、志愿消防队、微型消防站和其他社会救援组织在消防救援部门统一调度下参与非本单位或者责任区域以外的火灾扑救及相关应急救援工作，所产生的燃料、灭火剂、器材装备等损耗", "由灾害事故发生地县级人民政府给予补偿", .assignment⟩
theorem rule_a983eb2c3aed_73 (e : Evidence) :
    applyRule check_a983eb2c3aed_73 e = result check_a983eb2c3aed_73.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a983eb2c3aed_73.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a983eb2c3aed_73.response = .yes :=
  triggered_iff check_a983eb2c3aed_73 e
example : tests check_a983eb2c3aed_73 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第十七条（节选）　已投入使用、尚未划分物业服务区域或者已划分的区域确需调整的，依照本条例第三十八条规定程序形成共同意见后，由县（市、区）住房和城乡建设主管部门会同街道办事处或者乡（镇）人民政府，依照本条例第十五条规定的划分标准，确定物业服务区域并公示。
事项与原文指定办理方
-/
def check_8fbd45f5ed53_17 : Rule :=
  ⟨"已投入使用、尚未划分物业服务区域或者已划分的区域确需调整的，依照本条例第三十八条规定程序形成共同意见后，", "由县（市、区）住房和城乡建设主管部门会同街道办事处或者乡（镇）人民政府，依照本条例第十五条规定的划分标准，确定物业服务区域并公示", .assignment⟩
theorem rule_8fbd45f5ed53_17 (e : Evidence) :
    applyRule check_8fbd45f5ed53_17 e = result check_8fbd45f5ed53_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8fbd45f5ed53_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8fbd45f5ed53_17.response = .yes :=
  triggered_iff check_8fbd45f5ed53_17 e
example : tests check_8fbd45f5ed53_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第六条（节选）　社会治安综合治理工作由各级人民政府统一组织实施，实行领导负责制，建立目标管理责任制。
事项与原文指定办理方
-/
def check_ef23a25d815c_6 : Rule :=
  ⟨"社会治安综合治理工作", "由各级人民政府统一组织实施，实行领导负责制，建立目标管理责任制", .assignment⟩
theorem rule_ef23a25d815c_6 (e : Evidence) :
    applyRule check_ef23a25d815c_6 e = result check_ef23a25d815c_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ef23a25d815c_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ef23a25d815c_6.response = .yes :=
  triggered_iff check_ef23a25d815c_6 e
example : tests check_ef23a25d815c_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
