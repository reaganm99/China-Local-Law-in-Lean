import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第三十九条（节选）　违反本条例第三十三条规定，建设单位未按照规定期限移交配套建设的中小学校、幼儿园和相关资料的，由市、县（市、区）人民政府指定的教育主管部门做出限期移交决定；
分句明示条件·完整前件与指定办理分支
-/
def check_190ef75e96d2_39 : Rule :=
  ⟨"违反本条例第三十三条规定，建设单位未按照规定期限移交配套建设的中小学校、幼儿园和相关资料的", "由市、县（市、区）人民政府指定的教育主管部门做出限期移交决定", .assignment⟩
theorem rule_190ef75e96d2_39 (e : Evidence) :
    applyRule check_190ef75e96d2_39 e = result check_190ef75e96d2_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_190ef75e96d2_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_190ef75e96d2_39.response = .yes :=
  triggered_iff check_190ef75e96d2_39 e
example : tests check_190ef75e96d2_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
