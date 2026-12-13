import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《新疆维吾尔自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f4b13302
原文节选
第二十二条（节选）　专业技术人员通过不正当行为取得继续教育学时、伪造继续教育学时登记内容或考试中有舞弊行为的，由相关部门根据不同情节，分别做出批评教育、取消继续教育学时、追偿继续教育费用、缓聘或解聘其专业技术职务等处理。
完整前件与指定办理分支
-/
def check_57e0f1838940_22 : Rule :=
  ⟨"专业技术人员通过不正当行为取得继续教育学时、伪造继续教育学时登记内容或考试中有舞弊行为的", "由相关部门根据不同情节，分别做出批评教育、取消继续教育学时、追偿继续教育费用、缓聘或解聘其专业技术职务等处理", .assignment⟩
theorem rule_57e0f1838940_22 (e : Evidence) :
    applyRule check_57e0f1838940_22 e = result check_57e0f1838940_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_57e0f1838940_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_57e0f1838940_22.response = .yes :=
  triggered_iff check_57e0f1838940_22 e
example : tests check_57e0f1838940_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f4b13302
原文节选
第二十三条（节选）　继续教育基地违反规定收取费用的，由有关部门依法予以查处。
完整前件与指定办理分支
-/
def check_57e0f1838940_23 : Rule :=
  ⟨"继续教育基地违反规定收取费用的", "由有关部门依法予以查处", .assignment⟩
theorem rule_57e0f1838940_23 (e : Evidence) :
    applyRule check_57e0f1838940_23 e = result check_57e0f1838940_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_57e0f1838940_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_57e0f1838940_23.response = .yes :=
  triggered_iff check_57e0f1838940_23 e
example : tests check_57e0f1838940_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第三十四条（节选）　未设副主席的，由主席团在本级人民代表大会代表中决定代理的人选，直至下一次人民代表大会选出新的主席为止。
完整前件与指定办理分支
-/
def check_6407868738d0_34 : Rule :=
  ⟨"未设副主席的", "由主席团在本级人民代表大会代表中决定代理的人选，直至下一次人民代表大会选出新的主席为止", .assignment⟩
theorem rule_6407868738d0_34 (e : Evidence) :
    applyRule check_6407868738d0_34 e = result check_6407868738d0_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6407868738d0_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6407868738d0_34.response = .yes :=
  triggered_iff check_6407868738d0_34 e
example : tests check_6407868738d0_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第二十条（节选）　属于生产者或者供货者责任的，销售者有权向生产者或者供货者追偿。
完整前件与行权分支
-/
def check_8cdc854803cc_20 : Rule :=
  ⟨"属于生产者或者供货者责任的", "销售者有权向生产者或者供货者追偿", .right⟩
theorem rule_8cdc854803cc_20 (e : Evidence) :
    applyRule check_8cdc854803cc_20 e = result check_8cdc854803cc_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8cdc854803cc_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8cdc854803cc_20.response = .yes :=
  triggered_iff check_8cdc854803cc_20 e
example : tests check_8cdc854803cc_20 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda
原文节选
第十九条（节选）　代表对建议办理结果不满意的，可以要求承办单位重新办理并答复代表。
完整前件与可选分支
-/
def check_2f7eb99c2b52_19 : Rule :=
  ⟨"代表对建议办理结果不满意的", "可以要求承办单位重新办理并答复代表", .option⟩
theorem rule_2f7eb99c2b52_19 (e : Evidence) :
    applyRule check_2f7eb99c2b52_19 e = result check_2f7eb99c2b52_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2f7eb99c2b52_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2f7eb99c2b52_19.response = .yes :=
  triggered_iff check_2f7eb99c2b52_19 e
example : tests check_2f7eb99c2b52_19 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016812bcb38201aa
原文节选
第八条（节选）　代表提出地方性法规案的，应当同时提出法规草案文本及其说明，或者提出立法的必要性、有关依据和主要内容。
完整前件与应办分支
-/
def check_3f47d77c3759_8 : Rule :=
  ⟨"代表提出地方性法规案的", "应当同时提出法规草案文本及其说明，或者提出立法的必要性、有关依据和主要内容", .duty⟩
theorem rule_3f47d77c3759_8 (e : Evidence) :
    applyRule check_3f47d77c3759_8 e = result check_3f47d77c3759_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3f47d77c3759_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3f47d77c3759_8.response = .yes :=
  triggered_iff check_3f47d77c3759_8 e
example : tests check_3f47d77c3759_8 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第二十五条（节选）　常委会任命的其他地方国家机关工作人员，在自治区人大常委会换届后职务未变动的，不再重新任命。
完整前件与排除分支
-/
def check_0a61a79d654c_25 : Rule :=
  ⟨"常委会任命的其他地方国家机关工作人员，在自治区人大常委会换届后职务未变动的", "不再重新任命", .exclusion⟩
theorem rule_0a61a79d654c_25 (e : Evidence) :
    applyRule check_0a61a79d654c_25 e = result check_0a61a79d654c_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0a61a79d654c_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0a61a79d654c_25.response = .yes :=
  triggered_iff check_0a61a79d654c_25 e
example : tests check_0a61a79d654c_25 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861136b9ee6913
原文节选
第十四条（节选）　主任会议决定不提请审议的，应当向常务委员会会议报告，或者向提案人作出说明。
完整前件与应办分支
-/
def check_0985764f5aa9_14 : Rule :=
  ⟨"主任会议决定不提请审议的", "应当向常务委员会会议报告，或者向提案人作出说明", .duty⟩
theorem rule_0985764f5aa9_14 (e : Evidence) :
    applyRule check_0985764f5aa9_14 e = result check_0985764f5aa9_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0985764f5aa9_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0985764f5aa9_14.response = .yes :=
  triggered_iff check_0985764f5aa9_14 e
example : tests check_0985764f5aa9_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861136b9ee6913
原文节选
第二十条（节选）　常务委员会对审议的重大事项未作出决议、决定的，可以根据法律、法规和实际情况在地方性法规、自治条例、单行条例中作出规定，或者将有关意见、建议送交有关部门或者单位研究办理。
完整前件与可选分支
-/
def check_0985764f5aa9_20 : Rule :=
  ⟨"常务委员会对审议的重大事项未作出决议、决定的", "可以根据法律、法规和实际情况在地方性法规、自治条例、单行条例中作出规定，或者将有关意见、建议送交有关部门或者单位研究办理", .option⟩
theorem rule_0985764f5aa9_20 (e : Evidence) :
    applyRule check_0985764f5aa9_20 e = result check_0985764f5aa9_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0985764f5aa9_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0985764f5aa9_20.response = .yes :=
  triggered_iff check_0985764f5aa9_20 e
example : tests check_0985764f5aa9_20 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861136b9ee6913
原文节选
第二十一条（节选）　自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院在执行常务委员会关于重大事项的决议、决定过程中，认为需要变更有关事项的，应当提请常务委员会决定。
完整前件与应办分支
-/
def check_0985764f5aa9_21 : Rule :=
  ⟨"自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院在执行常务委员会关于重大事项的决议、决定过程中，认为需要变更有关事项的", "应当提请常务委员会决定", .duty⟩
theorem rule_0985764f5aa9_21 (e : Evidence) :
    applyRule check_0985764f5aa9_21 e = result check_0985764f5aa9_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0985764f5aa9_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0985764f5aa9_21.response = .yes :=
  triggered_iff check_0985764f5aa9_21 e
example : tests check_0985764f5aa9_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第十九条（节选）　主任会议决定不提请常务委员会审议的，应当向常务委员会会议报告，或者向提案人作出说明。
完整前件与应办分支
-/
def check_f9fdba8a2601_19 : Rule :=
  ⟨"主任会议决定不提请常务委员会审议的", "应当向常务委员会会议报告，或者向提案人作出说明", .duty⟩
theorem rule_f9fdba8a2601_19 (e : Evidence) :
    applyRule check_f9fdba8a2601_19 e = result check_f9fdba8a2601_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f9fdba8a2601_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f9fdba8a2601_19.response = .yes :=
  triggered_iff check_f9fdba8a2601_19 e
example : tests check_f9fdba8a2601_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第三十三条（节选）　常务委员会半数以上组成人员对报告不满意的，由主任会议责成报告机关作补充报告，或者决定在以后的常务委员会会议上重新报告。
完整前件与指定办理分支
-/
def check_f9fdba8a2601_33 : Rule :=
  ⟨"常务委员会半数以上组成人员对报告不满意的", "由主任会议责成报告机关作补充报告，或者决定在以后的常务委员会会议上重新报告", .assignment⟩
theorem rule_f9fdba8a2601_33 (e : Evidence) :
    applyRule check_f9fdba8a2601_33 e = result check_f9fdba8a2601_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f9fdba8a2601_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f9fdba8a2601_33.response = .yes :=
  triggered_iff check_f9fdba8a2601_33 e
example : tests check_f9fdba8a2601_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第四十六条（节选）　交付表决的议案有修正案的，应当先表决修正案。
完整前件与应办分支
-/
def check_f9fdba8a2601_46 : Rule :=
  ⟨"交付表决的议案有修正案的", "应当先表决修正案", .duty⟩
