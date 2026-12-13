import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《衡水市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990
原文节选
第三条（节选）　属于非物质文化遗产组成部分的实物和场所，凡属文物的，适用文物保护法律、法规的有关规定。
完整前件与适用依据分支
-/
def check_21ca395ce06e_3 : Rule :=
  ⟨"属于非物质文化遗产组成部分的实物和场所，凡属文物的", "适用文物保护法律、法规的有关规定", .referral⟩
theorem rule_21ca395ce06e_3 (e : Evidence) :
    applyRule check_21ca395ce06e_3 e = result check_21ca395ce06e_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_21ca395ce06e_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_21ca395ce06e_3.response = .yes :=
  triggered_iff check_21ca395ce06e_3 e
example : tests check_21ca395ce06e_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
