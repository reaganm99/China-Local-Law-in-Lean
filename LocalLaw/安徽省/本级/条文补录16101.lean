import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第四十五条（节选）　违反本条例第二十三条第三款规定，拒绝提供或者隐瞒、转移、销毁与案件有关的资料，或者隐藏、转移、变卖、毁损登记保存的物品的，由管理专利的工作部门依法处理；
分句明示条件·完整前件与指定办理分支
-/
def check_f5980266d9bc_45 : Rule :=
  ⟨"违反本条例第二十三条第三款规定，拒绝提供或者隐瞒、转移、销毁与案件有关的资料，或者隐藏、转移、变卖、毁损登记保存的物品的", "由管理专利的工作部门依法处理", .assignment⟩
theorem rule_f5980266d9bc_45 (e : Evidence) :
    applyRule check_f5980266d9bc_45 e = result check_f5980266d9bc_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f5980266d9bc_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f5980266d9bc_45.response = .yes :=
  triggered_iff check_f5980266d9bc_45 e
example : tests check_f5980266d9bc_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第六十六条（节选）　违反本条例规定，生产或者销售假、劣中药的，由药品监督管理等有关部门依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_bf5cddcf6d71_66 : Rule :=
  ⟨"违反本条例规定，生产或者销售假、劣中药的", "由药品监督管理等有关部门依法处理", .assignment⟩
theorem rule_bf5cddcf6d71_66 (e : Evidence) :
    applyRule check_bf5cddcf6d71_66 e = result check_bf5cddcf6d71_66.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bf5cddcf6d71_66.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bf5cddcf6d71_66.response = .yes :=
  triggered_iff check_bf5cddcf6d71_66 e
example : tests check_bf5cddcf6d71_66 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第四十七条（节选）　企业违反本条例第二十八条第二款、第三十九条第二款规定，因职工代表、职工董事、职工监事履行职责，扣发、降低其工资、福利，调动其工作岗位、免除职务、降低职级，或者解除其劳动合同的，依照《安徽省集体合同条例》第四十八条的规定处理。
分句明示条件·完整前件与适用依据分支
-/
def check_a57eea822575_47 : Rule :=
  ⟨"企业违反本条例第二十八条第二款、第三十九条第二款规定，因职工代表、职工董事、职工监事履行职责，扣发、降低其工资、福利，调动其工作岗位、免除职务、降低职级，或者解除其劳动合同的", "依照《安徽省集体合同条例》第四十八条的规定处理", .referral⟩
theorem rule_a57eea822575_47 (e : Evidence) :
    applyRule check_a57eea822575_47 e = result check_a57eea822575_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a57eea822575_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a57eea822575_47.response = .yes :=
  triggered_iff check_a57eea822575_47 e
example : tests check_a57eea822575_47 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce03450e06
原文节选
第十条（节选）　检察机关或监察机关查实举报人确因举报遭受打击报复的，应依法纠正举报人所受的错误处理，对实施打击报复行为者，依照有关规定给予行政处分；
分句明示条件·完整前件与应办分支
-/
def check_16e73e429b23_10 : Rule :=
  ⟨"检察机关或监察机关查实举报人确因举报遭受打击报复的", "应依法纠正举报人所受的错误处理，对实施打击报复行为者，依照有关规定给予行政处分", .duty⟩
theorem rule_16e73e429b23_10 (e : Evidence) :
    applyRule check_16e73e429b23_10 e = result check_16e73e429b23_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16e73e429b23_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16e73e429b23_10.response = .yes :=
  triggered_iff check_16e73e429b23_10 e
example : tests check_16e73e429b23_10 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce03450e06
原文节选
第十二条（节选）　有关单位或主管部门纵容、包庇被举报人打击报复举报人的，由监察机关或上级主管部门追究直接责任人和主要负责人的责任；
分句明示条件·完整前件与指定办理分支
-/
def check_16e73e429b23_12 : Rule :=
  ⟨"有关单位或主管部门纵容、包庇被举报人打击报复举报人的", "由监察机关或上级主管部门追究直接责任人和主要负责人的责任", .assignment⟩
theorem rule_16e73e429b23_12 (e : Evidence) :
    applyRule check_16e73e429b23_12 e = result check_16e73e429b23_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16e73e429b23_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16e73e429b23_12.response = .yes :=
  triggered_iff check_16e73e429b23_12 e
example : tests check_16e73e429b23_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第六条（节选）　公安机关面向优秀辅警招录人民警察的，按照国家有关规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_ef64308d471f_6 : Rule :=
  ⟨"公安机关面向优秀辅警招录人民警察的", "按照国家有关规定执行", .referral⟩
