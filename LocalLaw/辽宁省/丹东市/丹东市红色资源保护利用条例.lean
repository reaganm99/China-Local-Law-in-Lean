import Std

/- 《丹东市红色资源保护利用条例》
丹东市人民代表大会常务委员会 · 索引公布日 2024-04-08，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0
-/

namespace LocalLaw.«辽宁省».«丹东市».«丹东市红色资源保护利用条例»

/- 原文
第十三条　市、县（市、区）人民政府对列入红色资源名录的不可移动红色资源组织设置保护标识。保护标识样式由市文化和旅游主管部门会同相关主管部门提出，报市人民政府审核确定。
对于上述范围内已经消失但列入红色资源名录的不可移动红色资源参照前款组织设置纪念标识。
-/

/- 不可移动红色资源的标识种类。按名录、不可移动以及是否消失三项事实确定本条的标识要求 -/
inductive RedResourceMarker where
  | protection | memorial
  deriving DecidableEq

def requiredRedMarker (listed immovable disappeared : Bool) : Option RedResourceMarker :=
  if listed && immovable then
    if disappeared then some .memorial else some .protection
  else none

theorem memorialMarkerIff (listed immovable disappeared : Bool) :
    requiredRedMarker listed immovable disappeared = some .memorial ↔
      listed = true ∧ immovable = true ∧ disappeared = true := by
  cases listed <;> cases immovable <;> cases disappeared <;> decide

example : requiredRedMarker true true true = some .memorial := by decide
example : requiredRedMarker true true false = some .protection := by decide
example : requiredRedMarker false true true ≠ some .memorial := by decide

/- 原文
第十八条　非国有红色资源所有权人不具备保护能力，市、县（市、区）人民政府可以根据保护的实际需要，在公平、自愿的基础上依法通过购买、置换、托管、接受捐赠等方式保护红色资源，法律、法规规定需要评估的，依法开展评估。
-/

/- 市、县（市、区）人民政府介入保护及评估。对非国有资源，以所有权人缺乏保护能力、实际保护需要和公平自愿作为该款介入条件；对介入措施另核验法律法规是否要求评估 -/
structure RedResourceIntervention where
  nonStateOwned : Prop
  ownerLacksAbility : Prop
  neededForProtection : Prop
  fairBasis : Prop
  voluntaryBasis : Prop
  assessmentRequiredByLaw : Prop

def canInterveneForRedResource (f : RedResourceIntervention) : Prop :=
  f.nonStateOwned ∧ f.ownerLacksAbility ∧ f.neededForProtection ∧
    f.fairBasis ∧ f.voluntaryBasis

def mustAssessRedResourceIntervention (f : RedResourceIntervention) : Prop :=
  canInterveneForRedResource f ∧ f.assessmentRequiredByLaw

theorem assessmentRequiresVoluntaryBasis (f : RedResourceIntervention)
    (h : mustAssessRedResourceIntervention f) : f.voluntaryBasis :=
  h.1.2.2.2.2

example : mustAssessRedResourceIntervention ⟨True, True, True, True, True, True⟩ :=
  ⟨⟨trivial, trivial, trivial, trivial, trivial⟩, trivial⟩
example : ¬ mustAssessRedResourceIntervention ⟨True, True, True, True, False, True⟩ :=
  fun h => assessmentRequiresVoluntaryBasis _ h

end LocalLaw.«辽宁省».«丹东市».«丹东市红色资源保护利用条例»