theorem rule_f9fdba8a2601_46 (e : Evidence) :
    applyRule check_f9fdba8a2601_46 e = result check_f9fdba8a2601_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f9fdba8a2601_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f9fdba8a2601_46.response = .yes :=
  triggered_iff check_f9fdba8a2601_46 e
example : tests check_f9fdba8a2601_46 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第二十八条（节选）　当事人委托代理人的，人民调解委员会在调解前应当核实并确认代理人及代理权限。
完整前件与应办分支
-/
def check_9d83558788e6_28 : Rule :=
  ⟨"当事人委托代理人的", "人民调解委员会在调解前应当核实并确认代理人及代理权限", .duty⟩
theorem rule_9d83558788e6_28 (e : Evidence) :
    applyRule check_9d83558788e6_28 e = result check_9d83558788e6_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9d83558788e6_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9d83558788e6_28.response = .yes :=
  triggered_iff check_9d83558788e6_28 e
example : tests check_9d83558788e6_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第三十二条（节选）　有给付内容且非即时履行的，应当制作调解协议书。
完整前件与应办分支
-/
def check_9d83558788e6_32 : Rule :=
  ⟨"有给付内容且非即时履行的", "应当制作调解协议书", .duty⟩
theorem rule_9d83558788e6_32 (e : Evidence) :
    applyRule check_9d83558788e6_32 e = result check_9d83558788e6_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9d83558788e6_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9d83558788e6_32.response = .yes :=
  triggered_iff check_9d83558788e6_32 e
example : tests check_9d83558788e6_32 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第五十七条（节选）　需要企业经营者协助调查的，应当依法保障其合法的人身、财产等权益，避免或者减少对涉案企业正常生产、经营活动的影响。
完整前件与应办分支
-/
def check_a23cba3fdac8_57 : Rule :=
  ⟨"需要企业经营者协助调查的", "应当依法保障其合法的人身、财产等权益，避免或者减少对涉案企业正常生产、经营活动的影响", .duty⟩
theorem rule_a23cba3fdac8_57 (e : Evidence) :
    applyRule check_a23cba3fdac8_57 e = result check_a23cba3fdac8_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a23cba3fdac8_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a23cba3fdac8_57.response = .yes :=
  triggered_iff check_a23cba3fdac8_57 e
example : tests check_a23cba3fdac8_57 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第二十八条（节选）　从事涉及人身安全和社会公共安全的特殊体育项目经营活动的，应当经县级以上人民政府体育行政部门批准。
完整前件与应办分支
-/
def check_bd907d978046_28 : Rule :=
  ⟨"从事涉及人身安全和社会公共安全的特殊体育项目经营活动的", "应当经县级以上人民政府体育行政部门批准", .duty⟩
theorem rule_bd907d978046_28 (e : Evidence) :
    applyRule check_bd907d978046_28 e = result check_bd907d978046_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bd907d978046_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bd907d978046_28.response = .yes :=
  triggered_iff check_bd907d978046_28 e
example : tests check_bd907d978046_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第十二条（节选）　从事计算机信息系统集成、信息系统工程监理的，应当依法取得相应的资质，并在资质等级范围内开展业务。
完整前件与应办分支
-/
def check_1ac8ba9c4060_12 : Rule :=
  ⟨"从事计算机信息系统集成、信息系统工程监理的", "应当依法取得相应的资质，并在资质等级范围内开展业务", .duty⟩
theorem rule_1ac8ba9c4060_12 (e : Evidence) :
    applyRule check_1ac8ba9c4060_12 e = result check_1ac8ba9c4060_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1ac8ba9c4060_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1ac8ba9c4060_12.response = .yes :=
  triggered_iff check_1ac8ba9c4060_12 e
example : tests check_1ac8ba9c4060_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第八条（节选）　公共图书馆与其他文化设施合建的，应当独立分区，符合公共图书馆的功能和环境要求。
完整前件与应办分支
-/
def check_31c23086a215_8 : Rule :=
  ⟨"公共图书馆与其他文化设施合建的", "应当独立分区，符合公共图书馆的功能和环境要求", .duty⟩
theorem rule_31c23086a215_8 (e : Evidence) :
    applyRule check_31c23086a215_8 e = result check_31c23086a215_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_31c23086a215_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_31c23086a215_8.response = .yes :=
  triggered_iff check_31c23086a215_8 e
example : tests check_31c23086a215_8 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第十七条（节选）　公路建设工程有多个勘察、设计单位的，应当确定一个单位，负责整个工程勘察、设计的总体协调工作。
完整前件与应办分支
-/
def check_296239ff5565_17 : Rule :=
  ⟨"公路建设工程有多个勘察、设计单位的", "应当确定一个单位，负责整个工程勘察、设计的总体协调工作", .duty⟩
theorem rule_296239ff5565_17 (e : Evidence) :
    applyRule check_296239ff5565_17 e = result check_296239ff5565_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_296239ff5565_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_296239ff5565_17.response = .yes :=
  triggered_iff check_296239ff5565_17 e
example : tests check_296239ff5565_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第二十三条（节选）　公路建设工程未完工且不具备通行条件的，任何单位或者个人不得强令施工单位违反法律、法规和相关公路工程技术标准的规定，实施可能影响公路建设工程质量的活动。
完整前件与禁止分支
-/
def check_296239ff5565_23 : Rule :=
  ⟨"公路建设工程未完工且不具备通行条件的", "任何单位或者个人不得强令施工单位违反法律、法规和相关公路工程技术标准的规定，实施可能影响公路建设工程质量的活动", .ban⟩
theorem rule_296239ff5565_23 (e : Evidence) :
    applyRule check_296239ff5565_23 e = result check_296239ff5565_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_296239ff5565_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_296239ff5565_23.response = .yes :=
  triggered_iff check_296239ff5565_23 e
example : tests check_296239ff5565_23 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第二十五条（节选）　未经验收或者验收不合格的，不得进入下道工序施工。
完整前件与禁止分支
-/
def check_296239ff5565_25 : Rule :=
  ⟨"未经验收或者验收不合格的", "不得进入下道工序施工", .ban⟩
theorem rule_296239ff5565_25 (e : Evidence) :
    applyRule check_296239ff5565_25 e = result check_296239ff5565_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_296239ff5565_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_296239ff5565_25.response = .yes :=
  triggered_iff check_296239ff5565_25 e
example : tests check_296239ff5565_25 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第十七条（节选）　凡没有国家标准或者行业标准的，自治区农业机械化主管部门应当会同市场监督管理部门，制定农业机械产品质量、维修质量、作业质量等地方标准。
完整前件与应办分支
-/
def check_1feeab2ab626_17 : Rule :=
  ⟨"凡没有国家标准或者行业标准的", "自治区农业机械化主管部门应当会同市场监督管理部门，制定农业机械产品质量、维修质量、作业质量等地方标准", .duty⟩
theorem rule_1feeab2ab626_17 (e : Evidence) :
    applyRule check_1feeab2ab626_17 e = result check_1feeab2ab626_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1feeab2ab626_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1feeab2ab626_17.response = .yes :=
  triggered_iff check_1feeab2ab626_17 e
example : tests check_1feeab2ab626_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第三条（节选）　驾驶、操作拖拉机、联合收割机上道路行驶的，适用道路交通安全法律法规。
完整前件与适用依据分支
-/
def check_b1ab13f06661_3 : Rule :=
  ⟨"驾驶、操作拖拉机、联合收割机上道路行驶的", "适用道路交通安全法律法规", .referral⟩
theorem rule_b1ab13f06661_3 (e : Evidence) :
    applyRule check_b1ab13f06661_3 e = result check_b1ab13f06661_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b1ab13f06661_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b1ab13f06661_3.response = .yes :=
  triggered_iff check_b1ab13f06661_3 e
example : tests check_b1ab13f06661_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区农田水利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019637e81e0d139e
原文节选
第十三条（节选）　农村土地承包经营权依法流转的，应当同时明确该土地上农田水利工程的运行维护主体。
完整前件与应办分支
-/
def check_9c89897a85b7_13 : Rule :=
  ⟨"农村土地承包经营权依法流转的", "应当同时明确该土地上农田水利工程的运行维护主体", .duty⟩
theorem rule_9c89897a85b7_13 (e : Evidence) :
    applyRule check_9c89897a85b7_13 e = result check_9c89897a85b7_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9c89897a85b7_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9c89897a85b7_13.response = .yes :=
  triggered_iff check_9c89897a85b7_13 e
example : tests check_9c89897a85b7_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第二十条（节选）　县、不设区的市、市辖区某些少数民族的代表，如在县级人民代表大会代表总数中所占比例比上一届下降较多的，可以报经自治区人民代表大会常务委员会批准，予以适当调整。
完整前件与可选分支
-/
def check_2661f2031802_20 : Rule :=
  ⟨"县、不设区的市、市辖区某些少数民族的代表，如在县级人民代表大会代表总数中所占比例比上一届下降较多的", "可以报经自治区人民代表大会常务委员会批准，予以适当调整", .option⟩
