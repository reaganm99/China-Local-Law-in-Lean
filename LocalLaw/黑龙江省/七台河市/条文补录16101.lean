import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文节选
第十六条（节选）　确需围垦的，按照相关法律、法规规定执行；
分句明示条件·完整前件与适用依据分支
-/
def check_4f04aee2ba23_16 : Rule :=
  ⟨"确需围垦的", "按照相关法律、法规规定执行", .referral⟩
theorem rule_4f04aee2ba23_16 (e : Evidence) :
    applyRule check_4f04aee2ba23_16 e = result check_4f04aee2ba23_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4f04aee2ba23_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4f04aee2ba23_16.response = .yes :=
  triggered_iff check_4f04aee2ba23_16 e
example : tests check_4f04aee2ba23_16 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《七台河市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2235f6425
原文节选
第十五条（节选）　监督管理职能部门工作人员在祭祀管理工作中存在不作为、滥用职权、徇私舞弊等行为，尚不构成犯罪的，由其所在单位或者相关部门依法依规给予处分。
分句明示条件·完整前件与指定办理分支
-/
def check_5e45bb5eadd5_15 : Rule :=
  ⟨"监督管理职能部门工作人员在祭祀管理工作中存在不作为、滥用职权、徇私舞弊等行为，尚不构成犯罪的", "由其所在单位或者相关部门依法依规给予处分", .assignment⟩
theorem rule_5e45bb5eadd5_15 (e : Evidence) :
    applyRule check_5e45bb5eadd5_15 e = result check_5e45bb5eadd5_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5e45bb5eadd5_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5e45bb5eadd5_15.response = .yes :=
  triggered_iff check_5e45bb5eadd5_15 e
example : tests check_5e45bb5eadd5_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