theorem rule_ef64308d471f_6 (e : Evidence) :
    applyRule check_ef64308d471f_6 e = result check_ef64308d471f_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ef64308d471f_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ef64308d471f_6.response = .yes :=
  triggered_iff check_ef64308d471f_6 e
example : tests check_ef64308d471f_6 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第三十七条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议，或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_4d620c48defe_37 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可以依法申请行政复议，或者提起行政诉讼", .option⟩
theorem rule_4d620c48defe_37 (e : Evidence) :
    applyRule check_4d620c48defe_37 e = result check_4d620c48defe_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4d620c48defe_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4d620c48defe_37.response = .yes :=
  triggered_iff check_4d620c48defe_37 e
example : tests check_4d620c48defe_37 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第四十四条（节选）　当事人对行政处罚决定不服的，可依法申请复议或者提起诉讼。
分句明示条件·完整前件与可选分支
-/
def check_9dac0ab1fb2e_44 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请复议或者提起诉讼", .option⟩
theorem rule_9dac0ab1fb2e_44 (e : Evidence) :
    applyRule check_9dac0ab1fb2e_44 e = result check_9dac0ab1fb2e_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9dac0ab1fb2e_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9dac0ab1fb2e_44.response = .yes :=
  triggered_iff check_9dac0ab1fb2e_44 e
example : tests check_9dac0ab1fb2e_44 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第十条（节选）　申请从事的司法鉴定业务涉及相关行业特殊资质要求的，申请人还应当具备相应的资质。
分句明示条件·完整前件与应办分支
-/
def check_f750bbe7913a_10 : Rule :=
  ⟨"申请从事的司法鉴定业务涉及相关行业特殊资质要求的", "申请人还应当具备相应的资质", .duty⟩
theorem rule_f750bbe7913a_10 (e : Evidence) :
    applyRule check_f750bbe7913a_10 e = result check_f750bbe7913a_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f750bbe7913a_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f750bbe7913a_10.response = .yes :=
  triggered_iff check_f750bbe7913a_10 e
example : tests check_f750bbe7913a_10 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第十一条（节选）　法人或者其他组织申请设立司法鉴定机构，法定代表人或者负责人因故意犯罪或者职务过失犯罪受过刑事处罚、受过开除公职处分或者被撤销鉴定人登记的，司法行政部门不予受理、登记。
分句明示条件·完整前件与排除分支
-/
def check_f750bbe7913a_11 : Rule :=
  ⟨"法人或者其他组织申请设立司法鉴定机构，法定代表人或者负责人因故意犯罪或者职务过失犯罪受过刑事处罚、受过开除公职处分或者被撤销鉴定人登记的", "司法行政部门不予受理、登记", .exclusion⟩
theorem rule_f750bbe7913a_11 (e : Evidence) :
    applyRule check_f750bbe7913a_11 e = result check_f750bbe7913a_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f750bbe7913a_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f750bbe7913a_11.response = .yes :=
  triggered_iff check_f750bbe7913a_11 e
example : tests check_f750bbe7913a_11 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第四十五条（节选）　常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以组织关于特定问题的调查委员会。
分句明示条件·完整前件与可选分支
-/
def check_4c700194e7f5_45 : Rule :=
  ⟨"常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的", "可以组织关于特定问题的调查委员会", .option⟩
theorem rule_4c700194e7f5_45 (e : Evidence) :
    applyRule check_4c700194e7f5_45 e = result check_4c700194e7f5_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4c700194e7f5_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4c700194e7f5_45.response = .yes :=
  triggered_iff check_4c700194e7f5_45 e
example : tests check_4c700194e7f5_45 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第三十一条（节选）　经审查，备案审查工作机构、相关专门委员会或者常务委员会工作机构认为规范性文件有本章第二节所列情形之一的，可以采取召开座谈会、情况通报会等方式与制定机关交换意见，或者采取书面形式向制定机关询问有关情况。
分句明示条件·完整前件与可选分支
-/
def check_b59bc37483d7_31 : Rule :=
  ⟨"经审查，备案审查工作机构、相关专门委员会或者常务委员会工作机构认为规范性文件有本章第二节所列情形之一的", "可以采取召开座谈会、情况通报会等方式与制定机关交换意见，或者采取书面形式向制定机关询问有关情况", .option⟩
theorem rule_b59bc37483d7_31 (e : Evidence) :
    applyRule check_b59bc37483d7_31 e = result check_b59bc37483d7_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b59bc37483d7_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b59bc37483d7_31.response = .yes :=
  triggered_iff check_b59bc37483d7_31 e
