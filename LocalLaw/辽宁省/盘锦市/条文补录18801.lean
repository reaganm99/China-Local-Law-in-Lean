import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第五条（节选）　本条例规定的行政处罚以及与行政处罚相关的行政强制措施，由城乡容貌和环境卫生执法部门实施。
事项与原文指定办理方
-/
def check_7431e7d7edf4_5 : Rule :=
  ⟨"本条例规定的行政处罚以及与行政处罚相关的行政强制措施，", "由城乡容貌和环境卫生执法部门实施", .assignment⟩
theorem rule_7431e7d7edf4_5 (e : Evidence) :
    applyRule check_7431e7d7edf4_5 e = result check_7431e7d7edf4_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7431e7d7edf4_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7431e7d7edf4_5.response = .yes :=
  triggered_iff check_7431e7d7edf4_5 e
example : tests check_7431e7d7edf4_5 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
