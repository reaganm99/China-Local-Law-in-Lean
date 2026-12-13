import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《白山市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163713866d42f3e
原文节选
第十五条（节选）　违反本条例第十二条规定，由公安消防部门依据相关法律法规予以处罚。
事项与原文指定办理方
-/
def check_d2c355d8f302_15 : Rule :=
  ⟨"违反本条例第十二条规定，", "由公安消防部门依据相关法律法规予以处罚", .assignment⟩
theorem rule_d2c355d8f302_15 (e : Evidence) :
    applyRule check_d2c355d8f302_15 e = result check_d2c355d8f302_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d2c355d8f302_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d2c355d8f302_15.response = .yes :=
  triggered_iff check_d2c355d8f302_15 e
example : tests check_d2c355d8f302_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《白山市西北岔水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
原文节选
第十二条（节选）　在水源二级保护区内已建成的排放污染物、破坏生态环境的项目，由市或者江源区人民政府责令拆除或者关闭。
事项与原文指定办理方
-/
def check_4c3cfbd4396d_12 : Rule :=
  ⟨"在水源二级保护区内已建成的排放污染物、破坏生态环境的项目，", "由市或者江源区人民政府责令拆除或者关闭", .assignment⟩
theorem rule_4c3cfbd4396d_12 (e : Evidence) :
    applyRule check_4c3cfbd4396d_12 e = result check_4c3cfbd4396d_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4c3cfbd4396d_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4c3cfbd4396d_12.response = .yes :=
  triggered_iff check_4c3cfbd4396d_12 e
example : tests check_4c3cfbd4396d_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
