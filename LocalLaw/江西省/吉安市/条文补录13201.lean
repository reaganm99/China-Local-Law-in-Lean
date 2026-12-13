import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第十四条（节选）　市、县（市、区）人民政府及有关单位对主要街道和重点区域建筑物、构筑物的外立面进行清洗、修饰、整修的，建筑物、构筑物的所有权人、使用权人或者管理人应当予以配合。
完整前件与应办分支
-/
def check_8c7b31f3f7b5_14 : Rule :=
  ⟨"市、县（市、区）人民政府及有关单位对主要街道和重点区域建筑物、构筑物的外立面进行清洗、修饰、整修的", "建筑物、构筑物的所有权人、使用权人或者管理人应当予以配合", .duty⟩
theorem rule_8c7b31f3f7b5_14 (e : Evidence) :
    applyRule check_8c7b31f3f7b5_14 e = result check_8c7b31f3f7b5_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8c7b31f3f7b5_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8c7b31f3f7b5_14.response = .yes :=
  triggered_iff check_8c7b31f3f7b5_14 e
example : tests check_8c7b31f3f7b5_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
