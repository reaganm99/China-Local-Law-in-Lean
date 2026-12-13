import Std

/- 《阳泉市红色文化资源保护传承条例》
阳泉市人民代表大会常务委员会 · 索引公布日 2021-12-09，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市红色文化资源保护传承条例»

/- 原文
第十条　市、县(区)人民政府文化和旅游行政主管部门会同同级退役军人事务行政主管部门、档案和史志研究机构根据红色文化资源调查认定的实际情况，确定备选名单，按照有关规定经批准后，由市、县（区）人民政府公布本级红色文化资源保护名录。
县（区）人民政府应当在列入保护名录的有关红色文化资源设置保护标志。
-/

/- 保护名录公布。候选名单以调查认定情况为依据，经有关批准后由本级政府公布 -/
def publicationTriggered (surveyBased jointlyIdentified approved : Bool) : Bool :=
  surveyBased && jointlyIdentified && approved

theorem approvalRequiredForPublication (surveyBased jointlyIdentified : Bool) :
    publicationTriggered surveyBased jointlyIdentified false = false := by
  cases surveyBased <;> cases jointlyIdentified <;> rfl

example : publicationTriggered true true true = true := rfl
example : publicationTriggered true true false = false := rfl

/- 原文
第十七条　国有红色文化资源应当向公众免费开放。
除法律规定不宜公开的外，红色文化资源档案和相关数据信息应当向社会公开，便于公众查询。
-/

/- 档案与相关数据公开。红色文化资源档案及相关数据应向社会公开，法律规定不宜公开的除外 -/
def disclosureRequired (resourceArchive relatedData legallyUnsuitable : Bool) : Bool :=
  (resourceArchive || relatedData) && !legallyUnsuitable

theorem statutoryExceptionBlocksDisclosure (resourceArchive relatedData : Bool) :
    disclosureRequired resourceArchive relatedData true = false := by
  cases resourceArchive <;> cases relatedData <;> rfl

example : disclosureRequired false true false = true := rfl
example : disclosureRequired true false true = false := rfl

end LocalLaw.«山西省».«阳泉市».«阳泉市红色文化资源保护传承条例»
