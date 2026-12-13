import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文节选
第三十七条（节选）　结算水表损坏不能计量的，按照合同约定的方式估算水费。
完整前件与适用依据分支
-/
def check_3d1bfafba0a0_37 : Rule :=
  ⟨"结算水表损坏不能计量的", "按照合同约定的方式估算水费", .referral⟩
theorem rule_3d1bfafba0a0_37 (e : Evidence) :
    applyRule check_3d1bfafba0a0_37 e = result check_3d1bfafba0a0_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3d1bfafba0a0_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3d1bfafba0a0_37.response = .yes :=
  triggered_iff check_3d1bfafba0a0_37 e
example : tests check_3d1bfafba0a0_37 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第十二条（节选）　夫妻双方原户籍所在地均在本省的华侨，在中国境内生育的，适用国家及本省的有关规定。
完整前件与适用依据分支
-/
def check_4e438a91b81e_12 : Rule :=
  ⟨"夫妻双方原户籍所在地均在本省的华侨，在中国境内生育的", "适用国家及本省的有关规定", .referral⟩
theorem rule_4e438a91b81e_12 (e : Evidence) :
    applyRule check_4e438a91b81e_12 e = result check_4e438a91b81e_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4e438a91b81e_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4e438a91b81e_12.response = .yes :=
  triggered_iff check_4e438a91b81e_12 e
example : tests check_4e438a91b81e_12 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ac334135c1b
原文节选
第六条（节选）　法律、行政法规规定由其他部门监督检查的，依照其规定。
完整前件与适用依据分支
-/
def check_023d3308a771_6 : Rule :=
  ⟨"法律、行政法规规定由其他部门监督检查的", "依照其规定", .referral⟩
theorem rule_023d3308a771_6 (e : Evidence) :
    applyRule check_023d3308a771_6 e = result check_023d3308a771_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_023d3308a771_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_023d3308a771_6.response = .yes :=
  triggered_iff check_023d3308a771_6 e
example : tests check_023d3308a771_6 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116ce9be1644
原文节选
第二十五条（节选）　供电企业用电检查人员在履行职责时滥用职权、徇私舞弊、以电谋私的，供电企业应当取消其用电检查资格，并视情节给予处分。
完整前件与应办分支
-/
def check_2774958a63df_25 : Rule :=
  ⟨"供电企业用电检查人员在履行职责时滥用职权、徇私舞弊、以电谋私的", "供电企业应当取消其用电检查资格，并视情节给予处分", .duty⟩
theorem rule_2774958a63df_25 (e : Evidence) :
    applyRule check_2774958a63df_25 e = result check_2774958a63df_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2774958a63df_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2774958a63df_25.response = .yes :=
  triggered_iff check_2774958a63df_25 e
example : tests check_2774958a63df_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第二十七条（节选）　建设项目占用国土空间规划确定的未利用地的，参照农用地转为建设用地的程序办理审批手续。
完整前件与适用依据分支
-/
def check_8fb18be3bb51_27 : Rule :=
  ⟨"建设项目占用国土空间规划确定的未利用地的", "参照农用地转为建设用地的程序办理审批手续", .referral⟩
theorem rule_8fb18be3bb51_27 (e : Evidence) :
    applyRule check_8fb18be3bb51_27 e = result check_8fb18be3bb51_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8fb18be3bb51_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8fb18be3bb51_27.response = .yes :=
  triggered_iff check_8fb18be3bb51_27 e
example : tests check_8fb18be3bb51_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第五十八条（节选）　村民委员会在协助乡镇人民政府、街道办事处开展日常管理农民集体所有土地活动中，发现土地违法行为的，有权向乡镇人民政府、街道办事处或者县级人民政府自然资源、农业农村、林业等主管部门报告。
完整前件与行权分支
-/
def check_8fb18be3bb51_58 : Rule :=
  ⟨"村民委员会在协助乡镇人民政府、街道办事处开展日常管理农民集体所有土地活动中，发现土地违法行为的", "有权向乡镇人民政府、街道办事处或者县级人民政府自然资源、农业农村、林业等主管部门报告", .right⟩
theorem rule_8fb18be3bb51_58 (e : Evidence) :
    applyRule check_8fb18be3bb51_58 e = result check_8fb18be3bb51_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8fb18be3bb51_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8fb18be3bb51_58.response = .yes :=
  triggered_iff check_8fb18be3bb51_58 e
