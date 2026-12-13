import Std

/- 《太原市晋阳古城遗址保护管理条例》
太原市人民代表大会常务委员会 · 索引公布日 2017-12-04，施行日 2017-12-04
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31
-/

namespace LocalLaw.«山西省».«太原市».«太原市晋阳古城遗址保护管理条例»

/- 原文
第十条　市人民政府根据保护晋阳古城遗址的实际需要，经省人民政府批准，可以在晋阳古城遗址保护范围外划出一定的建设控制地带，并予以公布。
-/

/- 保护范围外建设控制地带。存在实际保护需要且经省人民政府批准时，市人民政府可以在保护范围外划出建设控制地带，并予以公布。 -/
def canDesignateZone (needsProtection provincialApproval outsideProtectedArea : Bool) : Bool :=
  needsProtection && provincialApproval && outsideProtectedArea

def mustPublishDesignation (designated : Bool) : Bool :=
  designated

theorem designationNeedsProtection (needsProtection : Bool) :
    canDesignateZone needsProtection true true = needsProtection ∧
      mustPublishDesignation true = true := by
  cases needsProtection <;> exact ⟨rfl, rfl⟩

example : canDesignateZone true true true = true := rfl
example : canDesignateZone true true false = false := rfl

/- 原文
第二十八条　有关行政管理部门及晋阳古城遗址保护管理机构的工作人员,违反本条例规定，滥用职权、玩忽职守、徇私舞弊,尚未构成犯罪的，依法给予处分；构成犯罪的,依法追究刑事责任。
-/

/- 工作人员责任分流。有关工作人员违反条例并实施所列失职违法行为的，按是否构成犯罪区分处分和刑事责任。 -/
inductive StaffLiability where
  | outsideArticle
  | discipline
  | criminal

def staffLiability (coveredStaff violatesOrdinance abuse neglect favoritism crime : Bool) :
    StaffLiability :=
  if coveredStaff && violatesOrdinance && (abuse || neglect || favoritism) then
    if crime then .criminal else .discipline
  else .outsideArticle

theorem liabilityDependsOnCrime (crime : Bool) :
    staffLiability true true false true false crime =
      (if crime then .criminal else .discipline) := by
  cases crime <;> rfl

example : staffLiability true true true false false true = .criminal := rfl
example : staffLiability true true false false true false = .discipline := rfl
example : staffLiability true false true false false true = .outsideArticle := rfl

end LocalLaw.«山西省».«太原市».«太原市晋阳古城遗址保护管理条例»
