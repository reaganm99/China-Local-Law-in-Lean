import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《沧州市公共停车场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407e7517874c5
原文节选
第二十六条（节选）　违反本规定第十三条第三款规定，擅自设置或者撤除道路停车泊位，由公安机关交通主管部门处以二百元罚款。
事项与原文指定办理方
-/
def check_86ce3c6480e9_26 : Rule :=
  ⟨"违反本规定第十三条第三款规定，擅自设置或者撤除道路停车泊位，", "由公安机关交通主管部门处以二百元罚款", .assignment⟩
theorem rule_86ce3c6480e9_26 (e : Evidence) :
    applyRule check_86ce3c6480e9_26 e = result check_86ce3c6480e9_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_86ce3c6480e9_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_86ce3c6480e9_26.response = .yes :=
  triggered_iff check_86ce3c6480e9_26 e
example : tests check_86ce3c6480e9_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
