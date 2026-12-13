import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《西宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c
原文节选
第十三条（节选）　出租汽车经营者应当在许可的经营区域内从事经营活动，超出许可的经营区域的，起讫点一端应当在许可的经营区域内。
按条内指引核对完整前件与应办分支
-/
def check_8dfa612722eb_13 : Rule :=
  ⟨"出租汽车经营者应当在许可的经营区域内从事经营活动，超出许可的经营区域的", "起讫点一端应当在许可的经营区域内", .duty⟩
theorem rule_8dfa612722eb_13 (e : Evidence) :
    applyRule check_8dfa612722eb_13 e = result check_8dfa612722eb_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8dfa612722eb_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8dfa612722eb_13.response = .yes :=
  triggered_iff check_8dfa612722eb_13 e
example : tests check_8dfa612722eb_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