example : tests check_8fb18be3bb51_58 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第五十九条（节选）　村民委员会负责人在开展宅基地审批、集体经营性建设用地入市等相关工作中，存在违法行为的，应当依法给予处分。
完整前件与应办分支
-/
def check_8fb18be3bb51_59 : Rule :=
  ⟨"村民委员会负责人在开展宅基地审批、集体经营性建设用地入市等相关工作中，存在违法行为的", "应当依法给予处分", .duty⟩
theorem rule_8fb18be3bb51_59 (e : Evidence) :
    applyRule check_8fb18be3bb51_59 e = result check_8fb18be3bb51_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8fb18be3bb51_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8fb18be3bb51_59.response = .yes :=
  triggered_iff check_8fb18be3bb51_59 e
example : tests check_8fb18be3bb51_59 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eff7b7191d47
原文节选
第二十八条（节选）　违反本条例规定，擅自编纂出版以县级以上行政区域名称冠名的地方志书、地方综合年鉴的，由县级以上负责地方志工作的机构提请本级人民政府出版行政部门依法查处。
完整前件与指定办理分支
-/
def check_351b49f9a7e9_28 : Rule :=
  ⟨"违反本条例规定，擅自编纂出版以县级以上行政区域名称冠名的地方志书、地方综合年鉴的", "由县级以上负责地方志工作的机构提请本级人民政府出版行政部门依法查处", .assignment⟩
theorem rule_351b49f9a7e9_28 (e : Evidence) :
    applyRule check_351b49f9a7e9_28 e = result check_351b49f9a7e9_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_351b49f9a7e9_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_351b49f9a7e9_28.response = .yes :=
  triggered_iff check_351b49f9a7e9_28 e
example : tests check_351b49f9a7e9_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文节选
第十四条（节选）　对经评估不适用于开发建设的，应当另行选址。
完整前件与应办分支
-/
def check_fcf593e694bf_14 : Rule :=
  ⟨"对经评估不适用于开发建设的", "应当另行选址", .duty⟩
theorem rule_fcf593e694bf_14 (e : Evidence) :
    applyRule check_fcf593e694bf_14 e = result check_fcf593e694bf_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fcf593e694bf_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fcf593e694bf_14.response = .yes :=
  triggered_iff check_fcf593e694bf_14 e
example : tests check_fcf593e694bf_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省夜郎湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aeda6ff15b5
原文节选
第二十四条（节选）　违反本条例其他规定造成夜郎湖水资源环境污染和破坏的，按照国家有关法律、法规的规定处理。
完整前件与适用依据分支
-/
def check_af61c35e1ea6_24 : Rule :=
  ⟨"违反本条例其他规定造成夜郎湖水资源环境污染和破坏的", "按照国家有关法律、法规的规定处理", .referral⟩
theorem rule_af61c35e1ea6_24 (e : Evidence) :
    applyRule check_af61c35e1ea6_24 e = result check_af61c35e1ea6_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_af61c35e1ea6_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_af61c35e1ea6_24.response = .yes :=
  triggered_iff check_af61c35e1ea6_24 e
example : tests check_af61c35e1ea6_24 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第二十二条（节选）　企业、事业单位、社会组织处分职工，工会认为不适当的，有权提出意见。
完整前件与行权分支
-/
def check_43176c0f8570_22 : Rule :=
  ⟨"企业、事业单位、社会组织处分职工，工会认为不适当的", "有权提出意见", .right⟩
theorem rule_43176c0f8570_22 (e : Evidence) :
    applyRule check_43176c0f8570_22 e = result check_43176c0f8570_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_43176c0f8570_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_43176c0f8570_22.response = .yes :=
  triggered_iff check_43176c0f8570_22 e
example : tests check_43176c0f8570_22 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第四十五条（节选）　工会对违反本条例规定侵犯其合法权益的，有权提请人民政府或者有关部门予以处理，或者向人民法院提起诉讼。
完整前件与行权分支
-/
def check_43176c0f8570_45 : Rule :=
  ⟨"工会对违反本条例规定侵犯其合法权益的", "有权提请人民政府或者有关部门予以处理，或者向人民法院提起诉讼", .right⟩
