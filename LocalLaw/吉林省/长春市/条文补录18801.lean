import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
原文节选
第二十四条（节选）　地名档案工作由市、县（市）区民政部门分级管理，在业务上接受同级档案管理部门的监督、指导。
事项与原文指定办理方
-/
def check_9a81fb0719e0_24 : Rule :=
  ⟨"地名档案工作", "由市、县（市）区民政部门分级管理，在业务上接受同级档案管理部门的监督、指导", .assignment⟩
theorem rule_9a81fb0719e0_24 (e : Evidence) :
    applyRule check_9a81fb0719e0_24 e = result check_9a81fb0719e0_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9a81fb0719e0_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9a81fb0719e0_24.response = .yes :=
  triggered_iff check_9a81fb0719e0_24 e
example : tests check_9a81fb0719e0_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长春市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e756455b87b26
原文节选
第十七条（节选）　散装水泥、预拌混凝土、预拌砂浆专用运输车辆，由公安交通管理部门核发专用运输车辆通行证。
事项与原文指定办理方
-/
def check_5123af847c24_17 : Rule :=
  ⟨"散装水泥、预拌混凝土、预拌砂浆专用运输车辆，", "由公安交通管理部门核发专用运输车辆通行证", .assignment⟩
theorem rule_5123af847c24_17 (e : Evidence) :
    applyRule check_5123af847c24_17 e = result check_5123af847c24_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5123af847c24_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5123af847c24_17.response = .yes :=
  triggered_iff check_5123af847c24_17 e
example : tests check_5123af847c24_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第三十八条（节选）　凡采伐的木材，一律由林业行政主管部门加盖统一制发的检木号印。
事项与原文指定办理方
-/
def check_08b28a7c83e7_38 : Rule :=
  ⟨"凡采伐的木材，一律", "由林业行政主管部门加盖统一制发的检木号印", .assignment⟩
theorem rule_08b28a7c83e7_38 (e : Evidence) :
    applyRule check_08b28a7c83e7_38 e = result check_08b28a7c83e7_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_08b28a7c83e7_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_08b28a7c83e7_38.response = .yes :=
  triggered_iff check_08b28a7c83e7_38 e
example : tests check_08b28a7c83e7_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
