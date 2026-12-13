import Std

/- 《山西省地方病防治条例》
山西省人民代表大会常务委员会 · 索引公布日 2023-09-22，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdcaf685840ff
-/

namespace LocalLaw.«山西省».«本级».«山西省地方病防治条例»

/- 原文
第十七条　社区卫生服务中心（站）、乡镇卫生院和村卫生室应当配合做好线索调查、信息录入、建立档案、地方病患者健康管理和开展健康教育等工作，并按照国家规定将大骨节病、氟骨症和克山病等地方病患者纳入家庭医生签约服务管理。
城市二级以上医院和县级医疗集团应当做好地方病患者诊断治疗、信息报告工作，并对基层医疗卫生机构进行技术指导和培训。
-/

/- 基层机构的信息录入与建档协作。社区卫生服务中心（站）、乡镇卫生院和村卫生室均应配合做好信息录入和建立档案，本模型只覆盖两项行政协作事项 -/
inductive RecordInstitution where
  | communityHealthCenterOrStation
  | townshipHealthCenter
  | villageClinic
  | other

def localRecordDutiesMet (institution : RecordInstitution)
    (assistedEntry assistedFiling : Bool) : Bool :=
  match institution with
  | .communityHealthCenterOrStation | .townshipHealthCenter | .villageClinic =>
      assistedEntry && assistedFiling
  | .other => true

theorem entryAloneDoesNotMeetRecordDuties :
    localRecordDutiesMet .communityHealthCenterOrStation true false = false ∧
    localRecordDutiesMet .townshipHealthCenter true false = false ∧
    localRecordDutiesMet .villageClinic true false = false := by decide

example : localRecordDutiesMet .villageClinic true true = true := by decide
example : localRecordDutiesMet .townshipHealthCenter false true = false := by decide

/- 原文
第二十条　地方病防治工作中监测、健康教育等适宜由社会力量承接的公共卫生服务事项，可以采用政府购买服务等方式，保障防治工作正常开展。
-/

/- 政府购买公共卫生服务的适用事项。本款允许政府购买地方病防治工作中适宜由社会力量承接的公共卫生服务 -/
def mayPurchaseUnderArticle20 (withinEndemicDiseaseWork publicHealthService
    suitableForSocialProviders : Bool) : Bool :=
  withinEndemicDiseaseWork && publicHealthService && suitableForSocialProviders

theorem unsuitableServiceFailsPurchaseConditions
    (withinEndemicDiseaseWork publicHealthService : Bool) :
    mayPurchaseUnderArticle20 withinEndemicDiseaseWork publicHealthService false = false := by
  simp [mayPurchaseUnderArticle20]

example : mayPurchaseUnderArticle20 true true true = true := by decide
example : mayPurchaseUnderArticle20 true false true = false := by decide

end LocalLaw.«山西省».«本级».«山西省地方病防治条例»
