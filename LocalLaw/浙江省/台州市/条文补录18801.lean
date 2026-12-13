import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文节选
第七条（节选）　本条例规定的行政处罚以及与行政处罚相关的行政强制等职权，除本条例有特别规定的外，由市容环境卫生行政主管部门实施。
事项与原文指定办理方
-/
def check_4a0e015fb313_7 : Rule :=
  ⟨"本条例规定的行政处罚以及与行政处罚相关的行政强制等职权，除本条例有特别规定的外，", "由市容环境卫生行政主管部门实施", .assignment⟩
theorem rule_4a0e015fb313_7 (e : Evidence) :
    applyRule check_4a0e015fb313_7 e = result check_4a0e015fb313_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a0e015fb313_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a0e015fb313_7.response = .yes :=
  triggered_iff check_4a0e015fb313_7 e
example : tests check_4a0e015fb313_7 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
