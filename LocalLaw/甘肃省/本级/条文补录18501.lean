import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第三十二条（节选）　国民经济和社会发展计划、财政预算经省人民代表大会批准后，在执行过程中必须作部分调整的，省人民政府应当将调整方案提请省人民代表大会常务委员会审查和批准。
按条内指引核对完整前件与应办分支
-/
def check_12b985e4e692_32 : Rule :=
  ⟨"国民经济和社会发展计划、财政预算经省人民代表大会批准后，在执行过程中必须作部分调整的", "省人民政府应当将调整方案提请省人民代表大会常务委员会审查和批准", .duty⟩
theorem rule_12b985e4e692_32 (e : Evidence) :
    applyRule check_12b985e4e692_32 e = result check_12b985e4e692_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_12b985e4e692_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_12b985e4e692_32.response = .yes :=
  triggered_iff check_12b985e4e692_32 e
example : tests check_12b985e4e692_32 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第三十二条（节选）　从事母婴保健专项技术服务工作和医学技术鉴定的人员，出具虚假医学证明或擅自进行胎儿性别鉴定的，由医疗保健机构或者卫生行政部门给予行政处分，情节严重的，由卫生行政部门取消其执业资格。
按条内指引核对完整前件与指定办理分支
-/
def check_27584b7c4922_32 : Rule :=
  ⟨"从事母婴保健专项技术服务工作和医学技术鉴定的人员，出具虚假医学证明或擅自进行胎儿性别鉴定的，由医疗保健机构或者卫生行政部门给予行政处分，情节严重的", "由卫生行政部门取消其执业资格", .assignment⟩
theorem rule_27584b7c4922_32 (e : Evidence) :
    applyRule check_27584b7c4922_32 e = result check_27584b7c4922_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_27584b7c4922_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_27584b7c4922_32.response = .yes :=
  triggered_iff check_27584b7c4922_32 e
example : tests check_27584b7c4922_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第四十七条（节选）　违反本条例规定，建设单位未向施工、监理等相关单位提供施工现场及毗邻区域地面现状和各类地下管线资料及其他相关资料或者进行交底的，工程不得开工，已开工的，由住房和城乡建设主管部门或者建设工程质量安全监督机构责令停工。
按条内指引核对完整前件与指定办理分支
-/
def check_40eb5e28222a_47 : Rule :=
  ⟨"违反本条例规定，建设单位未向施工、监理等相关单位提供施工现场及毗邻区域地面现状和各类地下管线资料及其他相关资料或者进行交底的，工程不得开工，已开工的", "由住房和城乡建设主管部门或者建设工程质量安全监督机构责令停工", .assignment⟩
theorem rule_40eb5e28222a_47 (e : Evidence) :
    applyRule check_40eb5e28222a_47 e = result check_40eb5e28222a_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_40eb5e28222a_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_40eb5e28222a_47.response = .yes :=
  triggered_iff check_40eb5e28222a_47 e
example : tests check_40eb5e28222a_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文节选
第十二条（节选）　进行前款所列作业或者活动，依照法律、行政法规的规定，需经其他有关部门审批的，还应当依法办理有关审批手续。
按条内指引核对完整前件与应办分支
-/
def check_644bd831af48_12 : Rule :=
  ⟨"进行前款所列作业或者活动，依照法律、行政法规的规定，需经其他有关部门审批的", "还应当依法办理有关审批手续", .duty⟩
theorem rule_644bd831af48_12 (e : Evidence) :
    applyRule check_644bd831af48_12 e = result check_644bd831af48_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_644bd831af48_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_644bd831af48_12.response = .yes :=
  triggered_iff check_644bd831af48_12 e
example : tests check_644bd831af48_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第二十九条（节选）　行政机关在履行职责过程中，对与行政管理活动有关的民事纠纷或者行政争议，依法应当由行政机关调解的，应当主动进行调解；
按条内指引核对完整前件与应办分支
-/
def check_0a64da2d4846_29 : Rule :=
  ⟨"行政机关在履行职责过程中，对与行政管理活动有关的民事纠纷或者行政争议，依法应当由行政机关调解的", "应当主动进行调解", .duty⟩
theorem rule_0a64da2d4846_29 (e : Evidence) :
    applyRule check_0a64da2d4846_29 e = result check_0a64da2d4846_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0a64da2d4846_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0a64da2d4846_29.response = .yes :=
  triggered_iff check_0a64da2d4846_29 e
example : tests check_0a64da2d4846_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第三十九条（节选）　乡镇人民政府、街道办事处应当动态掌握辖区内矛盾纠纷化解情况，对调解达成协议的，应当跟踪督促协议履行；
按条内指引核对完整前件与应办分支
-/
def check_0a64da2d4846_39 : Rule :=
  ⟨"乡镇人民政府、街道办事处应当动态掌握辖区内矛盾纠纷化解情况，对调解达成协议的", "应当跟踪督促协议履行", .duty⟩
theorem rule_0a64da2d4846_39 (e : Evidence) :
    applyRule check_0a64da2d4846_39 e = result check_0a64da2d4846_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0a64da2d4846_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0a64da2d4846_39.response = .yes :=
  triggered_iff check_0a64da2d4846_39 e
example : tests check_0a64da2d4846_39 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省职业教育发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d0de44d88
原文节选
第三十条（节选）　企业未对本单位职工实施职业教育培训的，县级以上人民政府有关部门应当责令其改正，拒不改正的，应当缴纳承担的职业教育经费，用于本地区的职业教育。
按条内指引核对完整前件与应办分支
-/
def check_19d7ba6ff740_30 : Rule :=
  ⟨"企业未对本单位职工实施职业教育培训的，县级以上人民政府有关部门应当责令其改正，拒不改正的", "应当缴纳承担的职业教育经费，用于本地区的职业教育", .duty⟩
theorem rule_19d7ba6ff740_30 (e : Evidence) :
    applyRule check_19d7ba6ff740_30 e = result check_19d7ba6ff740_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_19d7ba6ff740_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_19d7ba6ff740_30.response = .yes :=
  triggered_iff check_19d7ba6ff740_30 e
example : tests check_19d7ba6ff740_30 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
