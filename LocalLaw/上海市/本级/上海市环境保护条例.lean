import Std

/- 《上海市环境保护条例》
上海市人民代表大会常务委员会 · 索引公布日 2022-07-21，施行日 2022-08-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
-/

namespace LocalLaw.«上海市».«本级».«上海市环境保护条例»

/- 原文
第九条　本市加强环境治理数字化建设，依托"一网通办""一网统管"平台，运用大数据、物联网、人工智能等现代信息技术，加强环境监管等信息的归集、共享和应用，提升环境治理智能化水平。
-/

/- 全文。本市依托政务平台归集、共享和应用环境监管信息。 -/
def environmentDigitalGovernance9 (cityGovernance governmentPlatform informationCollection informationSharing enabledUse : Bool) : Bool := cityGovernance && governmentPlatform && informationCollection && informationSharing && enabledUse
theorem environmentDigitalGovernance9Positive : environmentDigitalGovernance9 true true true true true = true := rfl
example : environmentDigitalGovernance9 true true true true true = true := rfl
example : environmentDigitalGovernance9 true true true false true = false := rfl

/- 原文
第五十九条　本市加强对用于环境污染治理和生态环境保护的微生物菌剂的环境安全管理。
微生物菌剂提供单位应当对所提供的微生物菌剂进行环境安全评价。开展环境安全评价的单位，应当具备微生物分类鉴定、特性检测和环境保护研究或者评价的能力，并根据有关技术导则进行评价。微生物菌剂应用单位应当使用通过环境安全评价的微生物菌剂。
-/

/- 评价合规门槛。应用单位须使用通过环境安全评价的微生物菌剂。 -/
def environmentAssessmentGate59 (applicationUnit remediationProduct passedEnvironmentalSafetyAssessment : Bool) : Bool := applicationUnit && remediationProduct && passedEnvironmentalSafetyAssessment
theorem environmentAssessmentGate59Positive : environmentAssessmentGate59 true true true = true := rfl
example : environmentAssessmentGate59 true true true = true := rfl
example : environmentAssessmentGate59 true true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市环境保护条例»