theorem rule_43176c0f8570_45 (e : Evidence) :
    applyRule check_43176c0f8570_45 e = result check_43176c0f8570_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_43176c0f8570_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_43176c0f8570_45.response = .yes :=
  triggered_iff check_43176c0f8570_45 e
example : tests check_43176c0f8570_45 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第三十三条（节选）　违反第二十六条规定的，对直接责任人员应当依法给予处分。
完整前件与应办分支
-/
def check_375899f30040_33 : Rule :=
  ⟨"违反第二十六条规定的", "对直接责任人员应当依法给予处分", .duty⟩
theorem rule_375899f30040_33 (e : Evidence) :
    applyRule check_375899f30040_33 e = result check_375899f30040_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_375899f30040_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_375899f30040_33.response = .yes :=
  triggered_iff check_375899f30040_33 e
example : tests check_375899f30040_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7cf349d0535
原文节选
第二十六条（节选）　民办学校的审批机关和有关行政部门以及民办学校，违反《中华人民共和国民办教育促进法》等有关法律、法规规定的，应当承担法律责任。
完整前件与应办分支
-/
def check_eaf112ff735c_26 : Rule :=
  ⟨"民办学校的审批机关和有关行政部门以及民办学校，违反《中华人民共和国民办教育促进法》等有关法律、法规规定的", "应当承担法律责任", .duty⟩
theorem rule_eaf112ff735c_26 (e : Evidence) :
    applyRule check_eaf112ff735c_26 e = result check_eaf112ff735c_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eaf112ff735c_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eaf112ff735c_26.response = .yes :=
  triggered_iff check_eaf112ff735c_26 e
example : tests check_eaf112ff735c_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第五十一条（节选）　公民、法人和其他组织发现县级以上人民政府生态环境主管部门和其他负有生态环境保护监督管理职责的部门不依法履行职责，未依法公开或者更新政府生态环境信息的，有权向其上级部门或者监察机关举报。
完整前件与行权分支
-/
def check_99ecb89ee271_51 : Rule :=
  ⟨"公民、法人和其他组织发现县级以上人民政府生态环境主管部门和其他负有生态环境保护监督管理职责的部门不依法履行职责，未依法公开或者更新政府生态环境信息的", "有权向其上级部门或者监察机关举报", .right⟩
theorem rule_99ecb89ee271_51 (e : Evidence) :
    applyRule check_99ecb89ee271_51 e = result check_99ecb89ee271_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_99ecb89ee271_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_99ecb89ee271_51.response = .yes :=
  triggered_iff check_99ecb89ee271_51 e
example : tests check_99ecb89ee271_51 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第三十九条（节选）　违反本条例规定，用人单位非因法定事由，对见义勇为伤残人员予以辞退或者解除劳动（聘用）合同的，由县级以上人民政府人力资源社会保障部门依法处理。
完整前件与指定办理分支
-/
def check_fd11b7e61055_39 : Rule :=
  ⟨"违反本条例规定，用人单位非因法定事由，对见义勇为伤残人员予以辞退或者解除劳动（聘用）合同的", "由县级以上人民政府人力资源社会保障部门依法处理", .assignment⟩
theorem rule_fd11b7e61055_39 (e : Evidence) :
    applyRule check_fd11b7e61055_39 e = result check_fd11b7e61055_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fd11b7e61055_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fd11b7e61055_39.response = .yes :=
  triggered_iff check_fd11b7e61055_39 e
example : tests check_fd11b7e61055_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第三条（节选）　属于非物质文化遗产组成部分的实物和场所，凡属文物的，适用《中华人民共和国文物保护法》的有关规定。
完整前件与适用依据分支
-/
def check_7fb59c48724e_3 : Rule :=
  ⟨"属于非物质文化遗产组成部分的实物和场所，凡属文物的", "适用《中华人民共和国文物保护法》的有关规定", .referral⟩
theorem rule_7fb59c48724e_3 (e : Evidence) :
    applyRule check_7fb59c48724e_3 e = result check_7fb59c48724e_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7fb59c48724e_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7fb59c48724e_3.response = .yes :=
  triggered_iff check_7fb59c48724e_3 e
example : tests check_7fb59c48724e_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