theorem rule_2661f2031802_20 (e : Evidence) :
    applyRule check_2661f2031802_20 e = result check_2661f2031802_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2661f2031802_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2661f2031802_20.response = .yes :=
  triggered_iff check_2661f2031802_20 e
example : tests check_2661f2031802_20 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第四十二条（节选）　选民是文盲或者残疾不能写选票的，可以委托其信任的人代写。
完整前件与可选分支
-/
def check_2661f2031802_42 : Rule :=
  ⟨"选民是文盲或者残疾不能写选票的", "可以委托其信任的人代写", .option⟩
theorem rule_2661f2031802_42 (e : Evidence) :
    applyRule check_2661f2031802_42 e = result check_2661f2031802_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2661f2031802_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2661f2031802_42.response = .yes :=
  triggered_iff check_2661f2031802_42 e
example : tests check_2661f2031802_42 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第三条（节选）　法律、行政法规另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_5d7268523e8a_3 : Rule :=
  ⟨"法律、行政法规另有规定的", "从其规定", .referral⟩
theorem rule_5d7268523e8a_3 (e : Evidence) :
    applyRule check_5d7268523e8a_3 e = result check_5d7268523e8a_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5d7268523e8a_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5d7268523e8a_3.response = .yes :=
  triggered_iff check_5d7268523e8a_3 e
example : tests check_5d7268523e8a_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第二十六条（节选）　发展规划草案未经衔接协调、征求意见以及专家论证的，不得报送审核、批准。
完整前件与禁止分支
-/
def check_5d7268523e8a_26 : Rule :=
  ⟨"发展规划草案未经衔接协调、征求意见以及专家论证的", "不得报送审核、批准", .ban⟩
theorem rule_5d7268523e8a_26 (e : Evidence) :
    applyRule check_5d7268523e8a_26 e = result check_5d7268523e8a_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5d7268523e8a_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5d7268523e8a_26.response = .yes :=
  triggered_iff check_5d7268523e8a_26 e
example : tests check_5d7268523e8a_26 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第二十七条（节选）　编制发展规划草案，依法需要组织环境影响评价的，发展规划编制部门应当组织环境影响评价，编写有关环境影响篇章、说明或者报告书。
完整前件与应办分支
-/
def check_5d7268523e8a_27 : Rule :=
  ⟨"编制发展规划草案，依法需要组织环境影响评价的", "发展规划编制部门应当组织环境影响评价，编写有关环境影响篇章、说明或者报告书", .duty⟩
theorem rule_5d7268523e8a_27 (e : Evidence) :
    applyRule check_5d7268523e8a_27 e = result check_5d7268523e8a_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5d7268523e8a_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5d7268523e8a_27.response = .yes :=
  triggered_iff check_5d7268523e8a_27 e
example : tests check_5d7268523e8a_27 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第四十条（节选）　专项规划与总体规划相抵触的，本级人民政府应当责成专项规划编制部门予以修改或者重新制定。
完整前件与应办分支
-/
def check_5d7268523e8a_40 : Rule :=
  ⟨"专项规划与总体规划相抵触的", "本级人民政府应当责成专项规划编制部门予以修改或者重新制定", .duty⟩
theorem rule_5d7268523e8a_40 (e : Evidence) :
    applyRule check_5d7268523e8a_40 e = result check_5d7268523e8a_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5d7268523e8a_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5d7268523e8a_40.response = .yes :=
  triggered_iff check_5d7268523e8a_40 e
example : tests check_5d7268523e8a_40 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第二十三条（节选）　有效期届满需要延续的，司法鉴定机构、司法鉴定人应当在有效期届满三十日前向原负责登记的司法行政部门提出延续申请。
完整前件与应办分支
-/
def check_4a59f2d6ac94_23 : Rule :=
  ⟨"有效期届满需要延续的", "司法鉴定机构、司法鉴定人应当在有效期届满三十日前向原负责登记的司法行政部门提出延续申请", .duty⟩
theorem rule_4a59f2d6ac94_23 (e : Evidence) :
    applyRule check_4a59f2d6ac94_23 e = result check_4a59f2d6ac94_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a59f2d6ac94_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a59f2d6ac94_23.response = .yes :=
  triggered_iff check_4a59f2d6ac94_23 e
example : tests check_4a59f2d6ac94_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第三十一条（节选）　干预司法鉴定活动可能造成严重后果的，司法鉴定机构或者司法鉴定人应当直接向司法行政部门报告。
完整前件与应办分支
-/
def check_4a59f2d6ac94_31 : Rule :=
  ⟨"干预司法鉴定活动可能造成严重后果的", "司法鉴定机构或者司法鉴定人应当直接向司法行政部门报告", .duty⟩
theorem rule_4a59f2d6ac94_31 (e : Evidence) :
    applyRule check_4a59f2d6ac94_31 e = result check_4a59f2d6ac94_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a59f2d6ac94_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a59f2d6ac94_31.response = .yes :=
  triggered_iff check_4a59f2d6ac94_31 e
example : tests check_4a59f2d6ac94_31 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第三十三条（节选）　委托人委托司法鉴定的，应当向司法鉴定机构提供真实、完整、充分的鉴定材料，并对鉴定材料的真实性、合法性负责。
完整前件与应办分支
-/
def check_4a59f2d6ac94_33 : Rule :=
  ⟨"委托人委托司法鉴定的", "应当向司法鉴定机构提供真实、完整、充分的鉴定材料，并对鉴定材料的真实性、合法性负责", .duty⟩
theorem rule_4a59f2d6ac94_33 (e : Evidence) :
    applyRule check_4a59f2d6ac94_33 e = result check_4a59f2d6ac94_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a59f2d6ac94_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a59f2d6ac94_33.response = .yes :=
  triggered_iff check_4a59f2d6ac94_33 e
example : tests check_4a59f2d6ac94_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第三十七条（节选）　没有国家标准、行业标准和技术规范，需要采用专业领域多数专家认可的技术方法的，实施鉴定前应当书面告知委托人相关原理、风险等情况，并征得其书面同意。
完整前件与应办分支
-/
def check_4a59f2d6ac94_37 : Rule :=
  ⟨"没有国家标准、行业标准和技术规范，需要采用专业领域多数专家认可的技术方法的", "实施鉴定前应当书面告知委托人相关原理、风险等情况，并征得其书面同意", .duty⟩
theorem rule_4a59f2d6ac94_37 (e : Evidence) :
    applyRule check_4a59f2d6ac94_37 e = result check_4a59f2d6ac94_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a59f2d6ac94_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a59f2d6ac94_37.response = .yes :=
  triggered_iff check_4a59f2d6ac94_37 e
example : tests check_4a59f2d6ac94_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第五十五条（节选）　办案机关委托司法鉴定的，应当及时将鉴定人出庭情况、司法鉴定意见采信情况等相关信息共享到司法鉴定管理系统。
完整前件与应办分支
-/
def check_4a59f2d6ac94_55 : Rule :=
  ⟨"办案机关委托司法鉴定的", "应当及时将鉴定人出庭情况、司法鉴定意见采信情况等相关信息共享到司法鉴定管理系统", .duty⟩
theorem rule_4a59f2d6ac94_55 (e : Evidence) :
    applyRule check_4a59f2d6ac94_55 e = result check_4a59f2d6ac94_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a59f2d6ac94_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a59f2d6ac94_55.response = .yes :=
  triggered_iff check_4a59f2d6ac94_55 e
example : tests check_4a59f2d6ac94_55 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第十七条（节选）　人大常委会收到对本级人民政府工作部门制定的规范性文件提出审查要求、审查建议的，可以开展审查，或者移送本级人民政府审查。
完整前件与可选分支
-/
def check_b10fe4d451d5_17 : Rule :=
  ⟨"人大常委会收到对本级人民政府工作部门制定的规范性文件提出审查要求、审查建议的", "可以开展审查，或者移送本级人民政府审查", .option⟩
theorem rule_b10fe4d451d5_17 (e : Evidence) :
    applyRule check_b10fe4d451d5_17 e = result check_b10fe4d451d5_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b10fe4d451d5_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b10fe4d451d5_17.response = .yes :=
  triggered_iff check_b10fe4d451d5_17 e
example : tests check_b10fe4d451d5_17 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第二十九条（节选）　备案审查工作机构、人大有关专门委员会或者常务委员会有关工作机构对规范性文件进行审查，存在较大意见分歧的，应当进行沟通研究。
完整前件与应办分支
-/
def check_b10fe4d451d5_29 : Rule :=
  ⟨"备案审查工作机构、人大有关专门委员会或者常务委员会有关工作机构对规范性文件进行审查，存在较大意见分歧的", "应当进行沟通研究", .duty⟩
theorem rule_b10fe4d451d5_29 (e : Evidence) :
    applyRule check_b10fe4d451d5_29 e = result check_b10fe4d451d5_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b10fe4d451d5_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b10fe4d451d5_29.response = .yes :=
  triggered_iff check_b10fe4d451d5_29 e
example : tests check_b10fe4d451d5_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第三十三条（节选）　制定机关同意修改或者废止规范性文件的，应当提出书面处理计划。
完整前件与应办分支
-/
def check_b10fe4d451d5_33 : Rule :=
  ⟨"制定机关同意修改或者废止规范性文件的", "应当提出书面处理计划", .duty⟩
