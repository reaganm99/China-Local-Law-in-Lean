import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《贵港市平南龚州生态园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a
原文节选
第三十三条（节选）　违反本条例第二十六条第二款、第三款规定，在生态园内开展体育健身、文化娱乐等活动时违反相关规定的，由园林行政主管部门予以制止，拒不改正的，由公安机关依法处理。
按条内指引核对完整前件与指定办理分支
-/
def check_75bb43cd6416_33 : Rule :=
  ⟨"违反本条例第二十六条第二款、第三款规定，在生态园内开展体育健身、文化娱乐等活动时违反相关规定的，由园林行政主管部门予以制止，拒不改正的", "由公安机关依法处理", .assignment⟩
theorem rule_75bb43cd6416_33 (e : Evidence) :
    applyRule check_75bb43cd6416_33 e = result check_75bb43cd6416_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_75bb43cd6416_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_75bb43cd6416_33.response = .yes :=
  triggered_iff check_75bb43cd6416_33 e
example : tests check_75bb43cd6416_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