example : tests check_b59bc37483d7_31 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第三十六条（节选）　经审查，认为规范性文件不存在本条例第三章第二节规定的情形，但存在其他倾向性问题或者可能造成理解歧义、执行不当等问题的，备案审查工作机构可以提醒制定机关在实施和修改规范性文件时予以注意。
分句明示条件·完整前件与可选分支
-/
def check_b59bc37483d7_36 : Rule :=
  ⟨"经审查，认为规范性文件不存在本条例第三章第二节规定的情形，但存在其他倾向性问题或者可能造成理解歧义、执行不当等问题的", "备案审查工作机构可以提醒制定机关在实施和修改规范性文件时予以注意", .option⟩
theorem rule_b59bc37483d7_36 (e : Evidence) :
    applyRule check_b59bc37483d7_36 e = result check_b59bc37483d7_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b59bc37483d7_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b59bc37483d7_36.response = .yes :=
  triggered_iff check_b59bc37483d7_36 e
example : tests check_b59bc37483d7_36 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第三条（节选）　本条例施行前，土地权属争议已经当事人协商解决，或经人民政府、司法机关调处裁决生效的，不再重新处理。
分句明示条件·完整前件与排除分支
-/
def check_a790cf29f769_3 : Rule :=
  ⟨"本条例施行前，土地权属争议已经当事人协商解决，或经人民政府、司法机关调处裁决生效的", "不再重新处理", .exclusion⟩
theorem rule_a790cf29f769_3 (e : Evidence) :
    applyRule check_a790cf29f769_3 e = result check_a790cf29f769_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a790cf29f769_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a790cf29f769_3.response = .yes :=
  triggered_iff check_a790cf29f769_3 e
example : tests check_a790cf29f769_3 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0d970d725b0
原文节选
第十九条（节选）　地下水禁止开采区、限制开采区划定后，确需调整的，应当按照原划定程序进行调整。
分句明示条件·完整前件与应办分支
-/
def check_49950c55d872_19 : Rule :=
  ⟨"地下水禁止开采区、限制开采区划定后，确需调整的", "应当按照原划定程序进行调整", .duty⟩
theorem rule_49950c55d872_19 (e : Evidence) :
    applyRule check_49950c55d872_19 e = result check_49950c55d872_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_49950c55d872_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_49950c55d872_19.response = .yes :=
  triggered_iff check_49950c55d872_19 e
example : tests check_49950c55d872_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文节选
第二十七条（节选）　违反本条例规定，未经批准或者采取欺骗手段骗取批准，非法占用基本农田的，依照《中华人民共和国土地管理法》和《中华人民共和国土地管理法实施条例》的有关规定，从重给予处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_65c0a827f5db_27 : Rule :=
  ⟨"违反本条例规定，未经批准或者采取欺骗手段骗取批准，非法占用基本农田的", "依照《中华人民共和国土地管理法》和《中华人民共和国土地管理法实施条例》的有关规定，从重给予处罚", .referral⟩
theorem rule_65c0a827f5db_27 (e : Evidence) :
    applyRule check_65c0a827f5db_27 e = result check_65c0a827f5db_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_65c0a827f5db_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_65c0a827f5db_27.response = .yes :=
  triggered_iff check_65c0a827f5db_27 e
example : tests check_65c0a827f5db_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第二条（节选）　有关法律、行政法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_685a58746ce8_2 : Rule :=
  ⟨"有关法律、行政法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全另有规定的", "适用其规定", .referral⟩
theorem rule_685a58746ce8_2 (e : Evidence) :
    applyRule check_685a58746ce8_2 e = result check_685a58746ce8_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_685a58746ce8_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_685a58746ce8_2.response = .yes :=
  triggered_iff check_685a58746ce8_2 e
example : tests check_685a58746ce8_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第五十七条（节选）　在宗教院校以外的学校及其他教育机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所的，由其审批机关或者其他有关部门责令限期改正并予以警告；
分句明示条件·完整前件与指定办理分支
-/
def check_761811f510b9_57 : Rule :=
  ⟨"在宗教院校以外的学校及其他教育机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所的", "由其审批机关或者其他有关部门责令限期改正并予以警告", .assignment⟩
theorem rule_761811f510b9_57 (e : Evidence) :
    applyRule check_761811f510b9_57 e = result check_761811f510b9_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_761811f510b9_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_761811f510b9_57.response = .yes :=
  triggered_iff check_761811f510b9_57 e
example : tests check_761811f510b9_57 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第二十三条（节选）　登记失业人员、残疾人、复员转业军人、高校毕业生和其他符合国家规定条件的人员，创办企业、从事个体经营、组织起来就业的，按照国家和省有关规定享受税收优惠、免收行政事业性收费。
分句明示条件·完整前件与适用依据分支
-/
def check_f70dffa541a2_23 : Rule :=
  ⟨"登记失业人员、残疾人、复员转业军人、高校毕业生和其他符合国家规定条件的人员，创办企业、从事个体经营、组织起来就业的", "按照国家和省有关规定享受税收优惠、免收行政事业性收费", .referral⟩
