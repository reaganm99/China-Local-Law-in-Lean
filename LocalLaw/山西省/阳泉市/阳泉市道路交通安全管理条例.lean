import Std

/- 《阳泉市道路交通安全管理条例》
阳泉市人民代表大会常务委员会 · 索引公布日 2018-04-23，施行日 2018-07-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市道路交通安全管理条例»

/- 原文
第十一条　向本市公安机关交通管理部门申领机动车驾驶证，应当提交本人身份证明，非本市辖区居民还应当提供有效期内本市的居住证明。
-/

/- 申领时的材料。向本市公安机关交通管理部门申领机动车驾驶证时，居民须提供本人身份证明，非本市辖区居民另须提供有效期内本市的居住证明。 -/
def meetsLicenseDocumentRule (hasIdentity localResident hasValidCityResidenceProof : Bool) : Bool :=
  hasIdentity && (localResident || hasValidCityResidenceProof)

theorem nonlocalApplicantDocuments (hasValidCityResidenceProof : Bool) :
    meetsLicenseDocumentRule true false hasValidCityResidenceProof = hasValidCityResidenceProof := by
  rfl

example : meetsLicenseDocumentRule true true false = true := rfl
example : meetsLicenseDocumentRule true false false = false := rfl
example : meetsLicenseDocumentRule false false true = false := rfl

/- 原文
第三十五条　因发生道路交通事故依法扣留的涉案车辆，按照有关规定集中统一存放于公安机关交通管理部门指定或者备案的停车场，车辆停车费用由承办案件的公安机关交通管理部门承担。
事故处理完毕，公安机关交通管理部门应当开具车辆返还通知书，并及时通知当事人领取；当事人未能按时领取所扣留的事故车辆，所产生的停车费用由当事人承担。
-/

/- 停车费用的承担。依法扣留的事故涉案车辆，扣留停车费用由承办案件的公安机关交通管理部门承担。事故处理完毕，因当事人未按时领取所产生的费用由当事人承担。 -/
inductive ParkingCostKind where
  | duringDetention
  | causedByLateCollection

inductive ParkingCostPayer where
  | handlingTrafficAuthority
  | party

def parkingCostPayer : ParkingCostKind → ParkingCostPayer
  | .duringDetention => .handlingTrafficAuthority
  | .causedByLateCollection => .party

theorem detainedVehicleParkingCosts :
    parkingCostPayer .duringDetention = .handlingTrafficAuthority ∧
    parkingCostPayer .causedByLateCollection = .party := ⟨rfl, rfl⟩

example : parkingCostPayer .causedByLateCollection = .party := rfl
example : parkingCostPayer .duringDetention ≠ .party := by
  intro equal
  cases equal

end LocalLaw.«山西省».«阳泉市».«阳泉市道路交通安全管理条例»
