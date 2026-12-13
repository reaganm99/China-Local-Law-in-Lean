import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第三十五条（节选）　利用城市道路、街巷、公共场地设置临时停车泊位，由公安交通管理部门会同城市管理部门统一施划，并规范设置交通标志，明确停车时段、时限。
事项与原文指定办理方
-/
def check_4142b0dcd456_35 : Rule :=
  ⟨"利用城市道路、街巷、公共场地设置临时停车泊位，", "由公安交通管理部门会同城市管理部门统一施划，并规范设置交通标志，明确停车时段、时限", .assignment⟩
theorem rule_4142b0dcd456_35 (e : Evidence) :
    applyRule check_4142b0dcd456_35 e = result check_4142b0dcd456_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4142b0dcd456_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4142b0dcd456_35.response = .yes :=
  triggered_iff check_4142b0dcd456_35 e
example : tests check_4142b0dcd456_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