theorem rule_f70dffa541a2_23 (e : Evidence) :
    applyRule check_f70dffa541a2_23 e = result check_f70dffa541a2_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f70dffa541a2_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f70dffa541a2_23.response = .yes :=
  triggered_iff check_f70dffa541a2_23 e
example : tests check_f70dffa541a2_23 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第四十六条（节选）　违反本办法，侵占、挪用、私分或者任意调拨工会财产、经费，以及将工会财产、经费作为所在单位的财产、经费予以冻结、查封、扣押和清偿债务的，工会有权向政府有关部门及司法机关提出限期纠正的建议；
分句明示条件·完整前件与行权分支
-/
def check_62a0a78be093_46 : Rule :=
  ⟨"违反本办法，侵占、挪用、私分或者任意调拨工会财产、经费，以及将工会财产、经费作为所在单位的财产、经费予以冻结、查封、扣押和清偿债务的", "工会有权向政府有关部门及司法机关提出限期纠正的建议", .right⟩
theorem rule_62a0a78be093_46 (e : Evidence) :
    applyRule check_62a0a78be093_46 e = result check_62a0a78be093_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_62a0a78be093_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_62a0a78be093_46.response = .yes :=
  triggered_iff check_62a0a78be093_46 e
example : tests check_62a0a78be093_46 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第二十八条（节选）　国家机关、社会团体和企业事业单位的归侨、侨眷职工经批准出境探亲的，可按国家有关规定报销境内路费，享受假期工资待遇。
分句明示条件·完整前件与可选分支
-/
def check_e5efa481b26e_28 : Rule :=
  ⟨"国家机关、社会团体和企业事业单位的归侨、侨眷职工经批准出境探亲的", "可按国家有关规定报销境内路费，享受假期工资待遇", .option⟩
theorem rule_e5efa481b26e_28 (e : Evidence) :
    applyRule check_e5efa481b26e_28 e = result check_e5efa481b26e_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e5efa481b26e_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e5efa481b26e_28.response = .yes :=
  triggered_iff check_e5efa481b26e_28 e
example : tests check_e5efa481b26e_28 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文节选
第三十五条（节选）　自然人、法人或者其他组织假借慈善名义或者假冒慈善组织骗取财产，或者个人虚构求助信息骗取财产的，由公安机关依法查处。
分句明示条件·完整前件与指定办理分支
-/
def check_60c3ae8f77e9_35 : Rule :=
  ⟨"自然人、法人或者其他组织假借慈善名义或者假冒慈善组织骗取财产，或者个人虚构求助信息骗取财产的", "由公安机关依法查处", .assignment⟩
theorem rule_60c3ae8f77e9_35 (e : Evidence) :
    applyRule check_60c3ae8f77e9_35 e = result check_60c3ae8f77e9_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_60c3ae8f77e9_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_60c3ae8f77e9_35.response = .yes :=
  triggered_iff check_60c3ae8f77e9_35 e
example : tests check_60c3ae8f77e9_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文节选
第十七条（节选）　所有人或者使用人具备修缮能力但拒不依法履行修缮义务的，县级以上人民政府文物行政部门可以给予抢救修缮，所需费用由所有人或者使用人承担。
分句明示条件·完整前件与可选分支
-/
def check_13b2d9a92c3e_17 : Rule :=
  ⟨"所有人或者使用人具备修缮能力但拒不依法履行修缮义务的", "县级以上人民政府文物行政部门可以给予抢救修缮，所需费用由所有人或者使用人承担", .option⟩
theorem rule_13b2d9a92c3e_17 (e : Evidence) :
    applyRule check_13b2d9a92c3e_17 e = result check_13b2d9a92c3e_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_13b2d9a92c3e_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_13b2d9a92c3e_17.response = .yes :=
  triggered_iff check_13b2d9a92c3e_17 e
example : tests check_13b2d9a92c3e_17 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fc20126210
原文节选
第十条（节选）　因特殊需要改变森林生态、湿地生态、陆生野生动物自然保护区以及国有林场、苗圃等林业单位的隶属关系或者变更其经营林地面积的，应当经省人民政府林业行政主管部门审核同意后，按有关规定办理。
分句明示条件·完整前件与应办分支
-/
def check_772ad1cc7705_10 : Rule :=
  ⟨"因特殊需要改变森林生态、湿地生态、陆生野生动物自然保护区以及国有林场、苗圃等林业单位的隶属关系或者变更其经营林地面积的", "应当经省人民政府林业行政主管部门审核同意后，按有关规定办理", .duty⟩
theorem rule_772ad1cc7705_10 (e : Evidence) :
    applyRule check_772ad1cc7705_10 e = result check_772ad1cc7705_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_772ad1cc7705_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_772ad1cc7705_10.response = .yes :=
  triggered_iff check_772ad1cc7705_10 e
