import Std

/- 《浙江省生态环境保护条例》
浙江省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
-/

namespace LocalLaw.«浙江省».«本级».«浙江省生态环境保护条例»

/- 原文
第十七条　建立规划的生态环境影响评价与建设项目的生态环境影响评价联动机制。开发区（园区）、特色小镇等特定区域，已通过规划的生态环境影响评价的，建设项目可以按照国家和省有关规定简化生态环境影响评价程序。
建设项目含入河（海）排污口设置的，入河（海）排污口设置许可可以与建设项目的生态环境影响评价文件审批同步办理。
-/

/- 第十七条第一款的环评程序简化。特定区域内的建设项目，在规划已经通过生态环境影响评价并符合国家和省有关规定时，可以简化环评程序 -/
def maySimplifyProjectAssessment (inSpecifiedArea planAssessmentPassed
    meetsNationalRules meetsProvincialRules : Bool) : Bool :=
  inSpecifiedArea && planAssessmentPassed && meetsNationalRules && meetsProvincialRules

theorem simplificationUnavailableBeforePlanAssessmentPasses (inSpecifiedArea
    meetsNationalRules meetsProvincialRules : Bool) :
    maySimplifyProjectAssessment inSpecifiedArea false meetsNationalRules
      meetsProvincialRules = false := by
  cases inSpecifiedArea <;> rfl

example : maySimplifyProjectAssessment true true true true = true := rfl
example : maySimplifyProjectAssessment true false true true = false := rfl
example : maySimplifyProjectAssessment true true true false = false := rfl

/- 原文
第二十条　建立和实施全省统一的排污权有偿使用和交易制度，加强对排污权交易全过程监督管理。
省生态环境主管部门应当依托省公共数据平台建立全省统一的排污权交易系统，为排污权交易提供信息发布、供需对接等服务。排污权交易应当通过全省统一的排污权交易系统办理。
-/

/- 第二十条第二款排污权交易办理渠道。排污权交易应当通过全省统一的排污权交易系统办理 -/
def satisfiesTradingChannelRule (isEmissionRightTrade usesUnifiedSystem : Bool) : Bool :=
  !isEmissionRightTrade || usesUnifiedSystem

theorem emissionTradingRequiresUnifiedSystem (usesUnifiedSystem : Bool)
    (compliant : satisfiesTradingChannelRule true usesUnifiedSystem = true) :
    usesUnifiedSystem = true := by
  exact compliant

example : satisfiesTradingChannelRule true true = true := rfl
example : satisfiesTradingChannelRule true false = false := rfl
example : satisfiesTradingChannelRule false false = true := rfl

end LocalLaw.«浙江省».«本级».«浙江省生态环境保护条例»
