import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第四十四条（节选）　必要时，按照备案审查有关规定送法制委员会进行审查。
按条内指引核对完整前件与适用依据分支
-/
def check_a8dc95d80edd_44 : Rule :=
  ⟨"必要时", "按照备案审查有关规定送法制委员会进行审查", .referral⟩
theorem rule_a8dc95d80edd_44 (e : Evidence) :
    applyRule check_a8dc95d80edd_44 e = result check_a8dc95d80edd_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a8dc95d80edd_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a8dc95d80edd_44.response = .yes :=
  triggered_iff check_a8dc95d80edd_44 e
example : tests check_a8dc95d80edd_44 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第三十九条（节选）　国民经济和社会发展计划、预算经省人民代表大会批准后，在执行过程中必须作部分调整的，省人民政府应当将调整方案提请常务委员会审查和批准。
按条内指引核对完整前件与应办分支
-/
def check_5c39907991c8_39 : Rule :=
  ⟨"国民经济和社会发展计划、预算经省人民代表大会批准后，在执行过程中必须作部分调整的", "省人民政府应当将调整方案提请常务委员会审查和批准", .duty⟩
theorem rule_5c39907991c8_39 (e : Evidence) :
    applyRule check_5c39907991c8_39 e = result check_5c39907991c8_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5c39907991c8_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5c39907991c8_39.response = .yes :=
  triggered_iff check_5c39907991c8_39 e
example : tests check_5c39907991c8_39 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第十四条（节选）　行政机关实施行政处罚应当以法律、法规、规章为依据，充分保障企业的陈述、申辩等权利，企业依法要求听证的，行政机关应当组织听证。
按条内指引核对完整前件与应办分支
-/
def check_88be323fca16_14 : Rule :=
  ⟨"行政机关实施行政处罚应当以法律、法规、规章为依据，充分保障企业的陈述、申辩等权利，企业依法要求听证的", "行政机关应当组织听证", .duty⟩
theorem rule_88be323fca16_14 (e : Evidence) :
    applyRule check_88be323fca16_14 e = result check_88be323fca16_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_88be323fca16_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_88be323fca16_14.response = .yes :=
  triggered_iff check_88be323fca16_14 e
example : tests check_88be323fca16_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
原文节选
第二十八条（节选）　当事人对县级以上农业行政主管部门处罚决定不服的，可以依法申请行政复议或者向人民法院起诉，逾期不申请行政复议或起诉，又不履行处罚决定的，由县级以上农业行政主管部门依法申请人民法院强制执行。
按条内指引核对完整前件与指定办理分支
-/
def check_0e82387f850e_28 : Rule :=
  ⟨"当事人对县级以上农业行政主管部门处罚决定不服的，可以依法申请行政复议或者向人民法院起诉，逾期不申请行政复议或起诉，又不履行处罚决定的", "由县级以上农业行政主管部门依法申请人民法院强制执行", .assignment⟩
theorem rule_0e82387f850e_28 (e : Evidence) :
    applyRule check_0e82387f850e_28 e = result check_0e82387f850e_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0e82387f850e_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0e82387f850e_28.response = .yes :=
  triggered_iff check_0e82387f850e_28 e
example : tests check_0e82387f850e_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第五十八条（节选）　国家工作人员有前款所列行为的，还应当由监察机关给予政务处分或者由所在机关、单位给予处分。
按条内指引核对完整前件与应办分支
-/
def check_27c48bbf3fdd_58 : Rule :=
  ⟨"国家工作人员有前款所列行为的", "还应当由监察机关给予政务处分或者由所在机关、单位给予处分", .duty⟩
theorem rule_27c48bbf3fdd_58 (e : Evidence) :
    applyRule check_27c48bbf3fdd_58 e = result check_27c48bbf3fdd_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_27c48bbf3fdd_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_27c48bbf3fdd_58.response = .yes :=
  triggered_iff check_27c48bbf3fdd_58 e
example : tests check_27c48bbf3fdd_58 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第三十五条（节选）　制定机关未按照书面审查意见在规定期限内对规范性文件予以处理的，或者提出不予修改、废止的理由经审查认为不成立且制定机关不予纠正的，由人大常委会依法撤销后予以通报。
按条内指引核对完整前件与指定办理分支
-/
def check_74d45ed4ac3e_35 : Rule :=
  ⟨"制定机关未按照书面审查意见在规定期限内对规范性文件予以处理的，或者提出不予修改、废止的理由经审查认为不成立且制定机关不予纠正的", "由人大常委会依法撤销后予以通报", .assignment⟩
