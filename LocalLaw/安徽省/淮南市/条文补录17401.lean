import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《淮南市中小学校不动产保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d73586162c
原文节选
第十六条（节选）　违反《中华人民共和国治安管理处罚条例》的，由公安机关依法给予治安处罚；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_e1c557807f48_16 : Rule :=
  ⟨"违反《中华人民共和国治安管理处罚条例》的", "由公安机关依法给予治安处罚", .assignment⟩
theorem rule_e1c557807f48_16 (e : Evidence) :
    applyRule check_e1c557807f48_16 e = result check_e1c557807f48_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e1c557807f48_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e1c557807f48_16.response = .yes :=
  triggered_iff check_e1c557807f48_16 e
example : tests check_e1c557807f48_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
