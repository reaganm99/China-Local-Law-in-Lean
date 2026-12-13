import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《湛江市鹤地水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270
原文节选
第十条（节选）　鹤地水库饮用水水源保护区范围需要调整的，按照国家和省规定的划定饮用水水源保护区的程序办理，并向社会公开。
完整前件与适用依据分支
-/
def check_ee0619a55864_10 : Rule :=
  ⟨"鹤地水库饮用水水源保护区范围需要调整的", "按照国家和省规定的划定饮用水水源保护区的程序办理，并向社会公开", .referral⟩
theorem rule_ee0619a55864_10 (e : Evidence) :
    applyRule check_ee0619a55864_10 e = result check_ee0619a55864_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ee0619a55864_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ee0619a55864_10.response = .yes :=
  triggered_iff check_ee0619a55864_10 e
example : tests check_ee0619a55864_10 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
