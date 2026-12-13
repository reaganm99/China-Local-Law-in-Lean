import Std

/- 《酒泉市农田防护林保护条例》
酒泉市人民代表大会常务委员会 · 索引公布日 2025-10-13，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a47a05da8779a
-/

namespace LocalLaw.«甘肃省».«酒泉市».«酒泉市农田防护林保护条例»

/- 原文
第三条　农田防护林建设、管理和保护遵循政府主导、社会参与、统一规划、科学管理、严格保护的原则。
-/

/- 防护林管理原则。建设、管理和保护须遵循政府主导、社会参与、统一规划、科学管理、严格保护。 -/
def socialParticipationRequiredRule (government participation unified scientific strict : Bool) : Bool :=
  government && participation && unified && scientific && strict

theorem socialParticipationRequired : socialParticipationRequiredRule true false true true true = false := by
  decide

example : socialParticipationRequiredRule true true true true true = true := by decide
example : socialParticipationRequiredRule true true false true true = false := by decide

/- 原文
第五条　市、县（市、区）人民政府统一领导本行政区域内农田防护林规划、建设、管理和保护工作，将农田防护林规划、建设、管理和保护工作纳入国民经济和社会发展规划及年度计划，所需经费列入本级财政预算。
农田防护林建设、管理和保护工作，实行属地管理，纳入发展目标责任考核和林长制考核体系。
-/

/- 市县政府计划预算和考核。工作须纳入发展规划和年度计划，经费列入本级预算，并纳入两项考核。 -/
def budgetRequiredRule (plan annual budget targetReview forestChiefReview : Bool) : Bool :=
  plan && annual && budget && targetReview && forestChiefReview

theorem budgetRequired : budgetRequiredRule true true false true true = false := by
  decide

example : budgetRequiredRule true true true true true = true := by decide
example : budgetRequiredRule true true true true false = false := by decide

/- 原文
第七条　乡镇人民政府严格落实属地管理职责，履行农田防护林管理和保护责任。
村（居）民委员会协助做好农田防护林灌溉、病虫害防治、巡护等相关工作。加强宣传教育，引导村民自觉参与农田防护林建设和保护。
-/

/- 基层职责分工。乡镇政府履行属地管理和保护责任，村居委员会承担协助和宣传引导工作。 -/
def villageCommitteeAssistsRule (township assistanceRole : Bool) : Bool :=
  township != assistanceRole

theorem villageCommitteeAssists : villageCommitteeAssistsRule false true = true := by
  decide

example : villageCommitteeAssistsRule true false = true := by decide
example : villageCommitteeAssistsRule false false = false := by decide

/- 原文
第十条　农田防护林规划建设应当坚持为农业生产服务，遵循因害设防、因地制宜、节约用地的原则，充分利用农村道路、沟渠、田坎等现有空间新建和完善农田林网。现有空间不足的，在符合国土空间规划等有关规划和用途管制的前提下，可以通过适当调整土地利用类型和优化用地布局，合理规划建设农田防护林，而且应当符合农田防护林建设相关标准，尽量少占耕地、避让永久基本农田，防止或者避免挤占耕地空间、影响农作物播种面积。
-/

/- 现有空间不足时的调整条件。在现有空间不足时，调整土地利用和布局以建设防护林须符合相关规划、用途管制和建设标准。 -/
def landUseControlsRequiredRule (insufficient planning useControls standards : Bool) : Bool :=
  insufficient && planning && useControls && standards

theorem landUseControlsRequired : landUseControlsRequiredRule true true false true = false := by
  decide

example : landUseControlsRequiredRule true true true true = true := by decide
example : landUseControlsRequiredRule false true true true = false := by decide

/- 原文
第十四条　农田防护林建设应当优先使用抗逆性强的乡土树种和林木良种，注重优化树种结构和配置模式，因地制宜合理布局林带的走向、间距和宽度。农田防护林栽植应当达到相关技术规程规定的标准。
引进林木种苗应当依照有关法律法规。不得引进危害生物安全的外来树种，不得使用未经检疫、带有病虫害的林木种苗以及其他不符合质量标准的苗木。
-/

/- 栽植技术规程。防护林栽植须达到相关技术规程标准。 -/
def plantingStandardRequiredRule (sensibleLayout meetsPlantingStandard : Bool) : Bool :=
  sensibleLayout && meetsPlantingStandard

theorem plantingStandardRequired : plantingStandardRequiredRule true false = false := by
  decide

example : plantingStandardRequiredRule true true = true := by decide
example : plantingStandardRequiredRule false true = false := by decide

/- 原文
第二十一条　市、县（市、区）人民政府根据生态保护需要，可以划定农田防护林禁伐的范围和期限，并向社会公布。
禁伐期内，除更新改造、有害生物防治、应对自然灾害、土地整治项目、重大工程建设和科学研究外，一律禁止采伐农田防护林。
-/

/- 禁伐公布和期限。市县政府可以因生态保护需要划定禁伐范围和期限，并向社会公布。 -/
def publicationRequiredRule (scopeSet durationSet published : Bool) : Bool :=
  scopeSet && durationSet && published

theorem publicationRequired : publicationRequiredRule true true false = false := by
  decide

example : publicationRequiredRule true true true = true := by decide
example : publicationRequiredRule true false true = false := by decide

/- 原文
第二十七条　违反本条例规定，依法应当给予处罚的，依照有关法律、法规。
-/

/- 处罚依据。违反条例且依法应处罚的，依照有关法律法规处理。 -/
def penaltyBasisRequiredRule (violation legallyPunishable : Bool) : Bool :=
  violation && legallyPunishable

theorem penaltyBasisRequired : penaltyBasisRequiredRule true false = false := by
  decide

example : penaltyBasisRequiredRule true true = true := by decide
example : penaltyBasisRequiredRule false true = false := by decide

end LocalLaw.«甘肃省».«酒泉市».«酒泉市农田防护林保护条例»
