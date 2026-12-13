import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
原文节选
第二十六条（节选）　违反本条例第十三条第二款规定，破坏或者擅自移动山体保护界桩、保护标志的，由县（区）人民政府自然资源主管部门恢复山体保护界桩、保护标志，所需费用由违法者承担。
完整前件与指定办理分支
-/
def check_d4e72af1d765_26 : Rule :=
  ⟨"违反本条例第十三条第二款规定，破坏或者擅自移动山体保护界桩、保护标志的", "由县（区）人民政府自然资源主管部门恢复山体保护界桩、保护标志，所需费用由违法者承担", .assignment⟩
theorem rule_d4e72af1d765_26 (e : Evidence) :
    applyRule check_d4e72af1d765_26 e = result check_d4e72af1d765_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d4e72af1d765_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d4e72af1d765_26.response = .yes :=
  triggered_iff check_d4e72af1d765_26 e
example : tests check_d4e72af1d765_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
原文节选
第三十一条（节选）　重点保护山体范围内，属于国家公园、自然保护区、森林公园、风景名胜区、饮用水水源保护区等有关法律、法规作出更为严格的保护规定的，从其规定。
完整前件与适用依据分支
-/
def check_d4e72af1d765_31 : Rule :=
  ⟨"重点保护山体范围内，属于国家公园、自然保护区、森林公园、风景名胜区、饮用水水源保护区等有关法律、法规作出更为严格的保护规定的", "从其规定", .referral⟩
theorem rule_d4e72af1d765_31 (e : Evidence) :
    applyRule check_d4e72af1d765_31 e = result check_d4e72af1d765_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d4e72af1d765_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d4e72af1d765_31.response = .yes :=
  triggered_iff check_d4e72af1d765_31 e
example : tests check_d4e72af1d765_31 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
