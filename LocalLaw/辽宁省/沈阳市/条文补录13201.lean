import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《沈阳市农田水利设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128208871622b
原文节选
第二十三条（节选）　违反本条例第十六条第五项规定，向塘坝、沟渠排放污水、倾倒垃圾以及其他废弃物的，依照环境保护有关法律、行政法规的规定处理。
完整前件与适用依据分支
-/
def check_3bf5821a4a0a_23 : Rule :=
  ⟨"违反本条例第十六条第五项规定，向塘坝、沟渠排放污水、倾倒垃圾以及其他废弃物的", "依照环境保护有关法律、行政法规的规定处理", .referral⟩
theorem rule_3bf5821a4a0a_23 (e : Evidence) :
    applyRule check_3bf5821a4a0a_23 e = result check_3bf5821a4a0a_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3bf5821a4a0a_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3bf5821a4a0a_23.response = .yes :=
  triggered_iff check_3bf5821a4a0a_23 e
example : tests check_3bf5821a4a0a_23 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《沈阳市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286473452363
原文节选
第十一条（节选）　为技术贸易提供服务的，按约定收取服务费。
完整前件与适用依据分支
-/
def check_9eb3f11d76c3_11 : Rule :=
  ⟨"为技术贸易提供服务的", "按约定收取服务费", .referral⟩
theorem rule_9eb3f11d76c3_11 (e : Evidence) :
    applyRule check_9eb3f11d76c3_11 e = result check_9eb3f11d76c3_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9eb3f11d76c3_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9eb3f11d76c3_11.response = .yes :=
  triggered_iff check_9eb3f11d76c3_11 e
example : tests check_9eb3f11d76c3_11 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文节选
第三十五条（节选）　政务部门违反本条例关于政务数据资源开放规定的，依照相关法律、法规的规定给予处理。
完整前件与适用依据分支
-/
def check_b0fc2a046ba2_35 : Rule :=
  ⟨"政务部门违反本条例关于政务数据资源开放规定的", "依照相关法律、法规的规定给予处理", .referral⟩
theorem rule_b0fc2a046ba2_35 (e : Evidence) :
    applyRule check_b0fc2a046ba2_35 e = result check_b0fc2a046ba2_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b0fc2a046ba2_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b0fc2a046ba2_35.response = .yes :=
  triggered_iff check_b0fc2a046ba2_35 e
example : tests check_b0fc2a046ba2_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第四十条（节选）　对违反本条例规定的其他行为，法律、法规有规定的，依照有关法律、法规的规定处理。
完整前件与适用依据分支
-/
def check_290cf068bc0e_40 : Rule :=
  ⟨"对违反本条例规定的其他行为，法律、法规有规定的", "依照有关法律、法规的规定处理", .referral⟩
theorem rule_290cf068bc0e_40 (e : Evidence) :
    applyRule check_290cf068bc0e_40 e = result check_290cf068bc0e_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_290cf068bc0e_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_290cf068bc0e_40.response = .yes :=
  triggered_iff check_290cf068bc0e_40 e
example : tests check_290cf068bc0e_40 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《沈阳市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
原文节选
第三十条（节选）　违反本条例规定，侵害残疾人合法权益的，依照《中华人民共和国残疾人保障法》和有关法律、法规的规定处理。
完整前件与适用依据分支
-/
def check_b8507bae058c_30 : Rule :=
  ⟨"违反本条例规定，侵害残疾人合法权益的", "依照《中华人民共和国残疾人保障法》和有关法律、法规的规定处理", .referral⟩
theorem rule_b8507bae058c_30 (e : Evidence) :
    applyRule check_b8507bae058c_30 e = result check_b8507bae058c_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b8507bae058c_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b8507bae058c_30.response = .yes :=
  triggered_iff check_b8507bae058c_30 e
example : tests check_b8507bae058c_30 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《沈阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c61ae1a9569f1
原文节选
第二十六条（节选）　建设、勘察、设计、施工、监理、施工图审查等单位及其从业人员违反本条例规定的，由市或者区、县（市）建设主管部门按照国家有关规定记入建筑市场信用管理系统。
完整前件与指定办理分支
-/
def check_a94f6905ce35_26 : Rule :=
  ⟨"建设、勘察、设计、施工、监理、施工图审查等单位及其从业人员违反本条例规定的", "由市或者区、县（市）建设主管部门按照国家有关规定记入建筑市场信用管理系统", .assignment⟩
theorem rule_a94f6905ce35_26 (e : Evidence) :
    applyRule check_a94f6905ce35_26 e = result check_a94f6905ce35_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a94f6905ce35_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a94f6905ce35_26.response = .yes :=
  triggered_iff check_a94f6905ce35_26 e
example : tests check_a94f6905ce35_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第四十七条（节选）　对违反本条例的其他行为，法律、法规有规定的，依照有关法律、法规的规定处理。
完整前件与适用依据分支
-/
def check_7964b1f8de6f_47 : Rule :=
  ⟨"对违反本条例的其他行为，法律、法规有规定的", "依照有关法律、法规的规定处理", .referral⟩
theorem rule_7964b1f8de6f_47 (e : Evidence) :
    applyRule check_7964b1f8de6f_47 e = result check_7964b1f8de6f_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7964b1f8de6f_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7964b1f8de6f_47.response = .yes :=
  triggered_iff check_7964b1f8de6f_47 e
example : tests check_7964b1f8de6f_47 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《沈阳市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69e68a875745
原文节选
第十七条（节选）　对违反本条例规定的行为，法律、行政法规有规定的，依照有关法律、行政法规的规定处理。
完整前件与适用依据分支
-/
def check_12142d42b192_17 : Rule :=
  ⟨"对违反本条例规定的行为，法律、行政法规有规定的", "依照有关法律、行政法规的规定处理", .referral⟩
theorem rule_12142d42b192_17 (e : Evidence) :
    applyRule check_12142d42b192_17 e = result check_12142d42b192_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_12142d42b192_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_12142d42b192_17.response = .yes :=
  triggered_iff check_12142d42b192_17 e
example : tests check_12142d42b192_17 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
