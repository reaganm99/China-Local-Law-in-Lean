import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《七台河市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2235f6425
原文节选
第十六条（节选）　国家公职人员使用违反法律法规或者违背公序良俗祭祀用品、参与违反法律法规或者违背公序良俗活动造成不良社会影响的，由其所在单位或者相关部门依法依规给予处分。
完整前件与指定办理分支
-/
def check_5e45bb5eadd5_16 : Rule :=
  ⟨"国家公职人员使用违反法律法规或者违背公序良俗祭祀用品、参与违反法律法规或者违背公序良俗活动造成不良社会影响的", "由其所在单位或者相关部门依法依规给予处分", .assignment⟩
theorem rule_5e45bb5eadd5_16 (e : Evidence) :
    applyRule check_5e45bb5eadd5_16 e = result check_5e45bb5eadd5_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5e45bb5eadd5_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5e45bb5eadd5_16.response = .yes :=
  triggered_iff check_5e45bb5eadd5_16 e
example : tests check_5e45bb5eadd5_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
