import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第三十九条（节选）　国民经济和社会发展计划、市级预算经市人民代表大会批准后，在执行过程中必须作部分调整的，市人民政府应当将调整方案提请市人民代表大会常务委员会审查和批准。
按条内指引核对完整前件与应办分支
-/
def check_0c0e9e376f6f_39 : Rule :=
  ⟨"国民经济和社会发展计划、市级预算经市人民代表大会批准后，在执行过程中必须作部分调整的", "市人民政府应当将调整方案提请市人民代表大会常务委员会审查和批准", .duty⟩
theorem rule_0c0e9e376f6f_39 (e : Evidence) :
    applyRule check_0c0e9e376f6f_39 e = result check_0c0e9e376f6f_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0c0e9e376f6f_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0c0e9e376f6f_39.response = .yes :=
  triggered_iff check_0c0e9e376f6f_39 e
example : tests check_0c0e9e376f6f_39 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第五十一条（节选）　互联网信息平台知道或者应当知道信息发布者存在提供虚假材料、发布虚假信息等违法行为的，应当及时采取删除、屏蔽相关信息等必要措施，并向市住房和城乡建设部门报告。
按条内指引核对完整前件与应办分支
-/
def check_22d355d9b812_51 : Rule :=
  ⟨"互联网信息平台知道或者应当知道信息发布者存在提供虚假材料、发布虚假信息等违法行为的", "应当及时采取删除、屏蔽相关信息等必要措施，并向市住房和城乡建设部门报告", .duty⟩
theorem rule_22d355d9b812_51 (e : Evidence) :
    applyRule check_22d355d9b812_51 e = result check_22d355d9b812_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_22d355d9b812_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_22d355d9b812_51.response = .yes :=
  triggered_iff check_22d355d9b812_51 e
example : tests check_22d355d9b812_51 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第三十六条（节选）　人民政府信访工作机构对本级政府工作部门或者下级人民政府，上级政府工作部门对下级政府工作部门应当受理的信访请求而未受理的，可以要求其受理，在指定时限内办结，并报告办理结果。
按条内指引核对完整前件与可选分支
-/
def check_dc11849470fc_36 : Rule :=
  ⟨"人民政府信访工作机构对本级政府工作部门或者下级人民政府，上级政府工作部门对下级政府工作部门应当受理的信访请求而未受理的", "可以要求其受理，在指定时限内办结，并报告办理结果", .option⟩
theorem rule_dc11849470fc_36 (e : Evidence) :
    applyRule check_dc11849470fc_36 e = result check_dc11849470fc_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dc11849470fc_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dc11849470fc_36.response = .yes :=
  triggered_iff check_dc11849470fc_36 e
example : tests check_dc11849470fc_36 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第六十六条（节选）　国家工作人员有前款所列行为的，还应当由监察机关给予政务处分或者由所在机关、单位给予处分。
按条内指引核对完整前件与应办分支
-/
def check_ca5e1d356da0_66 : Rule :=
  ⟨"国家工作人员有前款所列行为的", "还应当由监察机关给予政务处分或者由所在机关、单位给予处分", .duty⟩
theorem rule_ca5e1d356da0_66 (e : Evidence) :
    applyRule check_ca5e1d356da0_66 e = result check_ca5e1d356da0_66.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ca5e1d356da0_66.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ca5e1d356da0_66.response = .yes :=
  triggered_iff check_ca5e1d356da0_66 e
example : tests check_ca5e1d356da0_66 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
原文节选
第十七条（节选）　核定为文物保护单位的国有纪念建筑物或者古建筑，除建立博物馆、保管所或者辟为参观游览场所以外，如果必须作其他用途的，应当依法经过审批；
按条内指引核对完整前件与应办分支
-/
def check_d7fd767c9e16_17 : Rule :=
  ⟨"核定为文物保护单位的国有纪念建筑物或者古建筑，除建立博物馆、保管所或者辟为参观游览场所以外，如果必须作其他用途的", "应当依法经过审批", .duty⟩
theorem rule_d7fd767c9e16_17 (e : Evidence) :
    applyRule check_d7fd767c9e16_17 e = result check_d7fd767c9e16_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d7fd767c9e16_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d7fd767c9e16_17.response = .yes :=
  triggered_iff check_d7fd767c9e16_17 e
example : tests check_d7fd767c9e16_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第三十九条（节选）　违反本办法第二十八条的规定，未经批准，擅自变更学校地址或者擅自在审批机关批准的区域外增设教学地点的，由市和所在区、县的教育、劳动和社会保障行政部门按照各自权限责令限期改正，对于符合规定的民办学校条件的，可以补办审批手续；
按条内指引核对完整前件与可选分支
-/
def check_637859406bb9_39 : Rule :=
  ⟨"违反本办法第二十八条的规定，未经批准，擅自变更学校地址或者擅自在审批机关批准的区域外增设教学地点的，由市和所在区、县的教育、劳动和社会保障行政部门按照各自权限责令限期改正，对于符合规定的民办学校条件的", "可以补办审批手续", .option⟩
theorem rule_637859406bb9_39 (e : Evidence) :
    applyRule check_637859406bb9_39 e = result check_637859406bb9_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_637859406bb9_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_637859406bb9_39.response = .yes :=
  triggered_iff check_637859406bb9_39 e
example : tests check_637859406bb9_39 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第二十一条（节选）　房屋建筑装饰装修活动不得有危害房屋建筑使用安全的行为，房屋建筑所有权人、使用人装饰装修房屋的，应当事先告知物业服务企业，并配合其进行必要的现场检查。
按条内指引核对完整前件与应办分支
-/
def check_0358d2cfdd3e_21 : Rule :=
  ⟨"房屋建筑装饰装修活动不得有危害房屋建筑使用安全的行为，房屋建筑所有权人、使用人装饰装修房屋的", "应当事先告知物业服务企业，并配合其进行必要的现场检查", .duty⟩
theorem rule_0358d2cfdd3e_21 (e : Evidence) :
    applyRule check_0358d2cfdd3e_21 e = result check_0358d2cfdd3e_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0358d2cfdd3e_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0358d2cfdd3e_21.response = .yes :=
  triggered_iff check_0358d2cfdd3e_21 e
example : tests check_0358d2cfdd3e_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第六十七条（节选）　道路运输管理机构在监督检查过程中发现有违反相关法律、法规规定的其他行为，按照相关法律、法规应当予以处理的，应当移交有关部门依法处理。
按条内指引核对完整前件与应办分支
-/
def check_80728dd05c7f_67 : Rule :=
  ⟨"道路运输管理机构在监督检查过程中发现有违反相关法律、法规规定的其他行为，按照相关法律、法规应当予以处理的", "应当移交有关部门依法处理", .duty⟩
theorem rule_80728dd05c7f_67 (e : Evidence) :
    applyRule check_80728dd05c7f_67 e = result check_80728dd05c7f_67.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_80728dd05c7f_67.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_80728dd05c7f_67.response = .yes :=
  triggered_iff check_80728dd05c7f_67 e
example : tests check_80728dd05c7f_67 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
