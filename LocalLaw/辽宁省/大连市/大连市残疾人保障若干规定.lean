import Std

/- 《大连市残疾人保障若干规定》
大连市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161280173e142ec
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280173e142ec
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市残疾人保障若干规定»

/- 原文
第二十四条　残疾人持残疾人证除享受国家、省规定的优惠或者照顾外，还可以享受优先就医、免费使用公共卫生间、免收人力资源和社会保障部门的档案委托保管费，以及市或者区（市）县人民政府及政府有关部门规定的其他优惠或者照顾。
-/

/- 持证优惠中的公共卫生间与档案保管。持证残疾人可免费使用公共卫生间，并免缴人社部门档案委托保管费。 -/
inductive BenefitService where
  | restroom (isPublic : Bool)
  | entrustedArchive (isHumanResourcesDepartment : Bool)

def article24WaivesFee (holdsCard : Bool) (service : BenefitService) : Bool :=
  holdsCard && (match service with
    | .restroom isPublic => isPublic
    | .entrustedArchive isHumanResourcesDepartment => isHumanResourcesDepartment)

theorem cardCoversBothModeledServices :
    article24WaivesFee true (.restroom true) = true ∧
    article24WaivesFee true (.entrustedArchive true) = true := by decide

example : article24WaivesFee true (.restroom true) = true := by decide
example : article24WaivesFee true (.entrustedArchive false) = false := by decide
example : article24WaivesFee false (.restroom true) = false := by decide

/- 原文
第二十五条　残疾人持残疾人证享有免费乘坐市内公共汽车、电车、地铁等公共交通工具的待遇，并可以免费携带随身必备的辅助器具。
-/

/- 市内公共交通与随身必备辅助器具。持证残疾人免费乘坐市内公共交通，并可免费携带随身必备的辅助器具。 -/
def article25FreeRide (holdsCard localPublicTransit : Bool) : Bool :=
  holdsCard && localPublicTransit

def article25FreeAid (holdsCard localPublicTransit essentialCarryAlongAid : Bool) : Bool :=
  article25FreeRide holdsCard localPublicTransit && essentialCarryAlongAid

theorem rideBenefitIndependentOfAidNecessity :
    article25FreeRide true true = true ∧ article25FreeAid true true false = false := by decide

example : article25FreeAid true true true = true := by decide
example : article25FreeAid true false true = false := by decide
example : article25FreeRide false true = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市残疾人保障若干规定»
