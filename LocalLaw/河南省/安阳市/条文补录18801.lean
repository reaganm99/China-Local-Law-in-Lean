import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第四十一条（节选）　本条例规定的行政处罚，由城市市容和环境卫生主管部门或者乡（镇）人民政府、街道办事处依法实施。
事项与原文指定办理方
-/
def check_9c84fe52b9f0_41 : Rule :=
  ⟨"本条例规定的行政处罚，", "由城市市容和环境卫生主管部门或者乡（镇）人民政府、街道办事处依法实施", .assignment⟩
theorem rule_9c84fe52b9f0_41 (e : Evidence) :
    applyRule check_9c84fe52b9f0_41 e = result check_9c84fe52b9f0_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9c84fe52b9f0_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9c84fe52b9f0_41.response = .yes :=
  triggered_iff check_9c84fe52b9f0_41 e
example : tests check_9c84fe52b9f0_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
