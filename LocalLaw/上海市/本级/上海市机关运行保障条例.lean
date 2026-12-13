import Std

/- 《上海市机关运行保障条例》
上海市人民代表大会常务委员会 · 索引公布日 2022-09-22，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490
-/

namespace LocalLaw.«上海市».«本级».«上海市机关运行保障条例»

/- 原文
第六条　本市加强与长江三角洲区域其他省市在机关运行保障领域的合作交流，构建机关事务政策共研、标准共建、信息共享等合作机制，探索公务出行、能源节约等领域的合作，为区域协同发展提供高质量服务保障。
-/

/- 全文。与长三角其他省市合作，涵盖机关事务政策、标准、信息及出行节能。 -/
def regionalAgencyCooperation6 (yangtzeDeltaPartner agencyOperations policyResearch sharedStandards informationSharing operationalCooperation : Bool) : Bool := yangtzeDeltaPartner && agencyOperations && (policyResearch || sharedStandards || informationSharing || operationalCooperation)
theorem regionalAgencyCooperation6Positive : regionalAgencyCooperation6 true true false true false false = true := rfl
example : regionalAgencyCooperation6 true true false true false false = true := rfl
example : regionalAgencyCooperation6 false true false true false false = false := rfl

end LocalLaw.«上海市».«本级».«上海市机关运行保障条例»
