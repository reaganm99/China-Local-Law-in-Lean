import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《怀化市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfdc4c2d0566
原文节选
第二十条（节选）　确因传统建筑的保护需要，无法按照标准和规范设置的，由县（市、区）人民政府应急管理主管部门会同同级自然资源和规划、住房和城乡建设主管部门制定相应的防火安全保障方案。
分句明示条件·完整前件与指定办理分支
-/
def check_d9d0476b263e_20 : Rule :=
  ⟨"确因传统建筑的保护需要，无法按照标准和规范设置的", "由县（市、区）人民政府应急管理主管部门会同同级自然资源和规划、住房和城乡建设主管部门制定相应的防火安全保障方案", .assignment⟩
theorem rule_d9d0476b263e_20 (e : Evidence) :
    applyRule check_d9d0476b263e_20 e = result check_d9d0476b263e_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d9d0476b263e_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d9d0476b263e_20.response = .yes :=
  triggered_iff check_d9d0476b263e_20 e
example : tests check_d9d0476b263e_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
