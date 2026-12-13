import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第五十六条（节选）　违反本条例第二十五条第三款规定，由公安机关按照相关法律法规进行处罚。
事项与原文指定办理方
-/
def check_5fbb5c80a713_56 : Rule :=
  ⟨"违反本条例第二十五条第三款规定，", "由公安机关按照相关法律法规进行处罚", .assignment⟩
theorem rule_5fbb5c80a713_56 (e : Evidence) :
    applyRule check_5fbb5c80a713_56 e = result check_5fbb5c80a713_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5fbb5c80a713_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5fbb5c80a713_56.response = .yes :=
  triggered_iff check_5fbb5c80a713_56 e
example : tests check_5fbb5c80a713_56 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
