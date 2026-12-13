import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文节选
第三十二条（节选）　违反本条例规定，市、县（市、区）人民政府有关部门及其工作人员有下列情形之一的，由有关机关责令限期改正，通报批评；
按条内指引核对完整前件与指定办理分支
-/
def check_1854fdbb75aa_32 : Rule :=
  ⟨"违反本条例规定，市、县（市、区）人民政府有关部门及其工作人员有下列情形之一的", "由有关机关责令限期改正，通报批评", .assignment⟩
theorem rule_1854fdbb75aa_32 (e : Evidence) :
    applyRule check_1854fdbb75aa_32 e = result check_1854fdbb75aa_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1854fdbb75aa_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1854fdbb75aa_32.response = .yes :=
  triggered_iff check_1854fdbb75aa_32 e
example : tests check_1854fdbb75aa_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
