import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文节选
第十三条（节选）　文物保护单位保护范围和建设控制地带内原有的非文物建筑物、构筑物和其他设施，危害文物保护单位安全，或者破坏文物保护单位历史风貌的，依照有关的法律、法规予以处理。
完整前件与适用依据分支
-/
def check_982e49a788dd_13 : Rule :=
  ⟨"文物保护单位保护范围和建设控制地带内原有的非文物建筑物、构筑物和其他设施，危害文物保护单位安全，或者破坏文物保护单位历史风貌的", "依照有关的法律、法规予以处理", .referral⟩
theorem rule_982e49a788dd_13 (e : Evidence) :
    applyRule check_982e49a788dd_13 e = result check_982e49a788dd_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_982e49a788dd_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_982e49a788dd_13.response = .yes :=
  triggered_iff check_982e49a788dd_13 e
example : tests check_982e49a788dd_13 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
