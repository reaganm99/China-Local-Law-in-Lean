import Std

/- 《福州市城市公园管理办法》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612864a98b239a
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
-/

namespace LocalLaw.«福建省».«福州市».«福州市城市公园管理办法»

/- 原文
第十条　公园建设中的园林绿化部分和非营业性建设项目，依照税法和城市园林绿化法规免收有关税费。
-/

/- 公园建设中有关税费的减免范围。依照税法和城市园林绿化法规对园林绿化部分及非营业性建设项目免收有关税费 -/
def parkConstructionExemptionApplies (parkConstruction landscaping nonBusiness
    meetsTaxAndLandscapingRules : Bool) : Bool :=
  parkConstruction && (landscaping || nonBusiness) && meetsTaxAndLandscapingRules

theorem eitherListedParkConstructionQualifies (landscaping nonBusiness : Bool)
    (listed : landscaping = true ∨ nonBusiness = true) :
    parkConstructionExemptionApplies true landscaping nonBusiness true = true := by
  rcases listed with h | h <;> simp [parkConstructionExemptionApplies, h]

example : parkConstructionExemptionApplies true false true true = true := rfl
example : parkConstructionExemptionApplies true false false true = false := rfl
example : parkConstructionExemptionApplies true true false false = false := rfl

end LocalLaw.«福建省».«福州市».«福州市城市公园管理办法»
