import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第四十五条（节选）　改建、扩建项目所涉及原有用地没有规划条件的，由市、县（市）人民政府城乡规划主管部门依据控制性详细规划提出规划条件，并将确定的规划条件通报本级人民政府土地主管部门。
完整前件与指定办理分支
-/
def check_67ab0d795a1d_45 : Rule :=
  ⟨"改建、扩建项目所涉及原有用地没有规划条件的", "由市、县（市）人民政府城乡规划主管部门依据控制性详细规划提出规划条件，并将确定的规划条件通报本级人民政府土地主管部门", .assignment⟩
theorem rule_67ab0d795a1d_45 (e : Evidence) :
    applyRule check_67ab0d795a1d_45 e = result check_67ab0d795a1d_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_67ab0d795a1d_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_67ab0d795a1d_45.response = .yes :=
  triggered_iff check_67ab0d795a1d_45 e
example : tests check_67ab0d795a1d_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第七十二条（节选）　对违反本条例规定的行为，《中华人民共和国城乡规划法》、《河北省城乡规划条例》以及其他有关法律、法规已有处理规定的，从其规定。
完整前件与适用依据分支
-/
def check_67ab0d795a1d_72 : Rule :=
  ⟨"对违反本条例规定的行为，《中华人民共和国城乡规划法》、《河北省城乡规划条例》以及其他有关法律、法规已有处理规定的", "从其规定", .referral⟩
theorem rule_67ab0d795a1d_72 (e : Evidence) :
    applyRule check_67ab0d795a1d_72 e = result check_67ab0d795a1d_72.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_67ab0d795a1d_72.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_67ab0d795a1d_72.response = .yes :=
  triggered_iff check_67ab0d795a1d_72 e
example : tests check_67ab0d795a1d_72 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
