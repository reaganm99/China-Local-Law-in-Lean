import Std

/- 《上海市防汛条例》
上海市人民代表大会常务委员会 · 索引公布日 2021-11-25，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
-/

namespace LocalLaw.«上海市».«本级».«上海市防汛条例»

/- 原文
第十一条　防汛预案是指对台风、暴雨、高潮和洪水可能引起的灾害进行防汛抢险、减轻灾害的对策、措施和应急部署，包括防汛风险分析、组织体系与职责、预防与预警、应急响应、应急保障、后期处置等内容。
-/

/- 全文。防汛预案包括风险、组织职责、预警、响应、保障和后处置。 -/
def floodPlanCompleteness11 (riskAnalysis responsibilities preventionWarning response support aftermath : Bool) : Bool := riskAnalysis && responsibilities && preventionWarning && response && support && aftermath
theorem floodPlanCompleteness11Positive : floodPlanCompleteness11 true true true true true true = true := rfl
example : floodPlanCompleteness11 true true true true true true = true := rfl
example : floodPlanCompleteness11 true true true true false true = false := rfl

/- 原文
第三十三条　出现重大险情需要请求当地驻军、武警部队给予防汛抢险支援的，由市或者区防汛指挥机构与当地驻军、武警部队联系安排。
-/

/- 联络职责。重大险情需要驻军或武警支援时由市区防汛指挥机构协调。 -/
def floodSupportCoordinator33 (majorDanger localAssistanceNeeded cityCommand districtCommand : Bool) : Bool := majorDanger && localAssistanceNeeded && (cityCommand || districtCommand)
theorem floodSupportCoordinator33Positive : floodSupportCoordinator33 true true false true = true := rfl
example : floodSupportCoordinator33 true true false true = true := rfl
example : floodSupportCoordinator33 true false false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市防汛条例»