theorem rule_b10fe4d451d5_33 (e : Evidence) :
    applyRule check_b10fe4d451d5_33 e = result check_b10fe4d451d5_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b10fe4d451d5_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b10fe4d451d5_33.response = .yes :=
  triggered_iff check_b10fe4d451d5_33 e
example : tests check_b10fe4d451d5_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第三十四条（节选）　经与制定机关沟通，不能形成一致意见的，备案审查工作机构可以提出建议修改或者废止规范性文件的书面审查意见，发函督促制定机关在三十日内提出书面处理意见。
完整前件与可选分支
-/
def check_b10fe4d451d5_34 : Rule :=
  ⟨"经与制定机关沟通，不能形成一致意见的", "备案审查工作机构可以提出建议修改或者废止规范性文件的书面审查意见，发函督促制定机关在三十日内提出书面处理意见", .option⟩
theorem rule_b10fe4d451d5_34 (e : Evidence) :
    applyRule check_b10fe4d451d5_34 e = result check_b10fe4d451d5_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b10fe4d451d5_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b10fe4d451d5_34.response = .yes :=
  triggered_iff check_b10fe4d451d5_34 e
example : tests check_b10fe4d451d5_34 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第三十七条（节选）　经函告制定机关仍不改正的，人大常委会可以决定对不适当的规范性文件依法予以撤销，并向社会公布。
完整前件与可选分支
-/
def check_b10fe4d451d5_37 : Rule :=
  ⟨"经函告制定机关仍不改正的", "人大常委会可以决定对不适当的规范性文件依法予以撤销，并向社会公布", .option⟩
theorem rule_b10fe4d451d5_37 (e : Evidence) :
    applyRule check_b10fe4d451d5_37 e = result check_b10fe4d451d5_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b10fe4d451d5_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b10fe4d451d5_37.response = .yes :=
  triggered_iff check_b10fe4d451d5_37 e
example : tests check_b10fe4d451d5_37 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第三十八条（节选）　规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的，制定机关应当及时修改或者废止。
完整前件与应办分支
-/
def check_b10fe4d451d5_38 : Rule :=
  ⟨"规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的", "制定机关应当及时修改或者废止", .duty⟩
theorem rule_b10fe4d451d5_38 (e : Evidence) :
    applyRule check_b10fe4d451d5_38 e = result check_b10fe4d451d5_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b10fe4d451d5_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b10fe4d451d5_38.response = .yes :=
  triggered_iff check_b10fe4d451d5_38 e
example : tests check_b10fe4d451d5_38 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第四十一条（节选）　对移送的规范性文件开展审查的，备案审查工作机构应当及时将存在问题的规范性文件的审查结果反馈制定机关和移送机关。
完整前件与应办分支
-/
def check_b10fe4d451d5_41 : Rule :=
  ⟨"对移送的规范性文件开展审查的", "备案审查工作机构应当及时将存在问题的规范性文件的审查结果反馈制定机关和移送机关", .duty⟩
theorem rule_b10fe4d451d5_41 (e : Evidence) :
    applyRule check_b10fe4d451d5_41 e = result check_b10fe4d451d5_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b10fe4d451d5_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b10fe4d451d5_41.response = .yes :=
  triggered_iff check_b10fe4d451d5_41 e
example : tests check_b10fe4d451d5_41 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第五十一条（节选）　监察委员会、人民法院、人民检察院在办理案件中发现有关规范性文件不合法的，可以向制定机关提出监察建议、司法建议、检察建议，并抄送接受规范性文件备案的人大常委会。
完整前件与可选分支
-/
def check_b10fe4d451d5_51 : Rule :=
  ⟨"监察委员会、人民法院、人民检察院在办理案件中发现有关规范性文件不合法的", "可以向制定机关提出监察建议、司法建议、检察建议，并抄送接受规范性文件备案的人大常委会", .option⟩
theorem rule_b10fe4d451d5_51 (e : Evidence) :
    applyRule check_b10fe4d451d5_51 e = result check_b10fe4d451d5_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b10fe4d451d5_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b10fe4d451d5_51.response = .yes :=
  triggered_iff check_b10fe4d451d5_51 e
example : tests check_b10fe4d451d5_51 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第二十六条（节选）　商品销售价格和服务收费标准国家有规定的，依照规定执行。
完整前件与适用依据分支
-/
def check_d1a373923578_26 : Rule :=
  ⟨"商品销售价格和服务收费标准国家有规定的", "依照规定执行", .referral⟩
theorem rule_d1a373923578_26 (e : Evidence) :
    applyRule check_d1a373923578_26 e = result check_d1a373923578_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d1a373923578_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d1a373923578_26.response = .yes :=
  triggered_iff check_d1a373923578_26 e
example : tests check_d1a373923578_26 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区国家建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115d2d9a2e4c
原文节选
第十条（节选）　社会中介机构在审计过程中发现建设单位有违法、违纪问题的，应当向审计机关、有关行政主管部门报告。
完整前件与应办分支
-/
def check_4d7b8990ed61_10 : Rule :=
  ⟨"社会中介机构在审计过程中发现建设单位有违法、违纪问题的", "应当向审计机关、有关行政主管部门报告", .duty⟩
theorem rule_4d7b8990ed61_10 (e : Evidence) :
    applyRule check_4d7b8990ed61_10 e = result check_4d7b8990ed61_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4d7b8990ed61_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4d7b8990ed61_10.response = .yes :=
  triggered_iff check_4d7b8990ed61_10 e
example : tests check_4d7b8990ed61_10 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第二十三条（节选）　对地下水资源保护与利用的管控措施执行不力、导致地下水超采状况加重的，自治区人民政府水行政主管部门可以约谈该地区人民政府（行政公署）的主要负责人，要求其采取措施及时整改。
完整前件与可选分支
-/
def check_3eeed51b503f_23 : Rule :=
  ⟨"对地下水资源保护与利用的管控措施执行不力、导致地下水超采状况加重的", "自治区人民政府水行政主管部门可以约谈该地区人民政府（行政公署）的主要负责人，要求其采取措施及时整改", .option⟩
theorem rule_3eeed51b503f_23 (e : Evidence) :
    applyRule check_3eeed51b503f_23 e = result check_3eeed51b503f_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3eeed51b503f_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3eeed51b503f_23.response = .yes :=
  triggered_iff check_3eeed51b503f_23 e
example : tests check_3eeed51b503f_23 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第三十条（节选）　坎儿井需要延伸涉及相邻方的，应当协商一致。
完整前件与应办分支
-/
def check_b4af8d981ad3_30 : Rule :=
  ⟨"坎儿井需要延伸涉及相邻方的", "应当协商一致", .duty⟩
theorem rule_b4af8d981ad3_30 (e : Evidence) :
    applyRule check_b4af8d981ad3_30 e = result check_b4af8d981ad3_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b4af8d981ad3_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b4af8d981ad3_30.response = .yes :=
  triggered_iff check_b4af8d981ad3_30 e
example : tests check_b4af8d981ad3_30 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第二十条（节选）　登记机构作出延长登记时限、暂缓登记或者不予登记决定的，应当将作出决定的事实、理由书面告知登记申请人及有关当事人。
完整前件与应办分支
-/
def check_9305dbd0e8f0_20 : Rule :=
  ⟨"登记机构作出延长登记时限、暂缓登记或者不予登记决定的", "应当将作出决定的事实、理由书面告知登记申请人及有关当事人", .duty⟩
theorem rule_9305dbd0e8f0_20 (e : Evidence) :
    applyRule check_9305dbd0e8f0_20 e = result check_9305dbd0e8f0_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9305dbd0e8f0_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9305dbd0e8f0_20.response = .yes :=
  triggered_iff check_9305dbd0e8f0_20 e
example : tests check_9305dbd0e8f0_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第三十四条（节选）　登记机构经审查予以办理初始登记的，应当按照房屋权属登记簿记载向房屋权利人发放《房屋所有权证》。
完整前件与应办分支
-/
def check_9305dbd0e8f0_34 : Rule :=
  ⟨"登记机构经审查予以办理初始登记的", "应当按照房屋权属登记簿记载向房屋权利人发放《房屋所有权证》", .duty⟩
theorem rule_9305dbd0e8f0_34 (e : Evidence) :
    applyRule check_9305dbd0e8f0_34 e = result check_9305dbd0e8f0_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9305dbd0e8f0_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9305dbd0e8f0_34.response = .yes :=
  triggered_iff check_9305dbd0e8f0_34 e
example : tests check_9305dbd0e8f0_34 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第三十五条（节选）　房屋因买卖、交换、赠与、遗赠、继承、分割、合并、裁决等原因致使其权属发生转移的，房屋权利人与相关权利人应当在法律文件生效或者法律事实发生之日起90日内，向登记机构申请办理转移登记。
完整前件与应办分支
-/
def check_9305dbd0e8f0_35 : Rule :=
  ⟨"房屋因买卖、交换、赠与、遗赠、继承、分割、合并、裁决等原因致使其权属发生转移的", "房屋权利人与相关权利人应当在法律文件生效或者法律事实发生之日起90日内，向登记机构申请办理转移登记", .duty⟩
