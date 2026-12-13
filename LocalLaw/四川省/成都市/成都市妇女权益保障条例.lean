import Std

/- 《成都市妇女权益保障条例》
成都市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612821d39d63a8
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
-/

namespace LocalLaw.«四川省».«成都市».«成都市妇女权益保障条例»

/- 原文
第一条　为了保障妇女的合法权益，促进男女平等，根据《中华人民共和国妇女权益保障法》等法律、法规的规定，结合成都市实际，制定本条列。
-/

/- 立法目的。以妇女合法权益保障及男女平等为本条所列两项目的 -/
def womenRightsPurposes (protectLawfulRights promoteGenderEquality : Bool) : Bool :=
  protectLawfulRights && promoteGenderEquality

theorem womenRightsPurposesOfAllConditions (protectLawfulRights promoteGenderEquality : Bool) :
    womenRightsPurposes protectLawfulRights promoteGenderEquality = true ↔ protectLawfulRights = true ∧ promoteGenderEquality = true := by
  cases protectLawfulRights <;> cases promoteGenderEquality <;> decide

example : womenRightsPurposes true true = true := rfl
example : womenRightsPurposes true false = false := rfl

/- 原文
第二十四条　国家机关、社会团体、企业事业单位、基层群众自治组织及其工作人员在处理、报道妇女的事务时，涉及个人隐私的，应当予以保密。
-/

/- 隐私保密。所列主体处理或报道妇女事务时涉及个人隐私的须保密 -/
def confidentialityRequired (coveredActor handlesOrReportsWomensMatter involvesPersonalPrivacy : Bool) : Bool :=
  coveredActor && handlesOrReportsWomensMatter && involvesPersonalPrivacy

theorem confidentialityRequiredOfAllConditions (coveredActor handlesOrReportsWomensMatter involvesPersonalPrivacy : Bool) :
    confidentialityRequired coveredActor handlesOrReportsWomensMatter involvesPersonalPrivacy = true ↔ coveredActor = true ∧ handlesOrReportsWomensMatter = true ∧ involvesPersonalPrivacy = true := by
  cases coveredActor <;> cases handlesOrReportsWomensMatter <;> cases involvesPersonalPrivacy <;> decide

example : confidentialityRequired true true true = true := rfl
example : confidentialityRequired true true false = false := rfl

/- 原文
第三十条　本条例所称的家庭暴力是指行为人以殴打、捆绑、残害、强行限制人身自由或者以精神折磨、胁迫等其它手段，给其家庭成员的身体、精神等造成一定伤害后果的行为。
-/

/- 定义的共同条件。仅刻画所列手段作用于家庭成员并造成一定伤害的共同条件 -/
def domesticViolenceDefinitionApplies (usesCoveredMeans affectedFamilyMember causedSpecifiedHarm : Bool) : Bool :=
  usesCoveredMeans && affectedFamilyMember && causedSpecifiedHarm

theorem domesticViolenceDefinitionAppliesOfAllConditions (usesCoveredMeans affectedFamilyMember causedSpecifiedHarm : Bool) :
    domesticViolenceDefinitionApplies usesCoveredMeans affectedFamilyMember causedSpecifiedHarm = true ↔ usesCoveredMeans = true ∧ affectedFamilyMember = true ∧ causedSpecifiedHarm = true := by
  cases usesCoveredMeans <;> cases affectedFamilyMember <;> cases causedSpecifiedHarm <;> decide

example : domesticViolenceDefinitionApplies true true true = true := rfl
example : domesticViolenceDefinitionApplies true true false = false := rfl

/- 原文
第三十五条　市和区（市）县人民政府可以根据实际情况设立或者指定家庭暴力庇护场所，为遭受家庭暴力要求庇护的妇女提供临时住处。
6.  法律责任
-/

/- 庇护住处的对象。临时住处面向遭受家庭暴力且要求庇护的妇女 -/
def withinShelterBeneficiaries (woman experiencedDomesticViolence requestedShelter : Bool) : Bool :=
  woman && experiencedDomesticViolence && requestedShelter

