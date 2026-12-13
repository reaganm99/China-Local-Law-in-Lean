import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《双鸭山市赫哲族鱼皮技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a006a146d51a2
原文节选
第二十条（节选）　个人和组织合理利用赫哲族鱼皮技艺开展创新与发展活动的，依法享受国家和省规定的税收、信贷等方面的优惠待遇。
完整前件与适用依据分支
-/
def check_deaf38dfb11d_20 : Rule :=
  ⟨"个人和组织合理利用赫哲族鱼皮技艺开展创新与发展活动的", "依法享受国家和省规定的税收、信贷等方面的优惠待遇", .referral⟩
theorem rule_deaf38dfb11d_20 (e : Evidence) :
    applyRule check_deaf38dfb11d_20 e = result check_deaf38dfb11d_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_deaf38dfb11d_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_deaf38dfb11d_20.response = .yes :=
  triggered_iff check_deaf38dfb11d_20 e
example : tests check_deaf38dfb11d_20 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
