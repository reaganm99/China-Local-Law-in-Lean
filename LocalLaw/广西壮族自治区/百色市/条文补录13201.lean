import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第三条（节选）　非物质文化遗产组成部分的实物和场所属于文物的，适用文物保护相关法律、法规的规定。
完整前件与适用依据分支
-/
def check_7c6bd195432b_3 : Rule :=
  ⟨"非物质文化遗产组成部分的实物和场所属于文物的", "适用文物保护相关法律、法规的规定", .referral⟩
theorem rule_7c6bd195432b_3 (e : Evidence) :
    applyRule check_7c6bd195432b_3 e = result check_7c6bd195432b_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7c6bd195432b_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7c6bd195432b_3.response = .yes :=
  triggered_iff check_7c6bd195432b_3 e
example : tests check_7c6bd195432b_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