example : tests check_772ad1cc7705_10 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文节选
第二十九条（节选）　从事母婴保健工作的机构和人员在工作中造成母婴伤亡构成医疗事故的，按国家有关规定处理。
分句明示条件·完整前件与适用依据分支
-/
def check_69b69d4a2061_29 : Rule :=
  ⟨"从事母婴保健工作的机构和人员在工作中造成母婴伤亡构成医疗事故的", "按国家有关规定处理", .referral⟩
theorem rule_69b69d4a2061_29 (e : Evidence) :
    applyRule check_69b69d4a2061_29 e = result check_69b69d4a2061_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_69b69d4a2061_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_69b69d4a2061_29.response = .yes :=
  triggered_iff check_69b69d4a2061_29 e
example : tests check_69b69d4a2061_29 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文节选
第三十条（节选）　侮辱、威胁、殴打母婴保健行政执法人员，阻碍其执行公务的，由公安机关依照《中华人民共和国治安管理处罚法》予以处罚；
分句明示条件·完整前件与指定办理分支
-/
def check_69b69d4a2061_30 : Rule :=
  ⟨"侮辱、威胁、殴打母婴保健行政执法人员，阻碍其执行公务的", "由公安机关依照《中华人民共和国治安管理处罚法》予以处罚", .assignment⟩
theorem rule_69b69d4a2061_30 (e : Evidence) :
    applyRule check_69b69d4a2061_30 e = result check_69b69d4a2061_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_69b69d4a2061_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_69b69d4a2061_30.response = .yes :=
  triggered_iff check_69b69d4a2061_30 e
example : tests check_69b69d4a2061_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第五十二条（节选）　机动车之间发生交通事故的，由机动车各方所投保的保险公司在第三者责任强制保险责任限额内赔偿损失；
分句明示条件·完整前件与指定办理分支
-/
def check_aef7a980b8d3_52 : Rule :=
  ⟨"机动车之间发生交通事故的", "由机动车各方所投保的保险公司在第三者责任强制保险责任限额内赔偿损失", .assignment⟩
theorem rule_aef7a980b8d3_52 (e : Evidence) :
    applyRule check_aef7a980b8d3_52 e = result check_aef7a980b8d3_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aef7a980b8d3_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aef7a980b8d3_52.response = .yes :=
  triggered_iff check_aef7a980b8d3_52 e
example : tests check_aef7a980b8d3_52 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第五十三条（节选）　机动车与非机动车驾驶人、行人之间发生交通事故的，由机动车一方所投保的保险公司在第三者责任强制保险责任限额内赔偿损失；
分句明示条件·完整前件与指定办理分支
-/
def check_aef7a980b8d3_53 : Rule :=
  ⟨"机动车与非机动车驾驶人、行人之间发生交通事故的", "由机动车一方所投保的保险公司在第三者责任强制保险责任限额内赔偿损失", .assignment⟩
theorem rule_aef7a980b8d3_53 (e : Evidence) :
    applyRule check_aef7a980b8d3_53 e = result check_aef7a980b8d3_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aef7a980b8d3_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aef7a980b8d3_53.response = .yes :=
  triggered_iff check_aef7a980b8d3_53 e
example : tests check_aef7a980b8d3_53 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第六十八条（节选）　伪造、变造或者使用伪造、变造的机动车登记证书、号牌、行驶证、驾驶证的，由公安机关交通管理部门予以收缴，扣留该机动车，处十五日以下拘留，并处五千元罚款；
分句明示条件·完整前件与指定办理分支
-/
def check_aef7a980b8d3_68 : Rule :=
  ⟨"伪造、变造或者使用伪造、变造的机动车登记证书、号牌、行驶证、驾驶证的", "由公安机关交通管理部门予以收缴，扣留该机动车，处十五日以下拘留，并处五千元罚款", .assignment⟩
theorem rule_aef7a980b8d3_68 (e : Evidence) :
    applyRule check_aef7a980b8d3_68 e = result check_aef7a980b8d3_68.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aef7a980b8d3_68.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aef7a980b8d3_68.response = .yes :=
  triggered_iff check_aef7a980b8d3_68 e
example : tests check_aef7a980b8d3_68 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第六十九条（节选）　饮酒后驾驶营运机动车的，处十五日拘留，并处五千元罚款，吊销机动车驾驶证，五年内不得取得机动车驾驶证。
分句明示条件·完整前件与禁止分支
-/
def check_aef7a980b8d3_69 : Rule :=
  ⟨"饮酒后驾驶营运机动车的", "处十五日拘留，并处五千元罚款，吊销机动车驾驶证，五年内不得取得机动车驾驶证", .ban⟩
