import Std

/- 《上海市促进大型科学仪器设施共享规定》
上海市人民代表大会常务委员会 · 索引公布日 2021-11-25，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
-/

namespace LocalLaw.«上海市».«本级».«上海市促进大型科学仪器设施共享规定»

/- 原文
第二十八条　本市将管理单位为长三角区域其他省市用户提供大型科学仪器设施共享服务的情况，纳入大型科学仪器设施共享评估范围，并作为对管理单位实施奖励的依据。
-/

/- 全文。向长三角其他省市用户提供共享服务，纳入评估并作奖励依据。 -/
def regionalInstrumentSharingAssessment28 (managementOrganization largeInstrumentSharing userFromOtherDeltaRegion assessment rewardBasis : Bool) : Bool := managementOrganization && largeInstrumentSharing && userFromOtherDeltaRegion && (assessment || rewardBasis)
theorem regionalInstrumentSharingAssessment28Positive : regionalInstrumentSharingAssessment28 true true true false true = true := rfl
example : regionalInstrumentSharingAssessment28 true true true false true = true := rfl
example : regionalInstrumentSharingAssessment28 true true false false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市促进大型科学仪器设施共享规定»
