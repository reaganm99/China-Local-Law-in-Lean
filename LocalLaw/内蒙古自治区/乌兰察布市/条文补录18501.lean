import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第四十三条（节选）　市、旗县人民政府城乡规划行政主管部门在查处违反本条例规定的行为时，发现国家机关工作人员依法应当给予行政处分的，应当向其任免机关或者监察机关提出处分建议。
按条内指引核对完整前件与应办分支
-/
def check_4e29d5ce8ad7_43 : Rule :=
  ⟨"市、旗县人民政府城乡规划行政主管部门在查处违反本条例规定的行为时，发现国家机关工作人员依法应当给予行政处分的", "应当向其任免机关或者监察机关提出处分建议", .duty⟩
theorem rule_4e29d5ce8ad7_43 (e : Evidence) :
    applyRule check_4e29d5ce8ad7_43 e = result check_4e29d5ce8ad7_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4e29d5ce8ad7_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4e29d5ce8ad7_43.response = .yes :=
  triggered_iff check_4e29d5ce8ad7_43 e
example : tests check_4e29d5ce8ad7_43 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