theorem rule_aef7a980b8d3_69 (e : Evidence) :
    applyRule check_aef7a980b8d3_69 e = result check_aef7a980b8d3_69.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aef7a980b8d3_69.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aef7a980b8d3_69.response = .yes :=
  triggered_iff check_aef7a980b8d3_69 e
example : tests check_aef7a980b8d3_69 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第八十二条（节选）　无机动车驾驶证的人驾驶机动车发生交通事故逃逸，构成犯罪的，终生不得取得机动车驾驶证。
分句明示条件·完整前件与禁止分支
-/
def check_aef7a980b8d3_82 : Rule :=
  ⟨"无机动车驾驶证的人驾驶机动车发生交通事故逃逸，构成犯罪的", "终生不得取得机动车驾驶证", .ban⟩
theorem rule_aef7a980b8d3_82 (e : Evidence) :
    applyRule check_aef7a980b8d3_82 e = result check_aef7a980b8d3_82.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aef7a980b8d3_82.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aef7a980b8d3_82.response = .yes :=
  triggered_iff check_aef7a980b8d3_82 e
example : tests check_aef7a980b8d3_82 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第四十四条（节选）　父母或者其他监护人不履行或者不适当履行家庭教育义务的，其所在单位、未成年人就读学校（幼儿园）、妇女联合会以及居民委员会、村民委员会等相关单位和组织应当予以劝诫、制止、批评教育；
分句明示条件·完整前件与应办分支
-/
def check_129b2d25c469_44 : Rule :=
  ⟨"父母或者其他监护人不履行或者不适当履行家庭教育义务的", "其所在单位、未成年人就读学校（幼儿园）、妇女联合会以及居民委员会、村民委员会等相关单位和组织应当予以劝诫、制止、批评教育", .duty⟩
theorem rule_129b2d25c469_44 (e : Evidence) :
    applyRule check_129b2d25c469_44 e = result check_129b2d25c469_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_129b2d25c469_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_129b2d25c469_44.response = .yes :=
  triggered_iff check_129b2d25c469_44 e
example : tests check_129b2d25c469_44 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文节选
第三十条（节选）　对依法履行职责的工会劳动法律监督员进行侮辱、诽谤或者进行人身伤害，尚未构成犯罪的，由公安机关依照《中华人民共和国治安管理处罚法》的规定进行处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_eb2a0b9854ef_30 : Rule :=
  ⟨"对依法履行职责的工会劳动法律监督员进行侮辱、诽谤或者进行人身伤害，尚未构成犯罪的", "由公安机关依照《中华人民共和国治安管理处罚法》的规定进行处罚", .assignment⟩
theorem rule_eb2a0b9854ef_30 (e : Evidence) :
    applyRule check_eb2a0b9854ef_30 e = result check_eb2a0b9854ef_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb2a0b9854ef_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb2a0b9854ef_30.response = .yes :=
  triggered_iff check_eb2a0b9854ef_30 e
example : tests check_eb2a0b9854ef_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0d0d0a71e03
原文节选
第四十七条（节选）　在开发区建设和发展中因先行先试，或者进行尚无明确限制的探索性改革，为推动发展而出现过失，或者因政策界限不明确、政策调整未达到预期效果，符合免除相关责任或者作减轻、从轻责任处理的，按照有关规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_f9a55d8ca21e_47 : Rule :=
  ⟨"在开发区建设和发展中因先行先试，或者进行尚无明确限制的探索性改革，为推动发展而出现过失，或者因政策界限不明确、政策调整未达到预期效果，符合免除相关责任或者作减轻、从轻责任处理的", "按照有关规定执行", .referral⟩
theorem rule_f9a55d8ca21e_47 (e : Evidence) :
    applyRule check_f9a55d8ca21e_47 e = result check_f9a55d8ca21e_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f9a55d8ca21e_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f9a55d8ca21e_47.response = .yes :=
  triggered_iff check_f9a55d8ca21e_47 e
example : tests check_f9a55d8ca21e_47 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第二十三条（节选）　对政治条件有特别要求的，县级人民政府征兵办公室还应当组织走访调查；
分句明示条件·完整前件与应办分支
-/
def check_57076d6f3e8a_23 : Rule :=
  ⟨"对政治条件有特别要求的", "县级人民政府征兵办公室还应当组织走访调查", .duty⟩
theorem rule_57076d6f3e8a_23 (e : Evidence) :
    applyRule check_57076d6f3e8a_23 e = result check_57076d6f3e8a_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_57076d6f3e8a_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_57076d6f3e8a_23.response = .yes :=
  triggered_iff check_57076d6f3e8a_23 e
