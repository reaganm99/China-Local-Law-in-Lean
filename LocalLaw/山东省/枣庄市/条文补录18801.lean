import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文节选
第四十二条（节选）　技工学校、专门学校由其主管部门参照本条例统筹做好学校周边环境管理工作。
事项与原文指定办理方
-/
def check_97450335b7fc_42 : Rule :=
  ⟨"技工学校、专门学校", "由其主管部门参照本条例统筹做好学校周边环境管理工作", .assignment⟩
theorem rule_97450335b7fc_42 (e : Evidence) :
    applyRule check_97450335b7fc_42 e = result check_97450335b7fc_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_97450335b7fc_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_97450335b7fc_42.response = .yes :=
  triggered_iff check_97450335b7fc_42 e
example : tests check_97450335b7fc_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
