import Std

/- 《运城市关圣文化建筑群保护条例》
运城市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281990755a6c
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281990755a6c
-/

namespace LocalLaw.«山西省».«运城市».«运城市关圣文化建筑群保护条例»

/- 原文
第七条　关圣文化建筑群保护经费和资金应当专款专用，接受财政、审计等相关部门的监督。
-/

/- 保护经费和资金。保护经费和资金须专款专用，并接受财政、审计等相关部门的监督。 -/
def protectionFundsCompliant (dedicatedUse oversightAccepted : Bool) : Bool :=
  dedicatedUse && oversightAccepted

theorem fundComplianceNeedsBoth (dedicatedUse oversightAccepted : Bool) :
    protectionFundsCompliant dedicatedUse oversightAccepted = true ↔
      dedicatedUse = true ∧ oversightAccepted = true := by
  cases dedicatedUse <;> cases oversightAccepted <;> decide

example : protectionFundsCompliant true true = true := by decide
example : protectionFundsCompliant true false = false := by decide

/- 原文
第十七条　违反本条例第十二条第（一）、（二）、（三）项的规定，由关圣文化建筑群保护管理机构予以制止；违反第（四）项的规定，由关圣文化建筑群保护管理机构予以警告，责令恢复原状，可以处二百元以下的罚款；违反第（五）项的规定，由关圣文化建筑群保护管理机构予以警告，并处二百元以下的罚款。
-/

/- 违反第十二条第四、五项规定的罚款。违反第四项时可以处二百元以下罚款；违反第五项时须并处二百元以下罚款。两项均须警告，第四项还须责令恢复原状。 -/
inductive FineViolation where
  | itemFour
  | itemFive

def compliantSanction (violation : FineViolation) (warning restorationOrder : Bool)
    (fine : Option Nat) : Bool :=
  warning && (match violation with
    | .itemFour => restorationOrder && (match fine with
        | none => true
        | some amount => decide (amount ≤ 200))
    | .itemFive => match fine with
        | none => false
        | some amount => decide (amount ≤ 200))

theorem omittingFineDistinguishesItems (warning restorationOrder : Bool) :
    compliantSanction .itemFour warning restorationOrder none =
      (warning && restorationOrder) ∧
    compliantSanction .itemFive warning restorationOrder none = false := by
  cases warning <;> cases restorationOrder <;> decide

example : compliantSanction .itemFive true false (some 200) = true := by decide
example : compliantSanction .itemFive true false (some 201) = false := by decide

end LocalLaw.«山西省».«运城市».«运城市关圣文化建筑群保护条例»
