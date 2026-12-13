import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第三十九条（节选）　违反本条例第二十五条、第二十六条、第二十七条规定的，按照国家有关法律、法规处理。
完整前件与适用依据分支
-/
def check_7b42560fa6aa_39 : Rule :=
  ⟨"违反本条例第二十五条、第二十六条、第二十七条规定的", "按照国家有关法律、法规处理", .referral⟩
theorem rule_7b42560fa6aa_39 (e : Evidence) :
    applyRule check_7b42560fa6aa_39 e = result check_7b42560fa6aa_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7b42560fa6aa_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7b42560fa6aa_39.response = .yes :=
  triggered_iff check_7b42560fa6aa_39 e
example : tests check_7b42560fa6aa_39 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
