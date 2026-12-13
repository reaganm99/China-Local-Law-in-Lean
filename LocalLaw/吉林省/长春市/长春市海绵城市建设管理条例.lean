import Std

/- 《长春市海绵城市建设管理条例》
长春市人民代表大会常务委员会 · 索引公布日 2023-10-08，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
-/

namespace LocalLaw.«吉林省».«长春市».«长春市海绵城市建设管理条例»

/- 原文
第十四条　位于地质灾害易发区、特殊污染源地区内的建设项目，以及不适宜实施海绵城市建设的历史文化保护工程、桥梁、隧道、照明、零星修缮、应急抢险工程、临时建筑、清淤工程、保密工程等建设项目，在建设审批环节，对其海绵城市控制指标可以不作强制性要求，由建设单位根据项目特点因地制宜落实海绵城市建设内容。
-/

/- 全文。法定项目审批时可不强制海绵指标，由建设者因地制宜落实。 -/
def spongeCityException14 (approvalStage geologicalRisk specialPollution unsuitableListedProject siteAdaptation : Bool) : Bool := approvalStage && (geologicalRisk || specialPollution || unsuitableListedProject) && siteAdaptation
theorem spongeCityException14Positive : spongeCityException14 true false false true true = true := rfl
example : spongeCityException14 true false false true true = true := rfl
example : spongeCityException14 true false false true false = false := rfl

end LocalLaw.«吉林省».«长春市».«长春市海绵城市建设管理条例»
