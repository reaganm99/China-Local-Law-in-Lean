import Std

/- 《拉萨市物业管理条例》
拉萨市人民代表大会常务委员会 · 索引公布日 2023-06-12，施行日 2023-08-01
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
-/

namespace LocalLaw.«西藏自治区».«拉萨市».«拉萨市物业管理条例»

/- 原文
第四十八条　物业服务区域内发生下列情形之一的，物业服务人应当及时采取应急措施并向相关主管部门、专业经营单位报告：
（一）发生火灾、水患、爆炸或者自然灾害等造成人员伤亡或者危及建筑物安全的；
（二）建筑物及其附属设施设备发生安全隐患，且难以排除，严重危及业主、建筑物安全的；
（三）发生群体性事件的；
（四）其他严重影响业主正常生活的。
-/

/- 全文。物业服务区域内发生列举情形，物业服务人及时应急并向主管部门和专业经营单位报告。 -/
def propertyEmergencyReport48 (propertyServiceProvider withinServiceArea disasterCausesInjuryOrBuildingThreat unresolvedSeriousHazard groupIncident otherSeriousDisruption : Bool) : Bool := propertyServiceProvider && withinServiceArea && (disasterCausesInjuryOrBuildingThreat || unresolvedSeriousHazard || groupIncident || otherSeriousDisruption)
theorem propertyEmergencyReport48Positive : propertyEmergencyReport48 true true false true false false = true := rfl
example : propertyEmergencyReport48 true true false true false false = true := rfl
example : propertyEmergencyReport48 true false true true true true = false := rfl

end LocalLaw.«西藏自治区».«拉萨市».«拉萨市物业管理条例»
