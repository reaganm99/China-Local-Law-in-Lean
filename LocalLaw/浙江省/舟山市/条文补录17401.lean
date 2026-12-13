import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第三十六条（节选）　违反本条例第十二条第二款规定，在重点管理区内饲养大型犬的，由公安机关责令限期改正，对养犬人处每只一千元罚款；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_771c48d5516c_36 : Rule :=
  ⟨"违反本条例第十二条第二款规定，在重点管理区内饲养大型犬的", "由公安机关责令限期改正，对养犬人处每只一千元罚款", .assignment⟩
theorem rule_771c48d5516c_36 (e : Evidence) :
    applyRule check_771c48d5516c_36 e = result check_771c48d5516c_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_771c48d5516c_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_771c48d5516c_36.response = .yes :=
  triggered_iff check_771c48d5516c_36 e
example : tests check_771c48d5516c_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
