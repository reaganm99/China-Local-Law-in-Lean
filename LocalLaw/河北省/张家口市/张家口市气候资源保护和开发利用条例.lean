import Std

/- 《张家口市气候资源保护和开发利用条例》
张家口市人民代表大会常务委员会 · 索引公布日 2024-12-05，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc78a1c2a5a
-/

namespace LocalLaw.«河北省».«张家口市».«张家口市气候资源保护和开发利用条例»

/- 原文
第十七条　开发利用太阳能、风能等气候资源，开发利用单位应当严守生态保护红线，避免或者减少对生态环境的破坏。项目建设或者施工单位应当防止工程实施和开发利用对山体、植被、道路、水土、野生动植物等方面的不利影响，项目建成后应当予以生态修复。
-/

/- 项目建成后的生态修复义务。气候资源开发利用工程的建设或施工单位在项目建成后应当生态修复 -/
def restorationDue (climateResourceProject isConstructionOwner isContractor completed : Bool) : Bool :=
  climateResourceProject && (isConstructionOwner || isContractor) && completed

theorem restoration_due_after_completion (isConstructionOwner isContractor : Bool)
    (responsible : isConstructionOwner = true ∨ isContractor = true) :
    restorationDue true isConstructionOwner isContractor true = true := by
  rcases responsible with h | h
  · simp [restorationDue, h]
  · simp [restorationDue, h]

example : restorationDue true false true true = true := by decide
example : restorationDue true true false false = false := by decide

/- 原文
第二十四条　违反本条例规定的行为，法律、法规已规定法律责任的，依照其规定处理。
-/

/- 既有法律责任规定的适用。违反本条例且法律或法规已规定相应法律责任时依照该规定处理 -/
def applyExistingLiability (violatesOrdinance liabilityInLaw liabilityInRegulation : Bool) : Bool :=
  violatesOrdinance && (liabilityInLaw || liabilityInRegulation)

theorem referral_requires_existing_liability (violatesOrdinance : Bool) :
    applyExistingLiability violatesOrdinance false false = false := by
  simp [applyExistingLiability]

example : applyExistingLiability true false true = true := by decide
example : applyExistingLiability false true false = false := by decide

end LocalLaw.«河北省».«张家口市».«张家口市气候资源保护和开发利用条例»
