import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第四十九条（节选）　违反本条例第二十三条规定，擅自在森林草原防火区内从事易燃易爆品生产经营活动的，由县级以上人民政府有关部门责令停止违法行为，给予警告，对个人处以两百元以上两千元以下罚款，对法人和其他组织处以五千元以上一万元以下罚款；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_16a9b8ecc40f_49 : Rule :=
  ⟨"违反本条例第二十三条规定，擅自在森林草原防火区内从事易燃易爆品生产经营活动的", "由县级以上人民政府有关部门责令停止违法行为，给予警告，对个人处以两百元以上两千元以下罚款，对法人和其他组织处以五千元以上一万元以下罚款", .assignment⟩
theorem rule_16a9b8ecc40f_49 (e : Evidence) :
    applyRule check_16a9b8ecc40f_49 e = result check_16a9b8ecc40f_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16a9b8ecc40f_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16a9b8ecc40f_49.response = .yes :=
  triggered_iff check_16a9b8ecc40f_49 e
example : tests check_16a9b8ecc40f_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
