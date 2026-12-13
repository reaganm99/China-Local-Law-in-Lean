import Std

/- 《上海市急救医疗服务条例》
上海市人民代表大会常务委员会 · 索引公布日 2020-05-14，施行日 2020-05-15
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
-/

namespace LocalLaw.«上海市».«本级».«上海市急救医疗服务条例»

/- 原文
第十六条　院前急救人员的薪酬待遇，根据其岗位职责、工作负荷、服务质量、服务效果等因素合理确定。
-/

/- 全文。院前急救人员薪酬依岗位职责、负荷、服务质量和效果合理确定。 -/
def prehospitalPayFactors16 (prehospitalStaff roleDuties workload quality outcomes : Bool) : Bool := prehospitalStaff && roleDuties && workload && quality && outcomes
theorem prehospitalPayFactors16Positive : prehospitalPayFactors16 true true true true true = true := rfl
example : prehospitalPayFactors16 true true true true true = true := rfl
example : prehospitalPayFactors16 true true true true false = false := rfl

/- 原文
第二十六条　本市建立、健全陆上、水面、空中等门类齐全的立体化院前急救网络，加大政府扶持力度，实现陆上与水面、空中急救一体化。
-/

/- 全文。建立陆上、水面、空中一体化院前急救网络并由政府扶持。 -/
def integratedEmergencyNetwork26 (cityProgram ground water air integration governmentSupport : Bool) : Bool := cityProgram && ground && water && air && integration && governmentSupport
theorem integratedEmergencyNetwork26Positive : integratedEmergencyNetwork26 true true true true true true = true := rfl
example : integratedEmergencyNetwork26 true true true true true true = true := rfl
example : integratedEmergencyNetwork26 true true false true true true = false := rfl

/- 原文
第二十七条　对重大或者特别重大突发事件中的急救医疗，必要时，由应急医疗专家对现场患者情况进行专业判断后，由院前急救机构送往相关的医疗机构进行救治。
-/

/- 机构职责。重大或特别重大事件必要时经专家判断后，由院前急救机构转送相关医疗机构。 -/
def majorEmergencyTransfer27 (majorEvent especiallyMajorEvent necessary expertAssessmentCompleted prehospitalAgency : Bool) : Bool := (majorEvent || especiallyMajorEvent) && necessary && expertAssessmentCompleted && prehospitalAgency
theorem majorEmergencyTransfer27Positive : majorEmergencyTransfer27 false true true true true = true := rfl
example : majorEmergencyTransfer27 false true true true true = true := rfl
example : majorEmergencyTransfer27 false true true true false = false := rfl

/- 原文
第五十二条　对执行急救任务的救护车，免收道路通行费和停车费。
-/

/- 全文。执行急救任务救护车免交道路通行费及停车费。 -/
def ambulanceFeeExemption52 (ambulance onEmergencyTask roadToll parkingFee : Bool) : Bool := ambulance && onEmergencyTask && (roadToll || parkingFee)
theorem ambulanceFeeExemption52Positive : ambulanceFeeExemption52 true true false true = true := rfl
example : ambulanceFeeExemption52 true true false true = true := rfl
example : ambulanceFeeExemption52 true false false true = false := rfl

/- 原文
第五十六条　本市建立急救医疗信息系统平台，对全市院前、院内急救资源状况等进行动态监控，实现院前与院内急救资源信息即时共享。
-/

/- 全文。市信息平台动态掌握院前院内资源并即时共享。 -/
def emergencyInformationSharing56 (municipalPlatform tracksPrehospital tracksInHospital immediateSharing : Bool) : Bool := municipalPlatform && tracksPrehospital && tracksInHospital && immediateSharing
theorem emergencyInformationSharing56Positive : emergencyInformationSharing56 true true true true = true := rfl
example : emergencyInformationSharing56 true true true true = true := rfl
example : emergencyInformationSharing56 true true true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市急救医疗服务条例»