theorem rule_9305dbd0e8f0_35 (e : Evidence) :
    applyRule check_9305dbd0e8f0_35 e = result check_9305dbd0e8f0_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9305dbd0e8f0_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9305dbd0e8f0_35.response = .yes :=
  triggered_iff check_9305dbd0e8f0_35 e
example : tests check_9305dbd0e8f0_35 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第四十一条（节选）　以尚未建成的房屋设定抵押的，应当提交房屋预售许可文件。
完整前件与应办分支
-/
def check_9305dbd0e8f0_41 : Rule :=
  ⟨"以尚未建成的房屋设定抵押的", "应当提交房屋预售许可文件", .duty⟩
theorem rule_9305dbd0e8f0_41 (e : Evidence) :
    applyRule check_9305dbd0e8f0_41 e = result check_9305dbd0e8f0_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9305dbd0e8f0_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9305dbd0e8f0_41.response = .yes :=
  triggered_iff check_9305dbd0e8f0_41 e
example : tests check_9305dbd0e8f0_41 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第五十二条（节选）　房屋利害关系人，对房屋权属登记簿记载事项有异议的，可以依照法律规定持相关证据向登记机构提出书面申请，办理异议登记。
完整前件与可选分支
-/
def check_9305dbd0e8f0_52 : Rule :=
  ⟨"房屋利害关系人，对房屋权属登记簿记载事项有异议的", "可以依照法律规定持相关证据向登记机构提出书面申请，办理异议登记", .option⟩
theorem rule_9305dbd0e8f0_52 (e : Evidence) :
    applyRule check_9305dbd0e8f0_52 e = result check_9305dbd0e8f0_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9305dbd0e8f0_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9305dbd0e8f0_52.response = .yes :=
  triggered_iff check_9305dbd0e8f0_52 e
example : tests check_9305dbd0e8f0_52 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第五十四条（节选）　申请人就异议登记事项提起诉讼的，登记机构可以延长异议登记的有效期。
完整前件与可选分支
-/
def check_9305dbd0e8f0_54 : Rule :=
  ⟨"申请人就异议登记事项提起诉讼的", "登记机构可以延长异议登记的有效期", .option⟩
theorem rule_9305dbd0e8f0_54 (e : Evidence) :
    applyRule check_9305dbd0e8f0_54 e = result check_9305dbd0e8f0_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9305dbd0e8f0_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9305dbd0e8f0_54.response = .yes :=
  triggered_iff check_9305dbd0e8f0_54 e
example : tests check_9305dbd0e8f0_54 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第五十七条（节选）　有关国家机关告知登记机构办理限制处分登记的，应当提交作为执行依据的法律文件和书面协助执行通知书。
完整前件与应办分支
-/
def check_9305dbd0e8f0_57 : Rule :=
  ⟨"有关国家机关告知登记机构办理限制处分登记的", "应当提交作为执行依据的法律文件和书面协助执行通知书", .duty⟩
theorem rule_9305dbd0e8f0_57 (e : Evidence) :
    applyRule check_9305dbd0e8f0_57 e = result check_9305dbd0e8f0_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9305dbd0e8f0_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9305dbd0e8f0_57.response = .yes :=
  triggered_iff check_9305dbd0e8f0_57 e
example : tests check_9305dbd0e8f0_57 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第五十九条（节选）　登记机构收到有关国家机关告知解除限制处分登记的有关文件的，应当即时解除限制处分登记。
完整前件与应办分支
-/
def check_9305dbd0e8f0_59 : Rule :=
  ⟨"登记机构收到有关国家机关告知解除限制处分登记的有关文件的", "应当即时解除限制处分登记", .duty⟩
theorem rule_9305dbd0e8f0_59 (e : Evidence) :
    applyRule check_9305dbd0e8f0_59 e = result check_9305dbd0e8f0_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9305dbd0e8f0_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9305dbd0e8f0_59.response = .yes :=
  triggered_iff check_9305dbd0e8f0_59 e
example : tests check_9305dbd0e8f0_59 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第十八条（节选）　热用户未与供热单位签订供用热力合同，供热单位已经向热用户履行主要供热义务，热用户接受的，应当支付热费。
完整前件与应办分支
-/
def check_ce80f8961a30_18 : Rule :=
  ⟨"热用户未与供热单位签订供用热力合同，供热单位已经向热用户履行主要供热义务，热用户接受的", "应当支付热费", .duty⟩
theorem rule_ce80f8961a30_18 (e : Evidence) :
    applyRule check_ce80f8961a30_18 e = result check_ce80f8961a30_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ce80f8961a30_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ce80f8961a30_18.response = .yes :=
  triggered_iff check_ce80f8961a30_18 e
example : tests check_ce80f8961a30_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第三十三条（节选）　国家另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_75d4392dc205_33 : Rule :=
  ⟨"国家另有规定的", "从其规定", .referral⟩
theorem rule_75d4392dc205_33 (e : Evidence) :
    applyRule check_75d4392dc205_33 e = result check_75d4392dc205_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_75d4392dc205_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_75d4392dc205_33.response = .yes :=
  triggered_iff check_75d4392dc205_33 e
example : tests check_75d4392dc205_33 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第三十四条（节选）　生活垃圾收集、运输单位发现生活垃圾分类投放管理责任人交运的生活垃圾未按规定分类的，应当及时向所在地人民政府环境卫生主管部门报告。
完整前件与应办分支
-/
def check_75d4392dc205_34 : Rule :=
  ⟨"生活垃圾收集、运输单位发现生活垃圾分类投放管理责任人交运的生活垃圾未按规定分类的", "应当及时向所在地人民政府环境卫生主管部门报告", .duty⟩
theorem rule_75d4392dc205_34 (e : Evidence) :
    applyRule check_75d4392dc205_34 e = result check_75d4392dc205_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_75d4392dc205_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_75d4392dc205_34.response = .yes :=
  triggered_iff check_75d4392dc205_34 e
example : tests check_75d4392dc205_34 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第三十二条（节选）　已建成的，应当逐步搬迁或者升级改造。
完整前件与应办分支
-/
def check_651d17aa03ad_32 : Rule :=
  ⟨"已建成的", "应当逐步搬迁或者升级改造", .duty⟩
theorem rule_651d17aa03ad_32 (e : Evidence) :
    applyRule check_651d17aa03ad_32 e = result check_651d17aa03ad_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_651d17aa03ad_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_651d17aa03ad_32.response = .yes :=
  triggered_iff check_651d17aa03ad_32 e
example : tests check_651d17aa03ad_32 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第五十七条（节选）　建设项目可能对相邻行政区域的大气环境造成不良影响的，重点区域内的州、市（地）、县（市、区）人民政府（行政公署）与兵团所属师、团应当相互征求意见。
完整前件与应办分支
-/
def check_651d17aa03ad_57 : Rule :=
  ⟨"建设项目可能对相邻行政区域的大气环境造成不良影响的", "重点区域内的州、市（地）、县（市、区）人民政府（行政公署）与兵团所属师、团应当相互征求意见", .duty⟩
theorem rule_651d17aa03ad_57 (e : Evidence) :
    applyRule check_651d17aa03ad_57 e = result check_651d17aa03ad_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_651d17aa03ad_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_651d17aa03ad_57.response = .yes :=
  triggered_iff check_651d17aa03ad_57 e
example : tests check_651d17aa03ad_57 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第二十一条（节选）　在天山自然遗产地缓冲区内进行开发、建设、生产、经营等活动的，应当确保自然遗产价值不因人为活动受到不良影响。
完整前件与应办分支
-/
def check_9ad033b7f82c_21 : Rule :=
  ⟨"在天山自然遗产地缓冲区内进行开发、建设、生产、经营等活动的", "应当确保自然遗产价值不因人为活动受到不良影响", .duty⟩
theorem rule_9ad033b7f82c_21 (e : Evidence) :
    applyRule check_9ad033b7f82c_21 e = result check_9ad033b7f82c_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9ad033b7f82c_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9ad033b7f82c_21.response = .yes :=
  triggered_iff check_9ad033b7f82c_21 e
example : tests check_9ad033b7f82c_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第二十三条（节选）　采用特许经营选择投资者的，天山自然遗产地的州、市、县（市）人民政府、地区行政公署应当报自治区人民政府批准。
完整前件与应办分支
-/
def check_9ad033b7f82c_23 : Rule :=
  ⟨"采用特许经营选择投资者的", "天山自然遗产地的州、市、县（市）人民政府、地区行政公署应当报自治区人民政府批准", .duty⟩
theorem rule_9ad033b7f82c_23 (e : Evidence) :
    applyRule check_9ad033b7f82c_23 e = result check_9ad033b7f82c_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9ad033b7f82c_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9ad033b7f82c_23.response = .yes :=
  triggered_iff check_9ad033b7f82c_23 e
