import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《阳江市水产养殖尾水污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194ded876aa037b
原文节选
第二十四条（节选）　违反本规定第十四条规定，水产养殖尾水排放超过广东省水产养殖尾水排放标准的，由生态环境主管部门依据《中华人民共和国环境保护法》、《中华人民共和国水污染防治法》、《中华人民共和国海洋环境保护法》等法律法规规定处理。
完整前件与指定办理分支
-/
def check_9c88f3b46281_24 : Rule :=
  ⟨"违反本规定第十四条规定，水产养殖尾水排放超过广东省水产养殖尾水排放标准的", "由生态环境主管部门依据《中华人民共和国环境保护法》、《中华人民共和国水污染防治法》、《中华人民共和国海洋环境保护法》等法律法规规定处理", .assignment⟩
theorem rule_9c88f3b46281_24 (e : Evidence) :
    applyRule check_9c88f3b46281_24 e = result check_9c88f3b46281_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9c88f3b46281_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9c88f3b46281_24.response = .yes :=
  triggered_iff check_9c88f3b46281_24 e
example : tests check_9c88f3b46281_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
