import Std

/- 《济南市黄河流域水资源节约集约利用规定》
济南市人民代表大会常务委员会 · 索引公布日 2023-01-11，施行日 2023-04-01
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11a84145c09
-/

namespace LocalLaw.«山东省».«济南市».«济南市黄河流域水资源节约集约利用规定»

/- 原文
第十八条　在公共机构、公共建筑、高耗水行业和服务业以及高效节水灌溉、公共管网漏损控制和水环境治理等项目中，引导和推动用水单位采用合同节水管理。
-/

/- 全文。引导所列机构行业项目采用合同节水管理。 -/
def waterPerformanceContract18 (waterUser publicInstitutionOrBuilding waterIntensiveBusiness efficientIrrigation leakReduction environmentalGovernance : Bool) : Bool := waterUser && (publicInstitutionOrBuilding || waterIntensiveBusiness || efficientIrrigation || leakReduction || environmentalGovernance)
theorem waterPerformanceContract18Positive : waterPerformanceContract18 true false false false true false = true := rfl
example : waterPerformanceContract18 true false false false true false = true := rfl
example : waterPerformanceContract18 false false false false true false = false := rfl

end LocalLaw.«山东省».«济南市».«济南市黄河流域水资源节约集约利用规定»
