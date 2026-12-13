import Std

/- 《大连市畜禽养殖污染防治条例》
大连市人民代表大会常务委员会 · 索引公布日 2021-12-06，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市畜禽养殖污染防治条例»

/- 原文
第十二条　市及有关区（市）县人民政府应当根据畜禽养殖污染防治规划，依法组织划定畜禽禁止养殖区域，并向社会公布。
-/

/- 禁止养殖区域的划定与公布。市及有关区（市）县政府根据污染防治规划依法组织划定并公布 -/
def zoningDutyMet (isResponsibleGovernment followsPlan lawfullyDesignated published : Bool) : Bool :=
  !isResponsibleGovernment || (followsPlan && lawfullyDesignated && published)

theorem no_completion_without_publication (followsPlan lawfullyDesignated : Bool) :
    zoningDutyMet true followsPlan lawfullyDesignated false = false := by
  simp [zoningDutyMet]

example : zoningDutyMet true true true true = true := by decide
example : zoningDutyMet true true false true = false := by decide

/- 原文
第十六条　新建、改建、扩建畜禽养殖场、养殖小区，应当符合国土空间规划、畜牧业发展规划和畜禽养殖污染防治规划，满足动物防疫条件，并依法进行环境影响评价。
畜禽养殖场所的生产设施用地、附属设施用地应当符合法律法规和设施农用地管理有关规定。
-/

/- 新建、改建、扩建项目和场所设施用地。项目须满足三项规划和两项法定条件，用地须符合法律法规和设施农用地管理规定 -/
def projectRequirementsMet
    (spatialPlan livestockPlan pollutionPlan animalHealthConditions impactAssessment : Bool) : Bool :=
  spatialPlan && livestockPlan && pollutionPlan && animalHealthConditions && impactAssessment

def facilityLandRequirementsMet
    (productionLandLawful productionLandManagement ancillaryLandLawful ancillaryLandManagement : Bool) : Bool :=
  productionLandLawful && productionLandManagement && ancillaryLandLawful && ancillaryLandManagement

theorem project_requires_impact_assessment
    (spatialPlan livestockPlan pollutionPlan animalHealthConditions : Bool) :
    projectRequirementsMet spatialPlan livestockPlan pollutionPlan animalHealthConditions false = false := by
  simp [projectRequirementsMet]

example : projectRequirementsMet true true true true true = true := by decide
example : projectRequirementsMet true false true true true = false := by decide
example : facilityLandRequirementsMet true true true true = true := by decide
example : facilityLandRequirementsMet true true true false = false := by decide

/- 原文
第四十条　本条例下列用语的含义：
（一）畜禽，是指国务院畜牧兽医行政主管部门公布的畜禽遗传资源目录内规定的畜禽。
（二）畜禽养殖废弃物，是指畜禽养殖过程中产生的废弃物，包括粪、尿、垫料、冲洗水、动物尸体、饲料残渣和臭气等。
（三）畜禽养殖场、养殖小区，是指达到辽宁省人民政府确定的养殖规模标准的畜禽集中饲养场所。
畜禽养殖专业户，是指常年生猪存栏量一百头以上不满五百头的从事畜禽养殖活动的单位和个人。
畜禽养殖散户，是指常年生猪存栏量十头以上不满一百头的从事畜禽养殖活动的单位和个人。
其他畜禽养殖量以折算成猪的当量确定养殖规模。
（四）畜禽散养密集区，是指以分散养殖单元为主，以畜禽养殖设施或者场所与居民生活区混杂为主要特点，畜禽养殖量与人口数量的比值超过县级人民政府确定的限制值或者畜禽养殖量超过县级人民政府确定的载畜量的区域。
-/

/- 畜禽及养殖相关用语。按公布目录和产生环节判定畜禽与养殖废弃物，分别按省定集中养殖规模、常年存栏猪当量区间和县定密度限制判定其余用语 -/
def isLivestock (inPublishedResourceCatalogue : Bool) : Bool := inPublishedResourceCatalogue

def isLivestockWaste (isWaste generatedDuringFarming : Bool) : Bool :=
  isWaste && generatedDuringFarming

def isFarmOrCommunity (centralizedSite meetsProvincialScale : Bool) : Bool :=
  centralizedSite && meetsProvincialScale

def isProfessionalHousehold (engagesInFarming : Bool) (yearRoundPigEquivalent : Nat) : Bool :=
  engagesInFarming && decide (100 ≤ yearRoundPigEquivalent ∧ yearRoundPigEquivalent < 500)

def isSmallHousehold (engagesInFarming : Bool) (yearRoundPigEquivalent : Nat) : Bool :=
  engagesInFarming && decide (10 ≤ yearRoundPigEquivalent ∧ yearRoundPigEquivalent < 100)

def isDenseDispersedArea
    (predominantlyDispersed mixedWithResidential ratioExceedsCountyLimit
      stockExceedsCountyCapacity : Bool) : Bool :=
  predominantlyDispersed && mixedWithResidential &&
    (ratioExceedsCountyLimit || stockExceedsCountyCapacity)

theorem one_hundred_is_professional_only :
    isProfessionalHousehold true 100 = true ∧ isSmallHousehold true 100 = false := by decide

example : isSmallHousehold true 10 = true := by decide
example : isSmallHousehold true 9 = false := by decide
example : isProfessionalHousehold true 499 = true := by decide
example : isProfessionalHousehold true 500 = false := by decide
example : isDenseDispersedArea true true false true = true := by decide
example : isDenseDispersedArea true true false false = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市畜禽养殖污染防治条例»
