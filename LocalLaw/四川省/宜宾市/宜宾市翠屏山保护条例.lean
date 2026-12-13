import Std

/- 《宜宾市翠屏山保护条例》
宜宾市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
-/

namespace LocalLaw.«四川省».«宜宾市».«宜宾市翠屏山保护条例»

/- 原文
第四条　翠屏山的保护坚持科学规划、统一管理、永续利用和公众参与的原则。
-/

/- 翠屏山保护原则。同时体现科学规划、统一管理、永续利用及公众参与。 -/
def principlesMet (planning unified sustainable participation : Bool) : Bool :=
  planning && unified && sustainable && participation
theorem participationRequired (p u s : Bool) :
    principlesMet p u s false = false := by simp [principlesMet]
example : principlesMet true true true true = true := by decide
example : principlesMet true false true true = false := by decide

/- 原文
第七条　翠屏山的规划、建设、保护和管理经费纳入翠屏区人民政府财政预算。
-/

/- 翠屏山财政预算。规划、建设、保护及管理经费纳入翠屏区政府财政预算。 -/
def expensesBudgeted (planning construction protection management : Bool) : Bool :=
  planning && construction && protection && management
theorem managementBudgetRequired (p c r : Bool) :
    expensesBudgeted p c r false = false := by simp [expensesBudgeted]
example : expensesBudgeted true true true true = true := by decide
example : expensesBudgeted true false true true = false := by decide

/- 原文
第三十条　在翠屏山内开展或者进行下列活动，应当依法办理审批手续的，有关主管部门作出批准决定前，应当征求翠屏山保护管理机构的意见。
（一）新增石刻、碑碣、雕塑等；
（二）开展影视拍摄、文艺演出；
（三）其他可能影响生态环境的活动。
-/

/- 批准前征求意见。山内所列活动依法须审批时，作出批准决定前应征求保护管理机构意见。 -/
inductive MountainActivity where
  | newMonument | filming | performance | otherEcologicalImpact | other
def consultationRequired (inside approvalRequired : Bool) (activity : MountainActivity) : Bool :=
  inside && approvalRequired && (match activity with
    | .other => false
    | _ => true)
theorem filmingRequiresConsultation : consultationRequired true true .filming = true := by decide
example : consultationRequired true true .newMonument = true := by decide
example : consultationRequired true false .performance = false := by decide

end LocalLaw.«四川省».«宜宾市».«宜宾市翠屏山保护条例»