example : tests check_9ad033b7f82c_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第二十九条（节选）　没有国家标准和地方标准的，乳制品生产企业应当制定、执行企业标准，并报自治区卫生行政主管部门备案。
完整前件与应办分支
-/
def check_501be4bbe817_29 : Rule :=
  ⟨"没有国家标准和地方标准的", "乳制品生产企业应当制定、执行企业标准，并报自治区卫生行政主管部门备案", .duty⟩
theorem rule_501be4bbe817_29 (e : Evidence) :
    applyRule check_501be4bbe817_29 e = result check_501be4bbe817_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_501be4bbe817_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_501be4bbe817_29.response = .yes :=
  triggered_iff check_501be4bbe817_29 e
example : tests check_501be4bbe817_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第三十三条（节选）　从事乳制品销售的，应当依法取得工商等部门核发的有关证照。
完整前件与应办分支
-/
def check_501be4bbe817_33 : Rule :=
  ⟨"从事乳制品销售的", "应当依法取得工商等部门核发的有关证照", .duty⟩
theorem rule_501be4bbe817_33 (e : Evidence) :
    applyRule check_501be4bbe817_33 e = result check_501be4bbe817_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_501be4bbe817_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_501be4bbe817_33.response = .yes :=
  triggered_iff check_501be4bbe817_33 e
example : tests check_501be4bbe817_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第二十七条（节选）　女方因抚育子女、照料老人、协助男方工作等负担较多家庭义务的，有权在离婚时要求男方予以补偿。
完整前件与行权分支
-/
def check_6f3e0f6994b1_27 : Rule :=
  ⟨"女方因抚育子女、照料老人、协助男方工作等负担较多家庭义务的", "有权在离婚时要求男方予以补偿", .right⟩
theorem rule_6f3e0f6994b1_27 (e : Evidence) :
    applyRule check_6f3e0f6994b1_27 e = result check_6f3e0f6994b1_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6f3e0f6994b1_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6f3e0f6994b1_27.response = .yes :=
  triggered_iff check_6f3e0f6994b1_27 e
example : tests check_6f3e0f6994b1_27 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第二十四条（节选）　宗教活动场所终止或者变更登记内容的，应当到原登记管理机关办理相应的注销或者变更登记手续。
完整前件与应办分支
-/
def check_bffa01816302_24 : Rule :=
  ⟨"宗教活动场所终止或者变更登记内容的", "应当到原登记管理机关办理相应的注销或者变更登记手续", .duty⟩
theorem rule_bffa01816302_24 (e : Evidence) :
    applyRule check_bffa01816302_24 e = result check_bffa01816302_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bffa01816302_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bffa01816302_24.response = .yes :=
  triggered_iff check_bffa01816302_24 e
example : tests check_bffa01816302_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第二十一条（节选）　未取得认可文件的，建设行政主管部门不予办理工程竣工验收备案手续。
完整前件与排除分支
-/
def check_5696afbbb09f_21 : Rule :=
  ⟨"未取得认可文件的", "建设行政主管部门不予办理工程竣工验收备案手续", .exclusion⟩
theorem rule_5696afbbb09f_21 (e : Evidence) :
    applyRule check_5696afbbb09f_21 e = result check_5696afbbb09f_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5696afbbb09f_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5696afbbb09f_21.response = .yes :=
  triggered_iff check_5696afbbb09f_21 e
example : tests check_5696afbbb09f_21 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第二十五条（节选）　法律、行政法规另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_5696afbbb09f_25 : Rule :=
  ⟨"法律、行政法规另有规定的", "从其规定", .referral⟩
theorem rule_5696afbbb09f_25 (e : Evidence) :
    applyRule check_5696afbbb09f_25 e = result check_5696afbbb09f_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5696afbbb09f_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5696afbbb09f_25.response = .yes :=
  triggered_iff check_5696afbbb09f_25 e
example : tests check_5696afbbb09f_25 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第六条（节选）　新建、改建、扩建专用公路延伸至疆外的，自治区人民政府发展和改革主管部门在审批或者核准前应当征求同级交通运输主管部门的意见。
完整前件与应办分支
-/
def check_abedd4760fa5_6 : Rule :=
  ⟨"新建、改建、扩建专用公路延伸至疆外的", "自治区人民政府发展和改革主管部门在审批或者核准前应当征求同级交通运输主管部门的意见", .duty⟩
theorem rule_abedd4760fa5_6 (e : Evidence) :
    applyRule check_abedd4760fa5_6 e = result check_abedd4760fa5_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_abedd4760fa5_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_abedd4760fa5_6.response = .yes :=
  triggered_iff check_abedd4760fa5_6 e
example : tests check_abedd4760fa5_6 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第九条（节选）　规划建设铁路、渠道、渡槽、管线等各类设施涉及上跨、下穿或者并行于规划公路的，应当按照公路管理权限征求州、市（地）人民政府交通运输主管部门或者自治区人民政府交通运输主管部门意见。
完整前件与应办分支
-/
def check_abedd4760fa5_9 : Rule :=
  ⟨"规划建设铁路、渠道、渡槽、管线等各类设施涉及上跨、下穿或者并行于规划公路的", "应当按照公路管理权限征求州、市（地）人民政府交通运输主管部门或者自治区人民政府交通运输主管部门意见", .duty⟩
theorem rule_abedd4760fa5_9 (e : Evidence) :
    applyRule check_abedd4760fa5_9 e = result check_abedd4760fa5_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_abedd4760fa5_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_abedd4760fa5_9.response = .yes :=
  triggered_iff check_abedd4760fa5_9 e
example : tests check_abedd4760fa5_9 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第十八条（节选）　公路养护作业用地以及因养护需要挖砂、采石、取土、取水的，应当依法办理相关手续。
完整前件与应办分支
-/
def check_abedd4760fa5_18 : Rule :=
  ⟨"公路养护作业用地以及因养护需要挖砂、采石、取土、取水的", "应当依法办理相关手续", .duty⟩
theorem rule_abedd4760fa5_18 (e : Evidence) :
    applyRule check_abedd4760fa5_18 e = result check_abedd4760fa5_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_abedd4760fa5_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_abedd4760fa5_18.response = .yes :=
  triggered_iff check_abedd4760fa5_18 e
example : tests check_abedd4760fa5_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第九条（节选）　对于因村民居住分散或者人户分离等原因无法集中公示的，发包方应当采取公告或者其他方式告知，保障有关人员的知情权。
完整前件与应办分支
-/
def check_1a0bd231b1a7_9 : Rule :=
  ⟨"对于因村民居住分散或者人户分离等原因无法集中公示的", "发包方应当采取公告或者其他方式告知，保障有关人员的知情权", .duty⟩
theorem rule_1a0bd231b1a7_9 (e : Evidence) :
    applyRule check_1a0bd231b1a7_9 e = result check_1a0bd231b1a7_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1a0bd231b1a7_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1a0bd231b1a7_9.response = .yes :=
  triggered_iff check_1a0bd231b1a7_9 e
example : tests check_1a0bd231b1a7_9 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第十四条（节选）　发包方同意承包方转让土地承包经营权的，应当在转让合同上签署同意意见并加盖公章。
完整前件与应办分支
-/
def check_1a0bd231b1a7_14 : Rule :=
  ⟨"发包方同意承包方转让土地承包经营权的", "应当在转让合同上签署同意意见并加盖公章", .duty⟩
theorem rule_1a0bd231b1a7_14 (e : Evidence) :
    applyRule check_1a0bd231b1a7_14 e = result check_1a0bd231b1a7_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1a0bd231b1a7_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1a0bd231b1a7_14.response = .yes :=
  triggered_iff check_1a0bd231b1a7_14 e
example : tests check_1a0bd231b1a7_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第十五条（节选）　不宜采取家庭承包方式的荒山、荒沟、荒丘、荒滩等农村土地，通过招标、拍卖、公开协商等方式向本集体经济组织以外的组织或者个人发包的，应当经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表的同意，并报乡（镇）人民政府批准。
完整前件与应办分支
-/
def check_1a0bd231b1a7_15 : Rule :=
  ⟨"不宜采取家庭承包方式的荒山、荒沟、荒丘、荒滩等农村土地，通过招标、拍卖、公开协商等方式向本集体经济组织以外的组织或者个人发包的", "应当经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表的同意，并报乡（镇）人民政府批准", .duty⟩
theorem rule_1a0bd231b1a7_15 (e : Evidence) :
    applyRule check_1a0bd231b1a7_15 e = result check_1a0bd231b1a7_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1a0bd231b1a7_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1a0bd231b1a7_15.response = .yes :=
  triggered_iff check_1a0bd231b1a7_15 e
example : tests check_1a0bd231b1a7_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第十六条（节选）　通过招标、拍卖、公开协商等方式承包的农村土地，依法登记取得权属证书的，可以依法采取出租、入股、抵押或者其他方式流转土地经营权。
完整前件与可选分支
-/
def check_1a0bd231b1a7_16 : Rule :=
  ⟨"通过招标、拍卖、公开协商等方式承包的农村土地，依法登记取得权属证书的", "可以依法采取出租、入股、抵押或者其他方式流转土地经营权", .option⟩
