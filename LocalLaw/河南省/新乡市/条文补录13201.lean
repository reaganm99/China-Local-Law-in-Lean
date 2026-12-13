import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《新乡市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851
原文节选
第二十一条（节选）　申请人存在不良信用记录或者曾作出虚假承诺等情形的，在信用修复前不适用告知承诺制。
完整前件与排除分支
-/
def check_2ddb49be5c22_21 : Rule :=
  ⟨"申请人存在不良信用记录或者曾作出虚假承诺等情形的", "在信用修复前不适用告知承诺制", .exclusion⟩
theorem rule_2ddb49be5c22_21 (e : Evidence) :
    applyRule check_2ddb49be5c22_21 e = result check_2ddb49be5c22_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2ddb49be5c22_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2ddb49be5c22_21.response = .yes :=
  triggered_iff check_2ddb49be5c22_21 e
example : tests check_2ddb49be5c22_21 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
