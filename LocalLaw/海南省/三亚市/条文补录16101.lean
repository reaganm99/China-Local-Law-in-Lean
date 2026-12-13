import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文节选
第三十三条（节选）　违反本条例第二十七条第一款规定，建设单位未按照配建协议的约定移交配建的中小学校、幼儿园的，由市、区人民政府指定的主管部门作出限期移交决定；
分句明示条件·完整前件与指定办理分支
-/
def check_b5a4d57e07a4_33 : Rule :=
  ⟨"违反本条例第二十七条第一款规定，建设单位未按照配建协议的约定移交配建的中小学校、幼儿园的", "由市、区人民政府指定的主管部门作出限期移交决定", .assignment⟩
theorem rule_b5a4d57e07a4_33 (e : Evidence) :
    applyRule check_b5a4d57e07a4_33 e = result check_b5a4d57e07a4_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b5a4d57e07a4_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b5a4d57e07a4_33.response = .yes :=
  triggered_iff check_b5a4d57e07a4_33 e
example : tests check_b5a4d57e07a4_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