theorem rule_74d45ed4ac3e_35 (e : Evidence) :
    applyRule check_74d45ed4ac3e_35 e = result check_74d45ed4ac3e_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_74d45ed4ac3e_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_74d45ed4ac3e_35.response = .yes :=
  triggered_iff check_74d45ed4ac3e_35 e
example : tests check_74d45ed4ac3e_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc11a644349b
原文节选
第二十九条（节选）　当事人对处罚决定不服的，可以依法申请行政复议或向人民法院起诉，逾期不申请行政复议，也不向人民法院起诉，又不履行行政处罚决定的，由作出处罚决定的单位依法申请人民法院强制执行。
按条内指引核对完整前件与指定办理分支
-/
def check_437065f75dd8_29 : Rule :=
  ⟨"当事人对处罚决定不服的，可以依法申请行政复议或向人民法院起诉，逾期不申请行政复议，也不向人民法院起诉，又不履行行政处罚决定的", "由作出处罚决定的单位依法申请人民法院强制执行", .assignment⟩
theorem rule_437065f75dd8_29 (e : Evidence) :
    applyRule check_437065f75dd8_29 e = result check_437065f75dd8_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_437065f75dd8_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_437065f75dd8_29.response = .yes :=
  triggered_iff check_437065f75dd8_29 e
example : tests check_437065f75dd8_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800aaba420c
原文节选
第二十二条（节选）　相对人对城建监察大队的处罚决定不服的，可依法申请复议或者向人民法院起诉，逾期不申请复议也不起诉，又不履行处罚决定的，由城建监察大队申请人民法院强制执行。
按条内指引核对完整前件与指定办理分支
-/
def check_f3cf5c86687a_22 : Rule :=
  ⟨"相对人对城建监察大队的处罚决定不服的，可依法申请复议或者向人民法院起诉，逾期不申请复议也不起诉，又不履行处罚决定的", "由城建监察大队申请人民法院强制执行", .assignment⟩
theorem rule_f3cf5c86687a_22 (e : Evidence) :
    applyRule check_f3cf5c86687a_22 e = result check_f3cf5c86687a_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f3cf5c86687a_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f3cf5c86687a_22.response = .yes :=
  triggered_iff check_f3cf5c86687a_22 e
example : tests check_f3cf5c86687a_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文节选
第二十条（节选）　占用基本农田进行非农业建设的单位，应当按照占多少、垦多少的原则，负责开垦与所占基本农田的数量与质量相当的耕地，没有条件开垦或者开垦的耕地不符合要求的，除按有关规定缴纳土地税费外，还应当按照省人民政府规定的标准，向省人民政府土地行政主管部门缴纳耕地开垦费。
按条内指引核对完整前件与应办分支
-/
def check_bd5961d96c6d_20 : Rule :=
  ⟨"占用基本农田进行非农业建设的单位，应当按照占多少、垦多少的原则，负责开垦与所占基本农田的数量与质量相当的耕地，没有条件开垦或者开垦的耕地不符合要求的", "除按有关规定缴纳土地税费外，还应当按照省人民政府规定的标准，向省人民政府土地行政主管部门缴纳耕地开垦费", .duty⟩
theorem rule_bd5961d96c6d_20 (e : Evidence) :
    applyRule check_bd5961d96c6d_20 e = result check_bd5961d96c6d_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bd5961d96c6d_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bd5961d96c6d_20.response = .yes :=
  triggered_iff check_bd5961d96c6d_20 e
example : tests check_bd5961d96c6d_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第十五条（节选）　勘察成果、设计文件不符合工程建设强制性标准和合同约定的质量要求的，由原勘察、设计单位改正，并不得另行收取勘察费、设计费。
按条内指引核对完整前件与禁止分支
-/
def check_e9cdd2da3691_15 : Rule :=
  ⟨"勘察成果、设计文件不符合工程建设强制性标准和合同约定的质量要求的", "由原勘察、设计单位改正，并不得另行收取勘察费、设计费", .ban⟩
