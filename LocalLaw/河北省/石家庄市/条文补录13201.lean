import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第十八条（节选）　轨道交通站点周边建筑物、构筑物需要与轨道交通连通的，其所有权人应当征得轨道交通经营单位同意，承担相关费用并依法办理相关手续。
完整前件与应办分支
-/
def check_a4c2352d23d0_18 : Rule :=
  ⟨"轨道交通站点周边建筑物、构筑物需要与轨道交通连通的", "其所有权人应当征得轨道交通经营单位同意，承担相关费用并依法办理相关手续", .duty⟩
theorem rule_a4c2352d23d0_18 (e : Evidence) :
    applyRule check_a4c2352d23d0_18 e = result check_a4c2352d23d0_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a4c2352d23d0_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a4c2352d23d0_18.response = .yes :=
  triggered_iff check_a4c2352d23d0_18 e
example : tests check_a4c2352d23d0_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
