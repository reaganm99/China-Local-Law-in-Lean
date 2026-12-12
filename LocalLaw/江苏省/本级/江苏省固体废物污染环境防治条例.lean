import Std

/- 《江苏省固体废物污染环境防治条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
-/

namespace LocalLaw.«江苏省».«本级».«江苏省固体废物污染环境防治条例»

/- 原文
第七条　省人民政府根据国家有关规定，与长三角等区域其他省市建立固体废物污染环境联防联治机制，开展固体废物跨省转移管理等工作区域合作，推动固体废物污染环境防治信息互通共联、利用处置能力协作共享、环境风险协管共防。
设区的市人民政府可以协商建立跨行政区域固体废物污染环境联防联治机制，加强信息共享、区域合作和执法联动。
-/

/- 设区的市人民政府建立跨行政区域联防联治机制。设区的市人民政府可以协商建立跨行政区域固体废物污染环境联防联治机制。 -/
def permitsMunicipalJointMechanism (districtedCityGovernment negotiated crossAdministrativeAreas :
    Bool) : Bool :=
  districtedCityGovernment && negotiated && crossAdministrativeAreas

theorem negotiated_municipal_mechanism_permitted :
    permitsMunicipalJointMechanism true true true = true := by decide

example : permitsMunicipalJointMechanism true false true = false := by decide
example : permitsMunicipalJointMechanism false true true = false := by decide
example : permitsMunicipalJointMechanism true true false = false := by decide

/- 原文
第十二条　对产生、贮存、利用、处置固体废物的建设项目依法进行生态环境影响评价时，应当按照有关规定和技术规范对建设项目产生的固体废物种类、数量、利用或者处置方式、生态环境影响以及生态环境风险等进行评价，对危险废物的危险特性进行分析，提出切实可行的污染环境防治对策措施。
建设单位应当依法对配套建设的固体废物污染环境防治设施进行验收，验收报告应当包括固体废物产生、贮存、利用、处置情况和环境风险防范措施等内容，并依法向社会公开。
-/

/- 配套设施验收报告的列明事项与依法公开。对配套建设的固体废物污染环境防治设施进行验收时，报告应包括产生、贮存、利用、处置情况和环境风险防范措施，并依法向社会公开。模型检查该款明确列出的报告要件。 -/
def meetsAcceptanceReportRequirements (generation storage utilization disposal riskPrevention
    lawfullyPublished : Bool) : Bool :=
  generation && storage && utilization && disposal && riskPrevention && lawfullyPublished

theorem undisclosed_report_fails (generation storage utilization disposal riskPrevention : Bool) :
    meetsAcceptanceReportRequirements generation storage utilization disposal riskPrevention
      false = false := by
  simp [meetsAcceptanceReportRequirements]

example : meetsAcceptanceReportRequirements true true true true true true = true := by decide
example : meetsAcceptanceReportRequirements true true true true true false = false := by decide
example : meetsAcceptanceReportRequirements true true false true true true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省固体废物污染环境防治条例»
