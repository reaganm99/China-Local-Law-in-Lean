import Std

/- 《吕梁市非物质文化遗产保护条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2017-10-11，施行日 2017-11-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市非物质文化遗产保护条例»

/- 原文
第十六条　对客观存续条件已经消失或者基本消失的非物质文化遗产代表性项目，市、县（市、区）文化主管部门应当建立记忆项目名录，组织开展调查，收集相关资料和实物，建立文字、图片、音像等资料档案库。
-/

/- 代表性项目记忆名录。代表性项目的客观存续条件已经消失或者基本消失时，触发建立记忆项目名录的要求。 -/
def requiresMemoryList (representative lost substantiallyLost : Bool) : Bool :=
  representative && (lost || substantiallyLost)

theorem substantialLossTriggersMemoryList (lost : Bool) :
    requiresMemoryList true lost true = true := by
  cases lost <;> decide

example : requiresMemoryList true true false = true := by decide
example : requiresMemoryList true false false = false := by decide

/- 原文
第十八条　对具有生产性技艺和社会需求，能够转化为文化产品和文化服务的非物质文化遗产代表性项目，市、县（市、区）人民政府及其有关部门应当扶持、引导、规范其合理开发利用。
任何单位和个人开发利用非物质文化遗产项目，应当保持传统工艺流程的整体性和核心技艺的真实性。
基于非物质文化遗产所产生的著作权、商标权等知识产权，依法予以保护。
-/

/- 生产性技艺项目合理开发利用。扶持、引导和规范合理开发利用的条件包括代表性、生产性技艺、社会需求和可转化为文化产品和文化服务。 -/
def requiresDevelopmentSupport (representative productive demand convertible : Bool) : Bool :=
  representative && productive && demand && convertible

theorem noDemandDoesNotTriggerSupport (representative productive convertible : Bool) :
    requiresDevelopmentSupport representative productive false convertible = false := by
  cases representative <;> cases productive <;> cases convertible <;> decide

example : requiresDevelopmentSupport true true true true = true := by decide
example : requiresDevelopmentSupport true true true false = false := by decide

/- 原文
第十九条　市、县（市、区）人民政府对非物质文化遗产代表性项目数量集中、特色鲜明、形式和内涵保持完整的村镇、街区或者特定区域，可以依法设立文化生态保护区，实施整体保护。
市、县（市、区）文化主管部门应当会同规划、国土资源等部门制定保护区专项规划，报本级人民政府批准后实施。文化生态保护区的历史风貌和传统文化生态应予以保持，不得破坏其依存的自然景观和人居环境。
-/

/- 文化生态保护区设立。村镇、街区或特定区域内代表性项目数量集中、特色鲜明且形式和内涵保持完整时，满足该款列出的区域条件。 -/
def meetsEcologicalAreaConditions
    (eligibleArea clustered distinctive intactForm intactContent : Bool) : Bool :=
  eligibleArea && clustered && distinctive && intactForm && intactContent

theorem incompleteContentPreventsEligibility :
    meetsEcologicalAreaConditions true true true true false = false := by decide

example : meetsEcologicalAreaConditions true true true true true = true := by decide
example : meetsEcologicalAreaConditions true false true true true = false := by decide

end LocalLaw.«山西省».«吕梁市».«吕梁市非物质文化遗产保护条例»
