import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第二十二条（节选）　因野生动物导致人员伤亡、农作物或者其他财产损失的，或因野生动物救助造成人员伤亡或者财产损失的，由市、县（市、区）人民政府按照省人民政府的规定给予补偿。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_6c24c17b7428_22 : Rule :=
  ⟨"因野生动物导致人员伤亡、农作物或者其他财产损失的，或因野生动物救助造成人员伤亡或者财产损失的", "由市、县（市、区）人民政府按照省人民政府的规定给予补偿", .assignment⟩
theorem rule_6c24c17b7428_22 (e : Evidence) :
    applyRule check_6c24c17b7428_22 e = result check_6c24c17b7428_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6c24c17b7428_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6c24c17b7428_22.response = .yes :=
  triggered_iff check_6c24c17b7428_22 e
example : tests check_6c24c17b7428_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
