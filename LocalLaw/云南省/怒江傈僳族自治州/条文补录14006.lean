import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《怒江傈僳族自治州怒江美丽公路路域环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc147e6b565e7
原文节选
第二条（节选）　法律、行政法规对公路的规划、建设、养护、经营、使用和管理另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_c75d590da3b6_2 : Rule :=
  ⟨"法律、行政法规对公路的规划、建设、养护、经营、使用和管理另有规定的", "从其规定", .referral⟩
theorem rule_c75d590da3b6_2 (e : Evidence) :
    applyRule check_c75d590da3b6_2 e = result check_c75d590da3b6_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c75d590da3b6_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c75d590da3b6_2.response = .yes :=
  triggered_iff check_c75d590da3b6_2 e
example : tests check_c75d590da3b6_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第四十三条（节选）　违反本条例第十条规定的，由文化行政主管部门和有关部门依法处理。
完整前件与指定办理分支
-/
def check_008e04bcb31b_43 : Rule :=
  ⟨"违反本条例第十条规定的", "由文化行政主管部门和有关部门依法处理", .assignment⟩
theorem rule_008e04bcb31b_43 (e : Evidence) :
    applyRule check_008e04bcb31b_43 e = result check_008e04bcb31b_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_008e04bcb31b_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_008e04bcb31b_43.response = .yes :=
  triggered_iff check_008e04bcb31b_43 e
example : tests check_008e04bcb31b_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
