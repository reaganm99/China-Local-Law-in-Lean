import Std

/- 《内蒙古自治区非物质文化遗产保护条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2017-05-26，施行日 2017-07-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区非物质文化遗产保护条例»

/- 原文
第三十二条　非物质文化遗产调查，应当真实、准确、全面记录非物质文化遗产信息，收集属于非物质文化遗产组成部分的代表性实物；对调查中所取得的资料和实物，进行科学规范的整理，妥善保存，防止损毁、流失。
-/

/- 非物质文化遗产调查。调查信息须真实、准确、全面，收集代表性实物，并规范整理和妥善保存取得的资料和实物。 -/
def surveyComplies
    (truthful accurate complete collected organized preserved : Bool) : Bool :=
  truthful && accurate && complete && collected && organized && preserved

theorem incomplete_record_precludes_survey_compliance
    (truthful accurate collected organized preserved : Bool) :
    surveyComplies truthful accurate false collected organized preserved = false := by
  simp [surveyComplies]

example : surveyComplies true true true true true true = true := by decide
example : surveyComplies true true true true true false = false := by decide

/- 原文
第四十六条　非物质文化遗产学术研究机构、保护工作机构，图书馆、文化馆、博物馆、科技馆、美术馆、档案馆、青少年活动中心、工人文化宫、社区文化活动中心、苏木乡镇文化站、嘎查村文化室等公共文化机构，以及利用财政性资金举办的文艺表演团体、演出场所经营单位，应当根据各自业务范围，有计划地开展非物质文化遗产的整理、研究、学术交流和非物质文化遗产代表性项目的宣传、展示。
-/

/- 非物质文化遗产有关机构的保护工作。研究、保护工作机构和公共文化机构，以及使用财政性资金举办的文艺表演团体或演出场所经营单位，应在业务范围内有计划地开展条文所列工作。 -/
def heritageWorkDuty
    (researchOrProtection publicCulture performanceOrVenue fiscallyFunded : Bool) : Bool :=
  researchOrProtection || publicCulture || (performanceOrVenue && fiscallyFunded)

theorem fiscal_funding_controls_performance_entity_coverage (fiscallyFunded : Bool) :
    heritageWorkDuty false false true fiscallyFunded = fiscallyFunded := by
  rfl

example : heritageWorkDuty false true false false = true := by decide
example : heritageWorkDuty false false true false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区非物质文化遗产保护条例»
