import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
原文节选
第二十八条（节选）　违反本条例第十六条第二款规定，过渡期满后驾驶不符合国家安全技术标准的电动自行车上道路行驶的，由公安机关交通管理部门责令改正，处二百元罚款。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_158a42322335_28 : Rule :=
  ⟨"违反本条例第十六条第二款规定，过渡期满后驾驶不符合国家安全技术标准的电动自行车上道路行驶的", "由公安机关交通管理部门责令改正，处二百元罚款", .assignment⟩
theorem rule_158a42322335_28 (e : Evidence) :
    applyRule check_158a42322335_28 e = result check_158a42322335_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_158a42322335_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_158a42322335_28.response = .yes :=
  triggered_iff check_158a42322335_28 e
example : tests check_158a42322335_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