example : tests check_57076d6f3e8a_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b301d7a9e
原文节选
第二十五条（节选）　当事人对处罚决定不服的，可依法申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_ddacd40fa304_25 : Rule :=
  ⟨"当事人对处罚决定不服的", "可依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_ddacd40fa304_25 (e : Evidence) :
    applyRule check_ddacd40fa304_25 e = result check_ddacd40fa304_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ddacd40fa304_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ddacd40fa304_25.response = .yes :=
  triggered_iff check_ddacd40fa304_25 e
example : tests check_ddacd40fa304_25 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第五十三条（节选）　涉及广播电视的无线电管理，法律、法规另有规定的，依照其规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_679c8df46a00_53 : Rule :=
  ⟨"涉及广播电视的无线电管理，法律、法规另有规定的", "依照其规定执行", .referral⟩
theorem rule_679c8df46a00_53 (e : Evidence) :
    applyRule check_679c8df46a00_53 e = result check_679c8df46a00_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_679c8df46a00_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_679c8df46a00_53.response = .yes :=
  triggered_iff check_679c8df46a00_53 e
example : tests check_679c8df46a00_53 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第五十条（节选）　违反本条例第三十五条第二款规定，胁迫、诱骗、利用残疾儿童、少年乞讨或者组织残疾儿童、少年进行有害其身心健康的表演等营利性活动，未构成犯罪的，由公安机关依据《中华人民共和国治安管理处罚法》给予行政处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_37b92f9c4313_50 : Rule :=
  ⟨"违反本条例第三十五条第二款规定，胁迫、诱骗、利用残疾儿童、少年乞讨或者组织残疾儿童、少年进行有害其身心健康的表演等营利性活动，未构成犯罪的", "由公安机关依据《中华人民共和国治安管理处罚法》给予行政处罚", .assignment⟩
theorem rule_37b92f9c4313_50 (e : Evidence) :
    applyRule check_37b92f9c4313_50 e = result check_37b92f9c4313_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_37b92f9c4313_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_37b92f9c4313_50.response = .yes :=
  triggered_iff check_37b92f9c4313_50 e
example : tests check_37b92f9c4313_50 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
原文节选
第三十六条（节选）　违反本条例第二十九条规定，出版物、网络媒体、广播、影视、音乐、戏曲作品和其他作品有侵害少数民族风俗习惯、伤害民族感情内容，尚未构成犯罪的，由县级以上人民政府民族工作部门责令改正，并由有关部门依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_0c2e78fc951c_36 : Rule :=
  ⟨"违反本条例第二十九条规定，出版物、网络媒体、广播、影视、音乐、戏曲作品和其他作品有侵害少数民族风俗习惯、伤害民族感情内容，尚未构成犯罪的", "由县级以上人民政府民族工作部门责令改正，并由有关部门依法处理", .assignment⟩
theorem rule_0c2e78fc951c_36 (e : Evidence) :
    applyRule check_0c2e78fc951c_36 e = result check_0c2e78fc951c_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0c2e78fc951c_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0c2e78fc951c_36.response = .yes :=
  triggered_iff check_0c2e78fc951c_36 e
example : tests check_0c2e78fc951c_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文节选
第三十一条（节选）　公安机关对快递业的治安管理，法律、行政法规有规定的，依照其规定；
分句明示条件·完整前件与适用依据分支
-/
def check_87282fd196db_31 : Rule :=
  ⟨"公安机关对快递业的治安管理，法律、行政法规有规定的", "依照其规定", .referral⟩
theorem rule_87282fd196db_31 (e : Evidence) :
    applyRule check_87282fd196db_31 e = result check_87282fd196db_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_87282fd196db_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_87282fd196db_31.response = .yes :=
  triggered_iff check_87282fd196db_31 e
example : tests check_87282fd196db_31 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第三十九条（节选）　违反本条例第十四条规定，出售或者收购电力设施废旧器材的，由公安机关或者工商行政管理部门依据各自职责依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_d623e5a040e0_39 : Rule :=
  ⟨"违反本条例第十四条规定，出售或者收购电力设施废旧器材的", "由公安机关或者工商行政管理部门依据各自职责依法处理", .assignment⟩
theorem rule_d623e5a040e0_39 (e : Evidence) :
    applyRule check_d623e5a040e0_39 e = result check_d623e5a040e0_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d623e5a040e0_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d623e5a040e0_39.response = .yes :=
  triggered_iff check_d623e5a040e0_39 e
example : tests check_d623e5a040e0_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第四十一条（节选）　违反本条例第二十三条第一项规定，醉酒驾驶，或者违反第二项至第五项规定情形之一的，由公安机关交通管理部门处警告或者五十元罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_8b0b2a698710_41 : Rule :=
  ⟨"违反本条例第二十三条第一项规定，醉酒驾驶，或者违反第二项至第五项规定情形之一的", "由公安机关交通管理部门处警告或者五十元罚款", .assignment⟩
