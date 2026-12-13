import Std

/- 《重庆市科学技术协会条例》
重庆市人民代表大会常务委员会 · 索引公布日 2010-07-30
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b22c729a5
-/

namespace LocalLaw.«重庆市».«重庆市科学技术协会条例»

/- 原文
第五条　市和区县（自治县）科协由同级自然科学、技术科学、工程技术及相关学科的学会、协会、研究会（以下简称学会）和下一级科协组成。科协是上述同级学会的业务主管单位，上级科协对下级科协进行业务指导。
-/

/- 市和区县科协对学会及下一级科协的业务关系。业务主管关系对应同级学会，业务指导关系对应下级科协。 -/
def associationRelations (sameLevelSociety nextLevelAssociation : Bool) : Bool × Bool :=
  (sameLevelSociety, nextLevelAssociation)

def associationMember (sameLevelSociety nextLevelAssociation : Bool) : Bool :=
  sameLevelSociety || nextLevelAssociation

theorem associationRelations_of_membership (sameLevelSociety nextLevelAssociation : Bool) :
    associationMember sameLevelSociety nextLevelAssociation = true ↔
      (associationRelations sameLevelSociety nextLevelAssociation).1 = true ∨
      (associationRelations sameLevelSociety nextLevelAssociation).2 = true := by
  simp [associationMember, associationRelations]

example : associationRelations true false = (true, false) := by decide
example : associationMember false true = true := by decide
example : associationMember false false = false := by decide

/- 原文
第十四条　市和区县（自治县）科协的行政、事业、基建和学术交流、科普经费列入同级财政预算。科协科普经费的财政预算，应按辖区内总人口年0.1元以上安排，并随财政经常性收入的增长幅度逐年增加。
科协的经费必须专款专用，管好用好，依法接受审计、财政监督。
-/

/- 科普经费最低预算和经费用途。同级财政科普经费预算按辖区人口每人每年至少十分钱安排，并随财政经常性收入增长幅度逐年增加；经费专款专用并依法接受审计和财政监督。 -/
def scienceBudgetComplies (population fundingInFen : Nat)
    (growthMet earmarked audited fiscallySupervised : Bool) : Bool :=
  decide (10 * population ≤ fundingInFen) && growthMet && earmarked && audited &&
    fiscallySupervised

theorem budgetGrowth_is_required (population fundingInFen : Nat)
    (earmarked audited fiscallySupervised : Bool) :
    scienceBudgetComplies population fundingInFen false earmarked audited fiscallySupervised =
      false := by
  simp [scienceBudgetComplies]

example : scienceBudgetComplies 100 1000 true true true true = true := by decide
example : scienceBudgetComplies 100 999 true true true true = false := by decide
example : scienceBudgetComplies 100 1000 true true false true = false := by decide

/- 原文
第二十一条　科协、学会及其事业单位的资产、经费和其它合法收入，任何组织和个人不得侵占、挪用和任意调拨，不得随意改变其隶属关系。
-/

/- 科协、学会及其事业单位财产与隶属关系的保护。分别禁止侵占、挪用、任意调拨财产或收入及随意改变隶属关系。 -/
def protectedPropertyViolation (seized misused arbitrarilyTransferred arbitraryAffiliationChange : Bool) :
    Bool :=
  seized || misused || arbitrarilyTransferred || arbitraryAffiliationChange

theorem protectedProperty_any_prohibited_act
    (seized misused arbitrarilyTransferred arbitraryAffiliationChange : Bool) :
    protectedPropertyViolation seized misused arbitrarilyTransferred arbitraryAffiliationChange =
      true ↔
      ((seized = true ∨ misused = true) ∨ arbitrarilyTransferred = true) ∨
        arbitraryAffiliationChange = true := by
  simp [protectedPropertyViolation]

example : protectedPropertyViolation false false false true = true := by decide
example : protectedPropertyViolation false false false false = false := by decide

end LocalLaw.«重庆市».«重庆市科学技术协会条例»


/- 《重庆市科学技术协会条例》
重庆市人民代表大会常务委员会 · 索引公布日 2010-07-30
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b22c729a5
-/

namespace LocalLaw.«重庆市».«本级».«重庆市科学技术协会条例».Extra9

/- 原文
第九条　农村专业技术协会是农村基层科协的组成部分，由区县（自治县）和乡、镇科协进行管理。
-/

/- 农村专业技术协会管理。作为基层科协组成，由县级和乡镇科协管理。 -/
def ruralScienceAssociationGovernance (constituentPartOfRuralScienceAssociation countyAssociationManages townshipAssociationManages : Bool) : Bool :=
  constituentPartOfRuralScienceAssociation && countyAssociationManages && townshipAssociationManages

theorem ruralScienceAssociationGovernanceIff (constituentPartOfRuralScienceAssociation countyAssociationManages townshipAssociationManages : Bool) :
    ruralScienceAssociationGovernance constituentPartOfRuralScienceAssociation countyAssociationManages townshipAssociationManages = true ↔ constituentPartOfRuralScienceAssociation = true ∧ countyAssociationManages = true ∧ townshipAssociationManages = true := by
  simp [ruralScienceAssociationGovernance, Bool.and_eq_true, and_assoc]

example : ruralScienceAssociationGovernance true true true = true := by decide
example : ruralScienceAssociationGovernance false true true = false := by decide
example : ruralScienceAssociationGovernance true false true = false := by decide
example : ruralScienceAssociationGovernance true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市科学技术协会条例».Extra9
