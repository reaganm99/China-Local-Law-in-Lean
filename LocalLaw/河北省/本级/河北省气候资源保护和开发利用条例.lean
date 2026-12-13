import Std

/- 《河北省气候资源保护和开发利用条例》
河北省人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2023-11-30
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130
-/

namespace LocalLaw.«河北省».«本级».«河北省气候资源保护和开发利用条例»

/- 原文
第五条　县级以上人民政府气象主管机构负责本行政区域内气候资源保护和开发利用工作的指导监督，组织开展气候资源探测、调查、区划和评估论证等工作。
县级以上人民政府其他有关部门按照规定的职责，做好气候资源保护和开发利用相关工作。
-/

/- 气象主管机构的属地职责。县级以上人民政府气象主管机构在本行政区域内负责指导监督与组织有关工作 -/
def assignedMeteorologicalOversight
    (countyLevelOrAbove meteorologicalOffice withinJurisdiction : Bool) : Bool :=
  countyLevelOrAbove && meteorologicalOffice && withinJurisdiction

theorem withinJurisdictionRequiresQualifiedMeteorologicalOffice
    (countyLevelOrAbove meteorologicalOffice : Bool) :
    assignedMeteorologicalOversight countyLevelOrAbove meteorologicalOffice true =
      (countyLevelOrAbove && meteorologicalOffice) := by
  cases countyLevelOrAbove <;> cases meteorologicalOffice <;> decide

example : assignedMeteorologicalOversight true true true = true := by decide
example : assignedMeteorologicalOversight true true false = false := by decide
example : assignedMeteorologicalOversight false true true = false := by decide

/- 原文
第三十七条　本条例下列用语的含义是：
（一）气候资源探测，是指以利用气象仪器仪表等观测设施、设备对气候资源相关的气象要素和现象等进行系统观察、测量和推算的活动；
（二）气候可行性论证，是指依据已有的气候资料，运用科学手段和方法，对规划和建设项目的气候适宜性、风险性以及规划和建设项目可能对局地气候产生的影响进行分析、预测和评估，并提出预防或者减轻不良影响的对策、措施；
（三）气候容量，是指一个地区特定气候资源所能够承载的自然生态系统和人类社会经济活动的数量、强度和规模。
-/

/- 气候可行性论证定义。论证依据已有气候资料和科学方法，分析预测评估适宜性、风险性和局地影响，并提出预防或减轻不良影响的措施 -/
def meetsClimateFeasibilityDefinition
    (existingClimateData scientificMethods assessesSuitability assessesRisk
      assessesLocalImpact proposesMitigationOrPrevention : Bool) : Bool :=
  existingClimateData && scientificMethods && assessesSuitability && assessesRisk &&
    assessesLocalImpact && proposesMitigationOrPrevention

theorem proposalRequiredAfterOtherElements (proposal : Bool) :
    meetsClimateFeasibilityDefinition true true true true true proposal = proposal := rfl

example : meetsClimateFeasibilityDefinition true true true true true true = true := by decide
example : meetsClimateFeasibilityDefinition true true true true true false = false := by decide
example : meetsClimateFeasibilityDefinition true true true true false true = false := by decide

end LocalLaw.«河北省».«本级».«河北省气候资源保护和开发利用条例»