theorem withinShelterBeneficiariesOfAllConditions (woman experiencedDomesticViolence requestedShelter : Bool) :
    withinShelterBeneficiaries woman experiencedDomesticViolence requestedShelter = true ↔ woman = true ∧ experiencedDomesticViolence = true ∧ requestedShelter = true := by
  cases woman <;> cases experiencedDomesticViolence <;> cases requestedShelter <;> decide

example : withinShelterBeneficiaries true true true = true := rfl
example : withinShelterBeneficiaries true true false = false := rfl

/- 原文
第三十六条　违反本条例第十六条、第二十四条规定，侵害妇女合法权益造成民事损害的，依法承担民事赔偿责任;违反相关行政管理规定的，依法给予行政处罚;构成犯罪的，依法追究刑事责任。
-/

/- 民事赔偿。违反第十六条或第二十四条并侵害妇女合法权益、造成民事损害的，依法承担赔偿责任 -/
def civilCompensationRequired (violatesArticle16Or24 infringesLawfulRights causesCivilDamage : Bool) : Bool :=
  violatesArticle16Or24 && infringesLawfulRights && causesCivilDamage

theorem civilCompensationRequiredOfAllConditions (violatesArticle16Or24 infringesLawfulRights causesCivilDamage : Bool) :
    civilCompensationRequired violatesArticle16Or24 infringesLawfulRights causesCivilDamage = true ↔ violatesArticle16Or24 = true ∧ infringesLawfulRights = true ∧ causesCivilDamage = true := by
  cases violatesArticle16Or24 <;> cases infringesLawfulRights <;> cases causesCivilDamage <;> decide

example : civilCompensationRequired true true true = true := rfl
example : civilCompensationRequired true true false = false := rfl

/- 原文
第三十九条　违反本条例第二十三条第一款规定的，由行为人所在工作单位根据情节轻重进行教育或者处分;行为人没有工作单位的，由公安机关进行教育、训诫;造成民事损害的，依法承担民事赔偿责任;违反相关行政管理规定的，依法给予行政处罚;构成犯罪的，依法追究刑事责任。
-/

/- 单位教育或处分。违反第二十三条第一款且有工作单位的，由该单位视情节教育或处分 -/
def employerHandlesViolation (violatesArticle23Paragraph1 hasEmployer : Bool) : Bool :=
  violatesArticle23Paragraph1 && hasEmployer

theorem employerHandlesViolationOfAllConditions (violatesArticle23Paragraph1 hasEmployer : Bool) :
    employerHandlesViolation violatesArticle23Paragraph1 hasEmployer = true ↔ violatesArticle23Paragraph1 = true ∧ hasEmployer = true := by
  cases violatesArticle23Paragraph1 <;> cases hasEmployer <;> decide

example : employerHandlesViolation true true = true := rfl
example : employerHandlesViolation true false = false := rfl

/- 原文
第四十一条　违反本条例第三十二条第二款规定的，应当实施行政问责，由其所在单位或者上级机关责令改正;情节严重的，由其行政管理部门或者监察部门对直接负责的主管人员和其他直接责任人员给予行政处分;构成犯罪的，依法追究刑事责任。
-/

/- 严重情形行政处分。违反第三十二条第二款且情节严重的，主管部门或监察部门处分直接负责人员 -/
def administrativeDisciplineRequired (violatesArticle32Paragraph2 seriousCircumstances directlyResponsible : Bool) : Bool :=
  violatesArticle32Paragraph2 && seriousCircumstances && directlyResponsible

theorem administrativeDisciplineRequiredOfAllConditions (violatesArticle32Paragraph2 seriousCircumstances directlyResponsible : Bool) :
    administrativeDisciplineRequired violatesArticle32Paragraph2 seriousCircumstances directlyResponsible = true ↔ violatesArticle32Paragraph2 = true ∧ seriousCircumstances = true ∧ directlyResponsible = true := by
  cases violatesArticle32Paragraph2 <;> cases seriousCircumstances <;> cases directlyResponsible <;> decide

example : administrativeDisciplineRequired true true true = true := rfl
example : administrativeDisciplineRequired true true false = false := rfl

end LocalLaw.«四川省».«成都市».«成都市妇女权益保障条例»
