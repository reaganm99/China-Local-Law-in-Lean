import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《兰州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1
原文节选
第十一条（节选）　无名尸体火化后的骨灰，3个月内无人认领的，由殡仪馆处理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_1bbf353f357e_11 : Rule :=
  ⟨"无名尸体火化后的骨灰，3个月内无人认领的", "由殡仪馆处理", .assignment⟩
theorem rule_1bbf353f357e_11 (e : Evidence) :
    applyRule check_1bbf353f357e_11 e = result check_1bbf353f357e_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1bbf353f357e_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1bbf353f357e_11.response = .yes :=
  triggered_iff check_1bbf353f357e_11 e
example : tests check_1bbf353f357e_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
