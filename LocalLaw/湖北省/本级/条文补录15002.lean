import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第三十一条（节选）　列为不予共享数据的，应当有法律、法规或者国家有关规定作为依据，实行负面清单管理。
完整前件与应办分支
-/
def check_20f8718c0a5b_31 : Rule :=
  ⟨"列为不予共享数据的", "应当有法律、法规或者国家有关规定作为依据，实行负面清单管理", .duty⟩
theorem rule_20f8718c0a5b_31 (e : Evidence) :
    applyRule check_20f8718c0a5b_31 e = result check_20f8718c0a5b_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_20f8718c0a5b_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_20f8718c0a5b_31.response = .yes :=
  triggered_iff check_20f8718c0a5b_31 e
example : tests check_20f8718c0a5b_31 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