theorem rule_1a0bd231b1a7_16 (e : Evidence) :
    applyRule check_1a0bd231b1a7_16 e = result check_1a0bd231b1a7_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1a0bd231b1a7_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1a0bd231b1a7_16.response = .yes :=
  triggered_iff check_1a0bd231b1a7_16 e
example : tests check_1a0bd231b1a7_16 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第二十条（节选）　承包方自愿委托发包方、中介组织或者他人流转其土地经营权的，应当由承包方出具流转委托书。
完整前件与应办分支
-/
def check_1a0bd231b1a7_20 : Rule :=
  ⟨"承包方自愿委托发包方、中介组织或者他人流转其土地经营权的", "应当由承包方出具流转委托书", .duty⟩
theorem rule_1a0bd231b1a7_20 (e : Evidence) :
    applyRule check_1a0bd231b1a7_20 e = result check_1a0bd231b1a7_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1a0bd231b1a7_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1a0bd231b1a7_20.response = .yes :=
  triggered_iff check_1a0bd231b1a7_20 e
example : tests check_1a0bd231b1a7_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第二十三条（节选）　土地经营权流转期限为五年以上的，当事人可以向不动产登记机构申请土地经营权登记，办理权属证书。
完整前件与可选分支
-/
def check_1a0bd231b1a7_23 : Rule :=
  ⟨"土地经营权流转期限为五年以上的", "当事人可以向不动产登记机构申请土地经营权登记，办理权属证书", .option⟩
theorem rule_1a0bd231b1a7_23 (e : Evidence) :
    applyRule check_1a0bd231b1a7_23 e = result check_1a0bd231b1a7_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1a0bd231b1a7_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1a0bd231b1a7_23.response = .yes :=
  triggered_iff check_1a0bd231b1a7_23 e
example : tests check_1a0bd231b1a7_23 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第二十四条（节选）　经人民代表大会批准的预算，在执行中需要调整的，人民政府应当编制预算调整方案，提请本级人民代表大会常务委员会审查和批准。
完整前件与应办分支
-/
def check_6b08f83b555a_24 : Rule :=
  ⟨"经人民代表大会批准的预算，在执行中需要调整的", "人民政府应当编制预算调整方案，提请本级人民代表大会常务委员会审查和批准", .duty⟩
theorem rule_6b08f83b555a_24 (e : Evidence) :
    applyRule check_6b08f83b555a_24 e = result check_6b08f83b555a_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6b08f83b555a_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6b08f83b555a_24.response = .yes :=
  triggered_iff check_6b08f83b555a_24 e
example : tests check_6b08f83b555a_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第十七条（节选）　非农业建设经批准占用耕地的，设区的市、县（市）人民政府可以依法要求占用耕地的单位将所占用耕地耕作层的土壤剥离用于新开垦耕地、劣质地或者其他耕地的土壤改良。
完整前件与可选分支
-/
def check_07312b78c923_17 : Rule :=
  ⟨"非农业建设经批准占用耕地的", "设区的市、县（市）人民政府可以依法要求占用耕地的单位将所占用耕地耕作层的土壤剥离用于新开垦耕地、劣质地或者其他耕地的土壤改良", .option⟩
theorem rule_07312b78c923_17 (e : Evidence) :
    applyRule check_07312b78c923_17 e = result check_07312b78c923_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_07312b78c923_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_07312b78c923_17.response = .yes :=
  triggered_iff check_07312b78c923_17 e
example : tests check_07312b78c923_17 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第二十九条（节选）　征收土地申请经批准后，由设区的市、县（市）人民政府依法发布征收土地公告，对个别未达成征地补偿安置协议的，应当作出征地补偿安置决定并依法送达后，方可组织实施。
完整前件与应办分支
-/
def check_07312b78c923_29 : Rule :=
  ⟨"征收土地申请经批准后，由设区的市、县（市）人民政府依法发布征收土地公告，对个别未达成征地补偿安置协议的", "应当作出征地补偿安置决定并依法送达后，方可组织实施", .duty⟩
theorem rule_07312b78c923_29 (e : Evidence) :
    applyRule check_07312b78c923_29 e = result check_07312b78c923_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_07312b78c923_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_07312b78c923_29.response = .yes :=
  triggered_iff check_07312b78c923_29 e
example : tests check_07312b78c923_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第五十五条（节选）　拆分审批一次性开发国有未利用地的，由作出批准决定的人民政府或者上一级人民政府撤销审批决定。
完整前件与指定办理分支
-/
def check_07312b78c923_55 : Rule :=
  ⟨"拆分审批一次性开发国有未利用地的", "由作出批准决定的人民政府或者上一级人民政府撤销审批决定", .assignment⟩
theorem rule_07312b78c923_55 (e : Evidence) :
    applyRule check_07312b78c923_55 e = result check_07312b78c923_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_07312b78c923_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_07312b78c923_55.response = .yes :=
  triggered_iff check_07312b78c923_55 e
example : tests check_07312b78c923_55 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第十六条（节选）　城乡规划组织编制机关委托编制城乡规划的，应当按照国家和自治区有关规定采用招标或者其他竞争方式进行方案征选。
完整前件与应办分支
-/
def check_751548831eca_16 : Rule :=
  ⟨"城乡规划组织编制机关委托编制城乡规划的", "应当按照国家和自治区有关规定采用招标或者其他竞争方式进行方案征选", .duty⟩
theorem rule_751548831eca_16 (e : Evidence) :
    applyRule check_751548831eca_16 e = result check_751548831eca_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_751548831eca_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_751548831eca_16.response = .yes :=
  triggered_iff check_751548831eca_16 e
example : tests check_751548831eca_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第二十三条（节选）　城市、镇总体规划与自治区城镇体系规划、区域性城镇体系规划和跨区域专项规划不一致的，应当依法进行调整或者修改。
完整前件与应办分支
-/
def check_751548831eca_23 : Rule :=
  ⟨"城市、镇总体规划与自治区城镇体系规划、区域性城镇体系规划和跨区域专项规划不一致的", "应当依法进行调整或者修改", .duty⟩
theorem rule_751548831eca_23 (e : Evidence) :
    applyRule check_751548831eca_23 e = result check_751548831eca_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_751548831eca_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_751548831eca_23.response = .yes :=
  triggered_iff check_751548831eca_23 e
example : tests check_751548831eca_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第三十一条（节选）　选址意见书由自治区、州（市）人民政府、地区行政公署城乡规划行政主管部门核发的，项目所在地城市、县人民政府城乡规划行政主管部门应当提出初审意见，并附有关规划、地形图。
完整前件与应办分支
-/
def check_751548831eca_31 : Rule :=
  ⟨"选址意见书由自治区、州（市）人民政府、地区行政公署城乡规划行政主管部门核发的", "项目所在地城市、县人民政府城乡规划行政主管部门应当提出初审意见，并附有关规划、地形图", .duty⟩
theorem rule_751548831eca_31 (e : Evidence) :
    applyRule check_751548831eca_31 e = result check_751548831eca_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_751548831eca_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_751548831eca_31.response = .yes :=
  triggered_iff check_751548831eca_31 e
example : tests check_751548831eca_31 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第三十七条（节选）　经审查，设计方案符合控制性详细规划和本办法第三十六条所列规划条件的，由城市、县人民政府城乡规划行政主管部门或者自治区人民政府确定的镇人民政府核发建设工程规划许可证。
完整前件与指定办理分支
-/
def check_751548831eca_37 : Rule :=
  ⟨"经审查，设计方案符合控制性详细规划和本办法第三十六条所列规划条件的", "由城市、县人民政府城乡规划行政主管部门或者自治区人民政府确定的镇人民政府核发建设工程规划许可证", .assignment⟩
theorem rule_751548831eca_37 (e : Evidence) :
    applyRule check_751548831eca_37 e = result check_751548831eca_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_751548831eca_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_751548831eca_37.response = .yes :=
  triggered_iff check_751548831eca_37 e
example : tests check_751548831eca_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第四十九条（节选）　城乡规划行政主管部门审查建设工程规划许可申请时，发现申请事项直接关系他人重大利益，且在已经公布的控制性详细规划、修建性详细规划中未明确的，应当在建设工程所涉区域进行公告。
完整前件与应办分支
-/
def check_751548831eca_49 : Rule :=
  ⟨"城乡规划行政主管部门审查建设工程规划许可申请时，发现申请事项直接关系他人重大利益，且在已经公布的控制性详细规划、修建性详细规划中未明确的", "应当在建设工程所涉区域进行公告", .duty⟩
theorem rule_751548831eca_49 (e : Evidence) :
    applyRule check_751548831eca_49 e = result check_751548831eca_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_751548831eca_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_751548831eca_49.response = .yes :=
  triggered_iff check_751548831eca_49 e
example : tests check_751548831eca_49 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第五十五条（节选）　违反本办法规定实施就业歧视的，劳动者可以向人民法院提起诉讼。
完整前件与可选分支
-/
def check_b55d1ba6d076_55 : Rule :=
  ⟨"违反本办法规定实施就业歧视的", "劳动者可以向人民法院提起诉讼", .option⟩
