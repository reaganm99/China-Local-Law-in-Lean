import Std

/- 《忻州市社区医疗服务促进条例》
忻州市人民代表大会常务委员会 · 索引公布日 2023-12-06，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce5eeee864d2
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市社区医疗服务促进条例»

/- 原文
第三条　社区医疗服务应当以人民为中心，坚持公益性原则，中西医并重，扩大优质医疗资源供给，保障居民享有公平可及、系统连续的高质量基本医疗服务。
-/

/- 社区医疗服务原则。形式化公益性、中西医并重及服务公平可及、系统连续的并列要求。 -/
def meetsServicePrinciples (publicInterest balancedMedicine equitableAccess continuity : Bool) : Bool :=
  publicInterest && balancedMedicine && equitableAccess && continuity

theorem fails_without_continuity (interest balance access : Bool) :
    meetsServicePrinciples interest balance access false = false := by
  cases interest <;> cases balance <;> cases access <;> decide

example : meetsServicePrinciples true true true true = true := by decide
example : meetsServicePrinciples true false true true = false := by decide

end LocalLaw.«山西省».«忻州市».«忻州市社区医疗服务促进条例»


/- 《忻州市社区医疗服务促进条例》
忻州市人民代表大会常务委员会 · 索引公布日 2023-12-06，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce5eeee864d2
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市社区医疗服务促进条例».Extra9

/- 原文
第九条　社区医疗机构主要提供预防、保健、健康教育、疾病管理，为居民建立健康档案，常见病、多发病的诊疗以及部分疾病的康复、护理，接收医院转诊患者，向医院转诊超出自身服务能力的患者等基本医疗服务。
-/

/- 健康档案与转诊职责。列出机构主要服务中的健康档案与双向转诊职责。 -/
inductive CommunityService where
  | healthRecords | receiveHospitalReferral | referToHospital
  deriving DecidableEq

def listedAdministrativeService (service : CommunityService) (beyondCapacity : Bool) : Bool :=
  match service with
  | .healthRecords | .receiveHospitalReferral => true
  | .referToHospital => beyondCapacity

theorem referralBeyondCapacity :
    listedAdministrativeService .referToHospital true = true := rfl

example : listedAdministrativeService .healthRecords false = true := rfl
example : listedAdministrativeService .referToHospital false = false := rfl

end LocalLaw.«山西省».«忻州市».«忻州市社区医疗服务促进条例».Extra9
