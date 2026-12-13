import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《吉林市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470
原文节选
第四条（节选）　专门委员会之间的工作，由市人民代表大会常务委员会主任会议进行协调；
事项与原文指定办理方
-/
def check_64dc60b689b6_4 : Rule :=
  ⟨"专门委员会之间的工作，", "由市人民代表大会常务委员会主任会议进行协调", .assignment⟩
theorem rule_64dc60b689b6_4 (e : Evidence) :
    applyRule check_64dc60b689b6_4 e = result check_64dc60b689b6_4.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_64dc60b689b6_4.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_64dc60b689b6_4.response = .yes :=
  triggered_iff check_64dc60b689b6_4 e
example : tests check_64dc60b689b6_4 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第五条（节选）　非政府投资建设的市政设施，由产权人或者出资人自行管理和维修养护，并接受市政设施行政主管部门的监督。
事项与原文指定办理方
-/
def check_0ecadfda04d0_5 : Rule :=
  ⟨"非政府投资建设的市政设施，", "由产权人或者出资人自行管理和维修养护，并接受市政设施行政主管部门的监督", .assignment⟩
theorem rule_0ecadfda04d0_5 (e : Evidence) :
    applyRule check_0ecadfda04d0_5 e = result check_0ecadfda04d0_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0ecadfda04d0_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0ecadfda04d0_5.response = .yes :=
  triggered_iff check_0ecadfda04d0_5 e
example : tests check_0ecadfda04d0_5 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
