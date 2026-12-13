import Std

/- 《邢台市政务服务条例》
邢台市人民代表大会常务委员会 · 索引公布日 2023-08-07，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市政务服务条例»

/- 原文
第二十条　符合国家规定的电子签名、电子印章、电子证照、电子档案与手写签名、实物印章、纸质证照、纸质档案具有同等法律效力，除法律、法规另有规定外，电子证照和加盖电子印章的电子材料可以作为办理政务服务事项的材料。市、县级人民政府及其政务服务管理部门、政务服务机构应当加强电子签名、电子印章、电子证照和电子档案在政务服务领域的互信互认和推广应用。
-/

/- 电子证照和加盖电子印章的电子材料。在符合国家规定并无法律、法规另有规定时，两类电子材料可用于办理政务服务事项 -/
def ordinaryElectronicMaterialRoute
    (compliant electronicCredential stampedElectronicDocument separateLegalRule : Bool) : Bool :=
  compliant && (electronicCredential || stampedElectronicDocument) && !separateLegalRule

theorem electronicMaterialRouteRequiresComplianceAndNoSeparateRule
    (compliant credential stamped separateRule : Bool)
    (usable : ordinaryElectronicMaterialRoute compliant credential stamped separateRule = true) :
    compliant = true ∧ separateRule = false := by
  cases compliant <;> cases credential <;> cases stamped <;> cases separateRule <;>
    simp_all [ordinaryElectronicMaterialRoute]

example : ordinaryElectronicMaterialRoute true false true false = true := by decide
example : ordinaryElectronicMaterialRoute true true false true = false := by decide

/- 原文
第四十六条　按照法律、行政法规规定或者经国务院批准收取费用的，应当公布事项名称、收费依据和收费标准，并提供便捷的缴费方式，使用合法、有效的票据。
除法律、行政法规另有规定或者经国务院批准外，政务服务机构提供政务服务不得收取任何费用。
-/

/- 政务服务收费依据与公开义务。法律、行政法规规定或者国务院批准构成列明收费依据，依此收费须公开事项名称、依据及标准 -/
def feeAuthority (providedByLawOrAdministrativeRegulation approvedByStateCouncil : Bool) : Bool :=
  providedByLawOrAdministrativeRegulation || approvedByStateCouncil

def feeBasisAndDisclosureMet
    (providedByLawOrAdministrativeRegulation approvedByStateCouncil
      itemDisclosed basisDisclosed rateDisclosed : Bool) : Bool :=
  feeAuthority providedByLawOrAdministrativeRegulation approvedByStateCouncil &&
    itemDisclosed && basisDisclosed && rateDisclosed

theorem disclosureCannotSubstituteForFeeAuthority
    (itemDisclosed basisDisclosed rateDisclosed : Bool) :
    feeBasisAndDisclosureMet false false itemDisclosed basisDisclosed rateDisclosed = false := by
  rfl

example : feeBasisAndDisclosureMet false true true true true = true := by decide
example : feeBasisAndDisclosureMet true false true true false = false := by decide

end LocalLaw.«河北省».«邢台市».«邢台市政务服务条例»
