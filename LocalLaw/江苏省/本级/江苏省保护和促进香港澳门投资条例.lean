import Std

/- 《江苏省保护和促进香港澳门投资条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-03-27，施行日 2025-03-27
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
-/

namespace LocalLaw.«江苏省».«本级».«江苏省保护和促进香港澳门投资条例»

/- 原文
第二十三条　支持符合条件的港澳投资制造业项目纳入重大项目清单，提供支持保障，并加强相关要素的协调服务。
港澳投资企业可以申请制造业单项冠军和专精特新“小巨人”企业（产品）认定，获得认定的，按照国家和本省有关规定同等享受支持待遇。
-/

/- 第二款认定后的同等支持待遇。港澳投资企业获得制造业单项冠军或专精特新“小巨人”企业（产品）认定，并符合国家和本省相关待遇规定时，按规定同等享受支持待遇。 -/
def equalManufacturingSupport
    (hkMacauEnterprise champion littleGiant supportRulesMet : Bool) : Bool :=
  hkMacauEnterprise && (champion || littleGiant) && supportRulesMet

theorem equalManufacturingSupportConditions
    (hkMacauEnterprise champion littleGiant supportRulesMet : Bool) :
    equalManufacturingSupport hkMacauEnterprise champion littleGiant supportRulesMet = true ↔
      hkMacauEnterprise = true ∧ (champion = true ∨ littleGiant = true) ∧
        supportRulesMet = true := by
  cases hkMacauEnterprise <;> cases champion <;> cases littleGiant <;>
    cases supportRulesMet <;> decide

example : equalManufacturingSupport true false true true = true := by decide
example : equalManufacturingSupport true false false true = false := by decide

/- 原文
第四十五条　港澳投资者个人及其随行家属和港澳投资企业中的港澳职工及其随行家属，可以按照国家有关规定申请法律援助。
-/

/- 法律援助的申请主体。申请主体包括港澳投资者个人、港澳投资企业中的港澳职工及这两类人员的随行家属，并按国家有关规定申请。 -/
def mayApplyForInvestmentLegalAid
    (personalInvestor enterpriseEmployee accompanyingFamily nationalRulesMet : Bool) : Bool :=
  (personalInvestor || enterpriseEmployee || accompanyingFamily) && nationalRulesMet

theorem legalAidFamilyConditions (familyOfInvestor familyOfEmployee nationalRulesMet : Bool) :
    mayApplyForInvestmentLegalAid false false (familyOfInvestor || familyOfEmployee)
      nationalRulesMet = true ↔
      (familyOfInvestor = true ∨ familyOfEmployee = true) ∧ nationalRulesMet = true := by
  cases familyOfInvestor <;> cases familyOfEmployee <;> cases nationalRulesMet <;> decide

example : mayApplyForInvestmentLegalAid false false true true = true := by decide
example : mayApplyForInvestmentLegalAid true false false false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省保护和促进香港澳门投资条例»
