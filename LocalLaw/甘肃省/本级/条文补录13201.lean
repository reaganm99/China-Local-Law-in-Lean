import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《甘肃省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d40f2e12017c
原文节选
第二十四条（节选）　专业技术人员无正当理由不参加继续教育或者在学习期间违反学习纪律和管理制度的，用人单位可视情节给予批评教育、不予报销或者要求退还学习费用。
完整前件与排除分支
-/
def check_01d800fe30f9_24 : Rule :=
  ⟨"专业技术人员无正当理由不参加继续教育或者在学习期间违反学习纪律和管理制度的", "用人单位可视情节给予批评教育、不予报销或者要求退还学习费用", .exclusion⟩
theorem rule_01d800fe30f9_24 (e : Evidence) :
    applyRule check_01d800fe30f9_24 e = result check_01d800fe30f9_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_01d800fe30f9_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_01d800fe30f9_24.response = .yes :=
  triggered_iff check_01d800fe30f9_24 e
example : tests check_01d800fe30f9_24 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fd75a4675
原文节选
第五十四条（节选）　有关农村扶贫开发的活动，法律、行政法规已有或者另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_d2f1038df957_54 : Rule :=
  ⟨"有关农村扶贫开发的活动，法律、行政法规已有或者另有规定的", "从其规定", .referral⟩
theorem rule_d2f1038df957_54 (e : Evidence) :
    applyRule check_d2f1038df957_54 e = result check_d2f1038df957_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d2f1038df957_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d2f1038df957_54.response = .yes :=
  triggered_iff check_d2f1038df957_54 e
example : tests check_d2f1038df957_54 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省农村能源条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b23d69742b9f
原文节选
第十七条（节选）　乡（镇）、农村集体经济组织进行农村能源和农村能源产品的开发利用与节约，需要使用集体土地的，按照国家关于集体建设用地的规定办理。
完整前件与适用依据分支
-/
def check_81a17cc5c82d_17 : Rule :=
  ⟨"乡（镇）、农村集体经济组织进行农村能源和农村能源产品的开发利用与节约，需要使用集体土地的", "按照国家关于集体建设用地的规定办理", .referral⟩
theorem rule_81a17cc5c82d_17 (e : Evidence) :
    applyRule check_81a17cc5c82d_17 e = result check_81a17cc5c82d_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_81a17cc5c82d_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_81a17cc5c82d_17.response = .yes :=
  triggered_iff check_81a17cc5c82d_17 e
example : tests check_81a17cc5c82d_17 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d106b1c4a
原文节选
第十六条（节选）　建设单位未执行本办法第十三条、第十四条、第十五条规定的，建设（规划）行政主管部门不予核发建设工程规划许可证和施工许可证。
完整前件与排除分支
-/
def check_02d3bc83e797_16 : Rule :=
  ⟨"建设单位未执行本办法第十三条、第十四条、第十五条规定的", "建设（规划）行政主管部门不予核发建设工程规划许可证和施工许可证", .exclusion⟩
theorem rule_02d3bc83e797_16 (e : Evidence) :
    applyRule check_02d3bc83e797_16 e = result check_02d3bc83e797_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_02d3bc83e797_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_02d3bc83e797_16.response = .yes :=
  triggered_iff check_02d3bc83e797_16 e
example : tests check_02d3bc83e797_16 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第三十条（节选）　企业、事业单位、社会组织处分职工，工会认为不适当的，有权提出意见。
完整前件与行权分支
-/
def check_78619d819541_30 : Rule :=
  ⟨"企业、事业单位、社会组织处分职工，工会认为不适当的", "有权提出意见", .right⟩
theorem rule_78619d819541_30 (e : Evidence) :
    applyRule check_78619d819541_30 e = result check_78619d819541_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_78619d819541_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_78619d819541_30.response = .yes :=
  triggered_iff check_78619d819541_30 e
example : tests check_78619d819541_30 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b50472c5e4fbd
原文节选
第一条（节选）　《中华人民共和国民营经济促进法》等法律、行政法规对促进民营经济发展工作已有规定的，依照其规定。
完整前件与适用依据分支
-/
def check_81029a0064d7_1 : Rule :=
  ⟨"《中华人民共和国民营经济促进法》等法律、行政法规对促进民营经济发展工作已有规定的", "依照其规定", .referral⟩
