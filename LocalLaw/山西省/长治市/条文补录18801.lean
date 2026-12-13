import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文节选
第三十八条（节选）　中小学校、幼儿园配建移交的具体办法由市人民政府自本条例施行之日起两年内制定。
事项与原文指定办理方
-/
def check_0262f14c67f1_38 : Rule :=
  ⟨"中小学校、幼儿园配建移交的具体办法", "由市人民政府自本条例施行之日起两年内制定", .assignment⟩
theorem rule_0262f14c67f1_38 (e : Evidence) :
    applyRule check_0262f14c67f1_38 e = result check_0262f14c67f1_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0262f14c67f1_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0262f14c67f1_38.response = .yes :=
  triggered_iff check_0262f14c67f1_38 e
example : tests check_0262f14c67f1_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第二十三条（节选）　电动车登记的具体规定，由市公安机关交通管理部门另行制定。
事项与原文指定办理方
-/
def check_f3ddab4cf500_23 : Rule :=
  ⟨"电动车登记的具体规定，", "由市公安机关交通管理部门另行制定", .assignment⟩
theorem rule_f3ddab4cf500_23 (e : Evidence) :
    applyRule check_f3ddab4cf500_23 e = result check_f3ddab4cf500_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f3ddab4cf500_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f3ddab4cf500_23.response = .yes :=
  triggered_iff check_f3ddab4cf500_23 e
example : tests check_f3ddab4cf500_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
