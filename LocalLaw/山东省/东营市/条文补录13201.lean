import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第十九条（节选）　政府投资建设的公共体育场地设施，超出产品质保期或者没有约定修理、更换义务的，由市、县（区）人民政府统筹安排修理、更换经费。
完整前件与指定办理分支
-/
def check_0bd4a23a317b_19 : Rule :=
  ⟨"政府投资建设的公共体育场地设施，超出产品质保期或者没有约定修理、更换义务的", "由市、县（区）人民政府统筹安排修理、更换经费", .assignment⟩
theorem rule_0bd4a23a317b_19 (e : Evidence) :
    applyRule check_0bd4a23a317b_19 e = result check_0bd4a23a317b_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0bd4a23a317b_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0bd4a23a317b_19.response = .yes :=
  triggered_iff check_0bd4a23a317b_19 e
example : tests check_0bd4a23a317b_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
