import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《呼和浩特市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a465528d7
原文节选
第五条（节选）　社会治安综合治理工作，由各级人民政府组织实施，公安部门负责日常工作。
事项与原文指定办理方
-/
def check_6763d18b9d4d_5 : Rule :=
  ⟨"社会治安综合治理工作，", "由各级人民政府组织实施，公安部门负责日常工作", .assignment⟩
theorem rule_6763d18b9d4d_5 (e : Evidence) :
    applyRule check_6763d18b9d4d_5 e = result check_6763d18b9d4d_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6763d18b9d4d_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6763d18b9d4d_5.response = .yes :=
  triggered_iff check_6763d18b9d4d_5 e
example : tests check_6763d18b9d4d_5 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《呼和浩特市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a465528d7
原文节选
第三十一条（节选）　对违反本条例的行为，视情节轻重，分别处以５００元以上３０００元以下罚款，由市及所属旗县区公安机关决定并执行。
事项与原文指定办理方
-/
def check_6763d18b9d4d_31 : Rule :=
  ⟨"对违反本条例的行为，视情节轻重，分别处以５００元以上３０００元以下罚款，", "由市及所属旗县区公安机关决定并执行", .assignment⟩
theorem rule_6763d18b9d4d_31 (e : Evidence) :
    applyRule check_6763d18b9d4d_31 e = result check_6763d18b9d4d_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6763d18b9d4d_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6763d18b9d4d_31.response = .yes :=
  triggered_iff check_6763d18b9d4d_31 e
example : tests check_6763d18b9d4d_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
