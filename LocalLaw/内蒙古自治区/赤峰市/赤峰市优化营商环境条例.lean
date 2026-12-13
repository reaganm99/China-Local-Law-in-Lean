import Std

/- 《赤峰市优化营商环境条例》
赤峰市人民代表大会常务委员会 · 索引公布日 2025-08-07，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
-/

namespace LocalLaw.«内蒙古自治区».«赤峰市».«赤峰市优化营商环境条例»

/- 原文
第二十九条　市、旗县区人民政府及其有关部门应当创新人才引进、培养和使用机制，对市场主体需求的高层次人才在医疗社保、住房安居、配偶安置、子女入学等方面提供便利。优化市场主体用工服务，支持市场主体采用灵活用工等方式，引导有需求的市场主体开展共享用工合作。
-/

/- 人才便利及共享用工引导。市场主体需求的高层次人才对应便利，存在共享用工需求的市场主体对应合作引导。 -/
def talentConvenience (marketDemand highLevel : Bool) : Bool :=
  marketDemand && highLevel

def sharedEmploymentGuidance (marketEntity sharedEmploymentNeed : Bool) : Bool :=
  marketEntity && sharedEmploymentNeed

theorem sharedEmploymentIndependent (highLevel : Bool) :
    talentConvenience false highLevel = false ∧ sharedEmploymentGuidance true true = true := by
  simp [talentConvenience, sharedEmploymentGuidance]

example : talentConvenience true true = true := by decide
example : talentConvenience true false = false := by decide
example : sharedEmploymentGuidance true false = false := by decide

/- 原文
第三十九条　人民法院应当畅通涉企诉讼绿色通道，深化繁简分流机制改革，强化民事、行政、刑事程序衔接，依托人民法院在线服务平台，推进全流程网上办案，为市场主体提供智能、便捷和公正的诉讼服务。
-/

/- 涉企诉讼服务工作要求。法院应畅通绿色通道、深化繁简分流改革、强化三类程序衔接并依托在线服务平台推进全流程网上办案。 -/
def enterpriseLitigationMeasures (greenChannel caseDiversion procedureCoordination
    courtPlatform fullProcessOnline : Bool) : Bool :=
  greenChannel && caseDiversion && procedureCoordination && courtPlatform && fullProcessOnline

theorem coordinationRequired (greenChannel caseDiversion courtPlatform fullProcessOnline : Bool) :
    enterpriseLitigationMeasures greenChannel caseDiversion false courtPlatform fullProcessOnline = false := by
  simp [enterpriseLitigationMeasures]

example : enterpriseLitigationMeasures true true true true true = true := by decide
example : enterpriseLitigationMeasures true true true false true = false := by decide

end LocalLaw.«内蒙古自治区».«赤峰市».«赤峰市优化营商环境条例»
