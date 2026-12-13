import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《赤峰市野外防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570e7b0738b6
原文节选
第十四条（节选）　确因农业生产需要焚烧无法清理的农作物根茬、田间散碎柴草和田埂、田边林下可燃物的，应当由苏木乡镇人民政府、街道办事处提出方案，经旗县区人民政府林业草原主管部门批准，并由苏木乡镇人民政府、街道办事处统一组织实施，以行政村为单位有计划集中烧除。
分句明示条件·完整前件与应办分支
-/
def check_467676a4929c_14 : Rule :=
  ⟨"确因农业生产需要焚烧无法清理的农作物根茬、田间散碎柴草和田埂、田边林下可燃物的", "应当由苏木乡镇人民政府、街道办事处提出方案，经旗县区人民政府林业草原主管部门批准，并由苏木乡镇人民政府、街道办事处统一组织实施，以行政村为单位有计划集中烧除", .duty⟩
theorem rule_467676a4929c_14 (e : Evidence) :
    applyRule check_467676a4929c_14 e = result check_467676a4929c_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_467676a4929c_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_467676a4929c_14.response = .yes :=
  triggered_iff check_467676a4929c_14 e
example : tests check_467676a4929c_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
