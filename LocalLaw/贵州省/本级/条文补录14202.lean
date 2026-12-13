import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《贵州省夜郎湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aeda6ff15b5
原文节选
第二十五条（节选）　负责夜郎湖水资源环境保护和监督管理的国家工作人员和其他有关国家工作人员，违反本条例有关规定，徇私舞弊、滥用职权、玩忽职守的，由相关部门依法处理。
完整前件与指定办理分支
-/
def check_af61c35e1ea6_25 : Rule :=
  ⟨"负责夜郎湖水资源环境保护和监督管理的国家工作人员和其他有关国家工作人员，违反本条例有关规定，徇私舞弊、滥用职权、玩忽职守的", "由相关部门依法处理", .assignment⟩
theorem rule_af61c35e1ea6_25 (e : Evidence) :
    applyRule check_af61c35e1ea6_25 e = result check_af61c35e1ea6_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_af61c35e1ea6_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_af61c35e1ea6_25.response = .yes :=
  triggered_iff check_af61c35e1ea6_25 e
example : tests check_af61c35e1ea6_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
