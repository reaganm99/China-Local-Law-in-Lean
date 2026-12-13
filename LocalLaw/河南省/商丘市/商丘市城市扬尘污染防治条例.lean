import Std

/- 《商丘市城市扬尘污染防治条例》
商丘市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28
-/

namespace LocalLaw.«河南省».«商丘市».«商丘市城市扬尘污染防治条例»

/- 原文
第二十七条　城乡一体化示范区管委会根据市人民政府的委托，按照本条例做好本辖区内的扬尘污染防治及其监督管理工作。
-/

/- 城乡一体化示范区管委会在本辖区内承担的职责。市人民政府委托与本辖区条件共同限定参照本条例开展的扬尘污染防治及监督管理工作。 -/
inductive DustWork where
  | preventionAndControl
  | supervisionAndManagement
  deriving DecidableEq

def assignedDustWork (delegatedByCityGovernment inDemonstrationZone : Bool) :
    List DustWork :=
  if delegatedByCityGovernment && inDemonstrationZone then
    [.preventionAndControl, .supervisionAndManagement]
  else []

theorem dutiesRequireDelegationAndJurisdiction
    (delegatedByCityGovernment inDemonstrationZone : Bool) (work : DustWork) :
    work ∈ assignedDustWork delegatedByCityGovernment inDemonstrationZone ↔
      delegatedByCityGovernment = true ∧ inDemonstrationZone = true := by
  cases delegatedByCityGovernment <;> cases inDemonstrationZone <;> cases work <;>
    decide

example : DustWork.supervisionAndManagement ∈ assignedDustWork true true := by decide
example : DustWork.preventionAndControl ∉ assignedDustWork false true := by decide
example : DustWork.supervisionAndManagement ∉ assignedDustWork true false := by decide

end LocalLaw.«河南省».«商丘市».«商丘市城市扬尘污染防治条例»
