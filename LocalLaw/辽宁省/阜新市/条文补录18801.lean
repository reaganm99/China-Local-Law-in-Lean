import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《阜新市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926631fe2e57f3
原文节选
第二十五条（节选）　违反本条例规定，由住房城乡建设、公安机关交通管理、市场监管、消防救援等部门依据相关法律法规予以处理。
事项与原文指定办理方
-/
def check_51a6279df315_25 : Rule :=
  ⟨"违反本条例规定，", "由住房城乡建设、公安机关交通管理、市场监管、消防救援等部门依据相关法律法规予以处理", .assignment⟩
theorem rule_51a6279df315_25 (e : Evidence) :
    applyRule check_51a6279df315_25 e = result check_51a6279df315_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_51a6279df315_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_51a6279df315_25.response = .yes :=
  triggered_iff check_51a6279df315_25 e
example : tests check_51a6279df315_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《阜新市辽代城址塔墓葬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb5f83742439
原文节选
第二十条（节选）　违反本条例规定，由文物行政部门、公安机关等有关行政部门依据《中华人民共和国文物保护法》《中华人民共和国治安管理处罚法》《中华人民共和国文物保护法实施条例》等法律法规规定予以处理。
事项与原文指定办理方
-/
def check_4552e5af0e39_20 : Rule :=
  ⟨"违反本条例规定，", "由文物行政部门、公安机关等有关行政部门依据《中华人民共和国文物保护法》《中华人民共和国治安管理处罚法》《中华人民共和国文物保护法实施条例》等法律法规规定予以处理", .assignment⟩
theorem rule_4552e5af0e39_20 (e : Evidence) :
    applyRule check_4552e5af0e39_20 e = result check_4552e5af0e39_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4552e5af0e39_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4552e5af0e39_20.response = .yes :=
  triggered_iff check_4552e5af0e39_20 e
example : tests check_4552e5af0e39_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