theorem rule_b55d1ba6d076_55 (e : Evidence) :
    applyRule check_b55d1ba6d076_55 e = result check_b55d1ba6d076_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b55d1ba6d076_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b55d1ba6d076_55.response = .yes :=
  triggered_iff check_b55d1ba6d076_55 e
example : tests check_b55d1ba6d076_55 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第二十一条（节选）　对隐瞒不报、谎报或者拖延报告的，工会有权提请劳动安全卫生监察部门依法查处。
完整前件与行权分支
-/
def check_f78c1d920c4d_21 : Rule :=
  ⟨"对隐瞒不报、谎报或者拖延报告的", "工会有权提请劳动安全卫生监察部门依法查处", .right⟩
theorem rule_f78c1d920c4d_21 (e : Evidence) :
    applyRule check_f78c1d920c4d_21 e = result check_f78c1d920c4d_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f78c1d920c4d_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f78c1d920c4d_21.response = .yes :=
  triggered_iff check_f78c1d920c4d_21 e
example : tests check_f78c1d920c4d_21 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第三十条（节选）　因城市建设确需征迁、易地重建的，政府或者有关单位应当确保其迁建所需土地和资金补偿的落实。
完整前件与应办分支
-/
def check_f78c1d920c4d_30 : Rule :=
  ⟨"因城市建设确需征迁、易地重建的", "政府或者有关单位应当确保其迁建所需土地和资金补偿的落实", .duty⟩
theorem rule_f78c1d920c4d_30 (e : Evidence) :
    applyRule check_f78c1d920c4d_30 e = result check_f78c1d920c4d_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f78c1d920c4d_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f78c1d920c4d_30.response = .yes :=
  triggered_iff check_f78c1d920c4d_30 e
example : tests check_f78c1d920c4d_30 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第三十七条（节选）　本办法适用于自治区行政区域内的非公有制企业，《新疆维吾尔自治区非公有制企业工会条例》中有特别规定的，从其规定。
完整前件与适用依据分支
-/
def check_f78c1d920c4d_37 : Rule :=
  ⟨"本办法适用于自治区行政区域内的非公有制企业，《新疆维吾尔自治区非公有制企业工会条例》中有特别规定的", "从其规定", .referral⟩
theorem rule_f78c1d920c4d_37 (e : Evidence) :
    applyRule check_f78c1d920c4d_37 e = result check_f78c1d920c4d_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f78c1d920c4d_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f78c1d920c4d_37.response = .yes :=
  triggered_iff check_f78c1d920c4d_37 e
example : tests check_f78c1d920c4d_37 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50
原文节选
第二十条（节选）　归侨、侨眷职工离休、退休、退职后要求回原籍或者要求投亲靠友到外省、区（市）定居的，所在单位和有关部门应当协助办理有关手续。
完整前件与应办分支
-/
def check_cd8a871ed4fa_20 : Rule :=
  ⟨"归侨、侨眷职工离休、退休、退职后要求回原籍或者要求投亲靠友到外省、区（市）定居的", "所在单位和有关部门应当协助办理有关手续", .duty⟩
theorem rule_cd8a871ed4fa_20 (e : Evidence) :
    applyRule check_cd8a871ed4fa_20 e = result check_cd8a871ed4fa_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cd8a871ed4fa_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cd8a871ed4fa_20.response = .yes :=
  triggered_iff check_cd8a871ed4fa_20 e
example : tests check_cd8a871ed4fa_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
原文节选
第六条（节选）　而没有取得教师资格的人员，自本规定实施之日起３年内仍未取得教师资格的，应当调离教育教学岗位或者予以辞退。
完整前件与应办分支
-/
def check_9ed8dc006024_6 : Rule :=
  ⟨"而没有取得教师资格的人员，自本规定实施之日起３年内仍未取得教师资格的", "应当调离教育教学岗位或者予以辞退", .duty⟩
theorem rule_9ed8dc006024_6 (e : Evidence) :
    applyRule check_9ed8dc006024_6 e = result check_9ed8dc006024_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9ed8dc006024_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9ed8dc006024_6.response = .yes :=
  triggered_iff check_9ed8dc006024_6 e
example : tests check_9ed8dc006024_6 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
原文节选
第十九条（节选）　教师教龄男性累计满30年、女性累计满25年的，由自治区人民政府颁发终身从教荣誉证书。
完整前件与指定办理分支
-/
def check_9ed8dc006024_19 : Rule :=
  ⟨"教师教龄男性累计满30年、女性累计满25年的", "由自治区人民政府颁发终身从教荣誉证书", .assignment⟩
theorem rule_9ed8dc006024_19 (e : Evidence) :
    applyRule check_9ed8dc006024_19 e = result check_9ed8dc006024_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9ed8dc006024_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9ed8dc006024_19.response = .yes :=
  triggered_iff check_9ed8dc006024_19 e
example : tests check_9ed8dc006024_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第七条（节选）　鼓励自然人、法人或者其他组织向文物保护事业进行捐赠，向国有博物馆、纪念馆和重点文物保护单位提供捐赠的，依法享受国家规定的税收优惠。
完整前件与适用依据分支
-/
def check_65f87b0c8753_7 : Rule :=
  ⟨"鼓励自然人、法人或者其他组织向文物保护事业进行捐赠，向国有博物馆、纪念馆和重点文物保护单位提供捐赠的", "依法享受国家规定的税收优惠", .referral⟩
theorem rule_65f87b0c8753_7 (e : Evidence) :
    applyRule check_65f87b0c8753_7 e = result check_65f87b0c8753_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_65f87b0c8753_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_65f87b0c8753_7.response = .yes :=
  triggered_iff check_65f87b0c8753_7 e
example : tests check_65f87b0c8753_7 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第三十条（节选）　文物保护单位不具备国家规定的安全条件的，不得向社会开放。
完整前件与禁止分支
-/
def check_65f87b0c8753_30 : Rule :=
  ⟨"文物保护单位不具备国家规定的安全条件的", "不得向社会开放", .ban⟩
theorem rule_65f87b0c8753_30 (e : Evidence) :
    applyRule check_65f87b0c8753_30 e = result check_65f87b0c8753_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_65f87b0c8753_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_65f87b0c8753_30.response = .yes :=
  triggered_iff check_65f87b0c8753_30 e
example : tests check_65f87b0c8753_30 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第三十二条（节选）　制作出版物、影视片、音像制品或者兴办大型活动等需要拍摄国有文物的，应当依法向国家或自治区文物行政部门申请办理审批手续，并按国家有关规定交纳文物补偿费用。
完整前件与应办分支
-/
def check_65f87b0c8753_32 : Rule :=
  ⟨"制作出版物、影视片、音像制品或者兴办大型活动等需要拍摄国有文物的", "应当依法向国家或自治区文物行政部门申请办理审批手续，并按国家有关规定交纳文物补偿费用", .duty⟩
theorem rule_65f87b0c8753_32 (e : Evidence) :
    applyRule check_65f87b0c8753_32 e = result check_65f87b0c8753_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_65f87b0c8753_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_65f87b0c8753_32.response = .yes :=
  triggered_iff check_65f87b0c8753_32 e
example : tests check_65f87b0c8753_32 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
原文节选
第二十五条（节选）　村民委员会成员兼任下属委员会成员或者村民小组组长的，不享受岗位补贴。
完整前件与排除分支
-/
def check_e86281f5d44d_25 : Rule :=
  ⟨"村民委员会成员兼任下属委员会成员或者村民小组组长的", "不享受岗位补贴", .exclusion⟩
theorem rule_e86281f5d44d_25 (e : Evidence) :
    applyRule check_e86281f5d44d_25 e = result check_e86281f5d44d_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e86281f5d44d_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e86281f5d44d_25.response = .yes :=
  triggered_iff check_e86281f5d44d_25 e
example : tests check_e86281f5d44d_25 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第二十六条（节选）　档案馆和机关、团体、企业事业单位以及其他组织委托档案服务的，应当依法进行，并考察受委托服务机构的征信记录。
完整前件与应办分支
-/
def check_0a95932082e7_26 : Rule :=
  ⟨"档案馆和机关、团体、企业事业单位以及其他组织委托档案服务的", "应当依法进行，并考察受委托服务机构的征信记录", .duty⟩
theorem rule_0a95932082e7_26 (e : Evidence) :
    applyRule check_0a95932082e7_26 e = result check_0a95932082e7_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0a95932082e7_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0a95932082e7_26.response = .yes :=
  triggered_iff check_0a95932082e7_26 e
example : tests check_0a95932082e7_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第十八条（节选）　生产建设单位未编制水土保持方案或者水土保持方案未经水行政主管部门批准的，生产建设项目不得开工建设。
完整前件与禁止分支
-/
def check_8e3612cdba1d_18 : Rule :=
  ⟨"生产建设单位未编制水土保持方案或者水土保持方案未经水行政主管部门批准的", "生产建设项目不得开工建设", .ban⟩
theorem rule_8e3612cdba1d_18 (e : Evidence) :
    applyRule check_8e3612cdba1d_18 e = result check_8e3612cdba1d_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8e3612cdba1d_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8e3612cdba1d_18.response = .yes :=
  triggered_iff check_8e3612cdba1d_18 e
example : tests check_8e3612cdba1d_18 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
