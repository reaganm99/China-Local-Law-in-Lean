import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第六十三条（节选）　市人民代表大会常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以组织关于特定问题的调查委员会。
分句明示条件·完整前件与可选分支
-/
def check_d204bd00ac2f_63 : Rule :=
  ⟨"市人民代表大会常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的", "可以组织关于特定问题的调查委员会", .option⟩
theorem rule_d204bd00ac2f_63 (e : Evidence) :
    applyRule check_d204bd00ac2f_63 e = result check_d204bd00ac2f_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d204bd00ac2f_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d204bd00ac2f_63.response = .yes :=
  triggered_iff check_d204bd00ac2f_63 e
example : tests check_d204bd00ac2f_63 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第四条（节选）　新兴行业、新兴领域的消防安全监督管理职责不明确的，由市、县（区）人民政府按照业务相近的原则确定监督管理部门。
分句明示条件·完整前件与指定办理分支
-/
def check_117594f21418_4 : Rule :=
  ⟨"新兴行业、新兴领域的消防安全监督管理职责不明确的", "由市、县（区）人民政府按照业务相近的原则确定监督管理部门", .assignment⟩
theorem rule_117594f21418_4 (e : Evidence) :
    applyRule check_117594f21418_4 e = result check_117594f21418_4.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_117594f21418_4.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_117594f21418_4.response = .yes :=
  triggered_iff check_117594f21418_4 e
example : tests check_117594f21418_4 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第三十五条（节选）　违反本条例有关规定的违法行为，有关部门已经依照有关法律、法规的规定予以处罚的，恒山风景名胜区管理机构不再处罚。
分句明示条件·完整前件与排除分支
-/
def check_3c85cd6c83a1_35 : Rule :=
  ⟨"违反本条例有关规定的违法行为，有关部门已经依照有关法律、法规的规定予以处罚的", "恒山风景名胜区管理机构不再处罚", .exclusion⟩
theorem rule_3c85cd6c83a1_35 (e : Evidence) :
    applyRule check_3c85cd6c83a1_35 e = result check_3c85cd6c83a1_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3c85cd6c83a1_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3c85cd6c83a1_35.response = .yes :=
  triggered_iff check_3c85cd6c83a1_35 e
example : tests check_3c85cd6c83a1_35 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
