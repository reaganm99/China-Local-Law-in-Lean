import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《毕节市织金古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830
原文节选
第三十二条（节选）　确因保护需要，无法按照标准和规范设置的，由织金县人民政府应急主管部门会同自然资源主管部门制定防火安全保障方案，并指导相关单位采取补救措施。
分句明示条件·完整前件与指定办理分支
-/
def check_3ce9f09745cc_32 : Rule :=
  ⟨"确因保护需要，无法按照标准和规范设置的", "由织金县人民政府应急主管部门会同自然资源主管部门制定防火安全保障方案，并指导相关单位采取补救措施", .assignment⟩
theorem rule_3ce9f09745cc_32 (e : Evidence) :
    applyRule check_3ce9f09745cc_32 e = result check_3ce9f09745cc_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3ce9f09745cc_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3ce9f09745cc_32.response = .yes :=
  triggered_iff check_3ce9f09745cc_32 e
example : tests check_3ce9f09745cc_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
