import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第三十三条（节选）　因超标准排放对农业生态环境造成有害影响的，排放单位应当采取治理措施，达标后方可排放。
完整前件与应办分支
-/
def check_9daca2d18a89_33 : Rule :=
  ⟨"因超标准排放对农业生态环境造成有害影响的", "排放单位应当采取治理措施，达标后方可排放", .duty⟩
theorem rule_9daca2d18a89_33 (e : Evidence) :
    applyRule check_9daca2d18a89_33 e = result check_9daca2d18a89_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9daca2d18a89_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9daca2d18a89_33.response = .yes :=
  triggered_iff check_9daca2d18a89_33 e
example : tests check_9daca2d18a89_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