theorem rule_e9cdd2da3691_15 (e : Evidence) :
    applyRule check_e9cdd2da3691_15 e = result check_e9cdd2da3691_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e9cdd2da3691_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e9cdd2da3691_15.response = .yes :=
  triggered_iff check_e9cdd2da3691_15 e
example : tests check_e9cdd2da3691_15 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第三十五条（节选）　机关工作人员违反本条例规定，依照《中华人民共和国公务员法》《中华人民共和国公职人员政务处分法》《中国共产党纪律处分条例》等应当给予处分的，从其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_711703063382_35 : Rule :=
  ⟨"机关工作人员违反本条例规定，依照《中华人民共和国公务员法》《中华人民共和国公职人员政务处分法》《中国共产党纪律处分条例》等应当给予处分的", "从其规定", .referral⟩
theorem rule_711703063382_35 (e : Evidence) :
    applyRule check_711703063382_35 e = result check_711703063382_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_711703063382_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_711703063382_35.response = .yes :=
  triggered_iff check_711703063382_35 e
example : tests check_711703063382_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第十八条（节选）　前款规定的在保护区内不得从事的行为，法律、行政法规另有规定的，从其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_8c2a5e439b99_18 : Rule :=
  ⟨"前款规定的在保护区内不得从事的行为，法律、行政法规另有规定的", "从其规定", .referral⟩
theorem rule_8c2a5e439b99_18 (e : Evidence) :
    applyRule check_8c2a5e439b99_18 e = result check_8c2a5e439b99_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8c2a5e439b99_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8c2a5e439b99_18.response = .yes :=
  triggered_iff check_8c2a5e439b99_18 e
example : tests check_8c2a5e439b99_18 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文节选
第三十条（节选）　按国家规定应当进行大气环境影响评价的工程建设项目进行大气环境影响评价时，应当使用符合国家气象技术标准的气象资料。
按条内指引核对完整前件与应办分支
-/
def check_3ff2f7382de5_30 : Rule :=
  ⟨"按国家规定应当进行大气环境影响评价的工程建设项目进行大气环境影响评价时", "应当使用符合国家气象技术标准的气象资料", .duty⟩
theorem rule_3ff2f7382de5_30 (e : Evidence) :
    applyRule check_3ff2f7382de5_30 e = result check_3ff2f7382de5_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3ff2f7382de5_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3ff2f7382de5_30.response = .yes :=
  triggered_iff check_3ff2f7382de5_30 e
example : tests check_3ff2f7382de5_30 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第三十六条（节选）　吸毒成瘾人员有《中华人民共和国禁毒法》第三十八条第一款所列情形之一的，由市、县(区)人民政府公安机关作出强制隔离戒毒的决定。
按条内指引核对完整前件与指定办理分支
-/
def check_573f0acfc483_36 : Rule :=
  ⟨"吸毒成瘾人员有《中华人民共和国禁毒法》第三十八条第一款所列情形之一的", "由市、县(区)人民政府公安机关作出强制隔离戒毒的决定", .assignment⟩
theorem rule_573f0acfc483_36 (e : Evidence) :
    applyRule check_573f0acfc483_36 e = result check_573f0acfc483_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_573f0acfc483_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_573f0acfc483_36.response = .yes :=
  triggered_iff check_573f0acfc483_36 e
example : tests check_573f0acfc483_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文节选
第二十条（节选）　在不改变外观、主体结构及其附属设施的前提下，不可移动红色文化遗存的所有权人或者使用权人可以进行局部修缮，不具备修缮能力的，可以向县级人民政府申请资助。
按条内指引核对完整前件与可选分支
-/
def check_3e274fecfd86_20 : Rule :=
  ⟨"在不改变外观、主体结构及其附属设施的前提下，不可移动红色文化遗存的所有权人或者使用权人可以进行局部修缮，不具备修缮能力的", "可以向县级人民政府申请资助", .option⟩
theorem rule_3e274fecfd86_20 (e : Evidence) :
    applyRule check_3e274fecfd86_20 e = result check_3e274fecfd86_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3e274fecfd86_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3e274fecfd86_20.response = .yes :=
  triggered_iff check_3e274fecfd86_20 e
example : tests check_3e274fecfd86_20 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
