import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第十三条（节选）　不能按照以上情形划分的，由乡镇人民政府、街道办事处或者村民委员会确定。
完整前件与指定办理分支
-/
def check_d49ce57f65e5_13 : Rule :=
  ⟨"不能按照以上情形划分的", "由乡镇人民政府、街道办事处或者村民委员会确定", .assignment⟩
theorem rule_d49ce57f65e5_13 (e : Evidence) :
    applyRule check_d49ce57f65e5_13 e = result check_d49ce57f65e5_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d49ce57f65e5_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d49ce57f65e5_13.response = .yes :=
  triggered_iff check_d49ce57f65e5_13 e
example : tests check_d49ce57f65e5_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
