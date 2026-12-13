import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第三十七条（节选）　没收实物的由查处机关依照法律、法规和本级人民政府规定的权限，会同同级财政、监察等部门按照分类处置原则依法处置。
事项与原文指定办理方
-/
def check_6ac9d1651f08_37 : Rule :=
  ⟨"没收实物的", "由查处机关依照法律、法规和本级人民政府规定的权限，会同同级财政、监察等部门按照分类处置原则依法处置", .assignment⟩
theorem rule_6ac9d1651f08_37 (e : Evidence) :
    applyRule check_6ac9d1651f08_37 e = result check_6ac9d1651f08_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6ac9d1651f08_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6ac9d1651f08_37.response = .yes :=
  triggered_iff check_6ac9d1651f08_37 e
example : tests check_6ac9d1651f08_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