theorem rule_81029a0064d7_1 (e : Evidence) :
    applyRule check_81029a0064d7_1 e = result check_81029a0064d7_1.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_81029a0064d7_1.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_81029a0064d7_1.response = .yes :=
  triggered_iff check_81029a0064d7_1 e
example : tests check_81029a0064d7_1 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第二条（节选）　《中华人民共和国黄河保护法》、《中华人民共和国长江保护法》等法律、行政法规对水资源开发、利用、节约、保护、管理和防治水害另有规定的，依照其规定执行。
完整前件与适用依据分支
-/
def check_0c3c655e3f95_2 : Rule :=
  ⟨"《中华人民共和国黄河保护法》、《中华人民共和国长江保护法》等法律、行政法规对水资源开发、利用、节约、保护、管理和防治水害另有规定的", "依照其规定执行", .referral⟩
theorem rule_0c3c655e3f95_2 (e : Evidence) :
    applyRule check_0c3c655e3f95_2 e = result check_0c3c655e3f95_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0c3c655e3f95_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0c3c655e3f95_2.response = .yes :=
  triggered_iff check_0c3c655e3f95_2 e
example : tests check_0c3c655e3f95_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280febd35052
原文节选
第九条（节选）　不能提供有关证明材料的，不予施术，并及时报告当地县级人民政府人口和计划生育行政部门。
完整前件与排除分支
-/
def check_53e39423bf9b_9 : Rule :=
  ⟨"不能提供有关证明材料的", "不予施术，并及时报告当地县级人民政府人口和计划生育行政部门", .exclusion⟩
theorem rule_53e39423bf9b_9 (e : Evidence) :
    applyRule check_53e39423bf9b_9 e = result check_53e39423bf9b_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_53e39423bf9b_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_53e39423bf9b_9.response = .yes :=
  triggered_iff check_53e39423bf9b_9 e
example : tests check_53e39423bf9b_9 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省职业教育发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d0de44d88
原文节选
第二十七条（节选）　公民、法人或者其他组织，通过政府部门或者非赢利组织向职业教育资助和捐赠的，按规定享受税收优惠政策。
完整前件与适用依据分支
-/
def check_19d7ba6ff740_27 : Rule :=
  ⟨"公民、法人或者其他组织，通过政府部门或者非赢利组织向职业教育资助和捐赠的", "按规定享受税收优惠政策", .referral⟩
theorem rule_19d7ba6ff740_27 (e : Evidence) :
    applyRule check_19d7ba6ff740_27 e = result check_19d7ba6ff740_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_19d7ba6ff740_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_19d7ba6ff740_27.response = .yes :=
  triggered_iff check_19d7ba6ff740_27 e
example : tests check_19d7ba6ff740_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第三十五条（节选）　没有工会组织的，由上级工会选派或者组织区域、行业内职工民主推选产生。
完整前件与指定办理分支
-/
def check_b260650b176f_35 : Rule :=
  ⟨"没有工会组织的", "由上级工会选派或者组织区域、行业内职工民主推选产生", .assignment⟩
theorem rule_b260650b176f_35 (e : Evidence) :
    applyRule check_b260650b176f_35 e = result check_b260650b176f_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b260650b176f_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b260650b176f_35.response = .yes :=
  triggered_iff check_b260650b176f_35 e
example : tests check_b260650b176f_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第五十二条（节选）　人力资源和社会保障行政主管部门工作人员在对集体合同进行合法性审查、争议处理和实施监督工作中不作为或者有违规行为的，由所在单位或者监察机关依法给予处分。
完整前件与指定办理分支
-/
def check_b260650b176f_52 : Rule :=
  ⟨"人力资源和社会保障行政主管部门工作人员在对集体合同进行合法性审查、争议处理和实施监督工作中不作为或者有违规行为的", "由所在单位或者监察机关依法给予处分", .assignment⟩
theorem rule_b260650b176f_52 (e : Evidence) :
    applyRule check_b260650b176f_52 e = result check_b260650b176f_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b260650b176f_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b260650b176f_52.response = .yes :=
  triggered_iff check_b260650b176f_52 e
example : tests check_b260650b176f_52 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
