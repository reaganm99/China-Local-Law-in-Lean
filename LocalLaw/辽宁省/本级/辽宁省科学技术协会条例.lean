import Std

/- 《辽宁省科学技术协会条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2025-09-26，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省科学技术协会条例»

/- 原文
第七条　科协应当密切联系科学技术工作者，依法反映科学技术工作者的建议、意见和诉求，维护科学技术工作者的合法权益。
科协及其所属学会、协会、研究会和基层组织的合法权益受法律保护。
-/

/- 科协联系服务科学技术工作者的职责。核对科协是否密切联系科学技术工作者、依法反映其建议意见和诉求，并维护其合法权益。 -/
def workerServiceDutiesMet (maintainsCloseContact lawfullyConveysViews
    protectsLawfulRights : Bool) : Bool :=
  maintainsCloseContact && lawfullyConveysViews && protectsLawfulRights

theorem workerServiceMissingRightsProtection (contact conveyed : Bool) :
    workerServiceDutiesMet contact conveyed false = false := by
  cases contact <;> cases conveyed <;> decide

example : workerServiceDutiesMet true true true = true := by decide
example : workerServiceDutiesMet true false true = false := by decide

/- 原文
第十九条　科协应当推动现代科技场馆体系建设，支持培育科普教育基地，鼓励和支持高等学校、科研院所、企业的重点实验室、产品和科技成果展示室、特色车间等更多社会资源面向公众开放，引导社会力量参与科普创作与科学传播，推进科技资源科普化、科普资源数字化。
-/

/- 科协推动科普场馆和科普教育基地的职责。同时核对科协推动现代科技场馆体系建设及支持培育科普教育基地两项职责。 -/
def venueAndEducationDutiesMet (promotesModernVenueSystem
    supportsScienceEducationBases : Bool) : Bool :=
  promotesModernVenueSystem && supportsScienceEducationBases

theorem venuePromotionAloneInsufficient (promotesVenues : Bool) :
    venueAndEducationDutiesMet promotesVenues false = false := by
  cases promotesVenues <;> decide

example : venueAndEducationDutiesMet true true = true := by decide
example : venueAndEducationDutiesMet false true = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省科学技术协会条例»
