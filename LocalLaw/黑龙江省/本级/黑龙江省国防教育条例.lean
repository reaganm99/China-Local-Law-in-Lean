import Std

/- 《黑龙江省国防教育条例》
黑龙江省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127c668a10734
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c668a10734
-/

namespace LocalLaw.«黑龙江省».«本级».«黑龙江省国防教育条例»

/- 原文
第三条　国防教育是国民教育的组成部分，应当纳入整个国民教育体系。\
-/

/- 国民教育体系的课程归属。第三条要求将本条例所指教育纳入国民教育体系。 -/
def educationInclusionSatisfied (coveredEducation includedInNationalSystem : Bool) : Bool :=
  !coveredEducation || includedInNationalSystem

theorem education_inclusion_satisfies_article (coveredEducation : Bool) :
    educationInclusionSatisfied coveredEducation true = true := by
  simp [educationInclusionSatisfied]

example : educationInclusionSatisfied true true = true := by decide
example : educationInclusionSatisfied true false = false := by decide

/- 原文
第十五条　国防教育的经常性费用，分别列入同级财政计划，财政部门应当予以保证。举办大型国防教育活动所需经费，一事一报批。\
各部门、各单位的国防教育经费，由本部门、本单位的经费开支。学校的国防教育经费，按分级办学的原则，予以解决。鼓励各种社会组织和个人自愿资助国防教育事业。 \
-/

/- 教育经费保障及审批。经常性费用列入同级财政计划并由财政部门保障，大型教育活动经费逐项报批。部门、单位的经费由各自负担，学校经费按分级办学原则解决。 -/
def educationBudgetSatisfied (sameLevelPlan fundingGuaranteed largeEvent separatelySubmitted : Bool) :
    Bool :=
  sameLevelPlan && fundingGuaranteed && (!largeEvent || separatelySubmitted)

def educationFundingResponsibilitySatisfied (school ownBudget schoolLevelFunding : Bool) :
    Bool :=
  if school then schoolLevelFunding else ownBudget

theorem large_event_requires_separate_submission (sameLevelPlan fundingGuaranteed : Bool) :
    educationBudgetSatisfied sameLevelPlan fundingGuaranteed true false = false := by
  simp [educationBudgetSatisfied]

example : educationBudgetSatisfied true true true true = true := by decide
example : educationBudgetSatisfied true true true false = false := by decide
example : educationBudgetSatisfied true false false false = false := by decide
example : educationFundingResponsibilitySatisfied true false true = true := by decide
example : educationFundingResponsibilitySatisfied false false true = false := by decide

/- 原文
第十八条　开展国防教育可以利用院校、民兵预备役训练基地和\"民兵青年之家\"等相对固定的国防教育场所。\
革命历史纪念馆（堂）和烈士陵园等场所应为国防教育活动提供方便。\
-/

/- 纪念场所提供教育活动便利。仅建模第二款的公共场所协助义务。革命历史纪念馆（堂）、烈士陵园等场所应为本条例所指教育活动提供便利。 -/
def memorialSiteFacilitationRequired (coveredMemorialSite coveredEducationActivity : Bool) :
    Bool :=
  coveredMemorialSite && coveredEducationActivity

theorem memorial_site_facilitation_required :
    memorialSiteFacilitationRequired true true = true := by decide

example : memorialSiteFacilitationRequired true true = true := by decide
example : memorialSiteFacilitationRequired false true = false := by decide
example : memorialSiteFacilitationRequired true false = false := by decide

end LocalLaw.«黑龙江省».«本级».«黑龙江省国防教育条例»