theorem rule_8b0b2a698710_41 (e : Evidence) :
    applyRule check_8b0b2a698710_41 e = result check_8b0b2a698710_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8b0b2a698710_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8b0b2a698710_41.response = .yes :=
  triggered_iff check_8b0b2a698710_41 e
example : tests check_8b0b2a698710_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第四十五条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议，或提起诉讼。
分句明示条件·完整前件与可选分支
-/
def check_a5e857bb1b65_45 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可以依法申请行政复议，或提起诉讼", .option⟩
theorem rule_a5e857bb1b65_45 (e : Evidence) :
    applyRule check_a5e857bb1b65_45 e = result check_a5e857bb1b65_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a5e857bb1b65_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a5e857bb1b65_45.response = .yes :=
  triggered_iff check_a5e857bb1b65_45 e
example : tests check_a5e857bb1b65_45 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文节选
第三十三条（节选）　自然保护区内陆生野生动物造成人身伤害和财产损失的，按照有关法律、法规和《安徽省陆生野生动物造成人身伤害和财产损失补偿办法》进行补偿。
分句明示条件·完整前件与适用依据分支
-/
def check_49216ee8e179_33 : Rule :=
  ⟨"自然保护区内陆生野生动物造成人身伤害和财产损失的", "按照有关法律、法规和《安徽省陆生野生动物造成人身伤害和财产损失补偿办法》进行补偿", .referral⟩
theorem rule_49216ee8e179_33 (e : Evidence) :
    applyRule check_49216ee8e179_33 e = result check_49216ee8e179_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_49216ee8e179_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_49216ee8e179_33.response = .yes :=
  triggered_iff check_49216ee8e179_33 e
example : tests check_49216ee8e179_33 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第二十五条（节选）　见义勇为人员的医疗、交通、食宿、护理、康复、残疾辅助器具等有关费用，有加害人、责任人的，由加害人、责任人依法承担；
分句明示条件·完整前件与指定办理分支
-/
def check_24a5bc6495e9_25 : Rule :=
  ⟨"见义勇为人员的医疗、交通、食宿、护理、康复、残疾辅助器具等有关费用，有加害人、责任人的", "由加害人、责任人依法承担", .assignment⟩
theorem rule_24a5bc6495e9_25 (e : Evidence) :
    applyRule check_24a5bc6495e9_25 e = result check_24a5bc6495e9_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_24a5bc6495e9_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_24a5bc6495e9_25.response = .yes :=
  triggered_iff check_24a5bc6495e9_25 e
example : tests check_24a5bc6495e9_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第四十八条（节选）　违反本条例第二十一条、第二十二条、第三十二条规定，未构成犯罪的，由公安机关、邮政管理部门、工商、价格行政主管部门依照相关法律、法规予以处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_38ca8aab94c8_48 : Rule :=
  ⟨"违反本条例第二十一条、第二十二条、第三十二条规定，未构成犯罪的", "由公安机关、邮政管理部门、工商、价格行政主管部门依照相关法律、法规予以处罚", .assignment⟩
theorem rule_38ca8aab94c8_48 (e : Evidence) :
    applyRule check_38ca8aab94c8_48 e = result check_38ca8aab94c8_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_38ca8aab94c8_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_38ca8aab94c8_48.response = .yes :=
  triggered_iff check_38ca8aab94c8_48 e
example : tests check_38ca8aab94c8_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第五十六条（节选）　铁路运输企业未依法履行安全管理职责和企业安全生产主体责任的，由铁路监管部门依法处理；
分句明示条件·完整前件与指定办理分支
-/
def check_312269b9ddcc_56 : Rule :=
  ⟨"铁路运输企业未依法履行安全管理职责和企业安全生产主体责任的", "由铁路监管部门依法处理", .assignment⟩
theorem rule_312269b9ddcc_56 (e : Evidence) :
    applyRule check_312269b9ddcc_56 e = result check_312269b9ddcc_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_312269b9ddcc_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_312269b9ddcc_56.response = .yes :=
  triggered_iff check_312269b9ddcc_56 e
example : tests check_312269b9ddcc_56 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第三十七条（节选）　公民、法人或者其他组织合理利用代表性项目的，依法享受国家和省规定的税收、信贷、行政事业性收费等方面的优惠待遇。
分句明示条件·完整前件与适用依据分支
-/
def check_68013b865e6c_37 : Rule :=
  ⟨"公民、法人或者其他组织合理利用代表性项目的", "依法享受国家和省规定的税收、信贷、行政事业性收费等方面的优惠待遇", .referral⟩
theorem rule_68013b865e6c_37 (e : Evidence) :
    applyRule check_68013b865e6c_37 e = result check_68013b865e6c_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_68013b865e6c_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_68013b865e6c_37.response = .yes :=
  triggered_iff check_68013b865e6c_37 e
example : tests check_68013b865e6c_37 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
