import Std

/- 《内蒙古自治区无线电管理条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-07-28，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区无线电管理条例»

/- 原文
第十五条　自治区外设置无线电台(站)的单位或者个人携带无线电发射设备在自治区内使用的，应当持无线电台(站)所在地无线电管理机构核发的电台执照，向自治区无线电管理机构备案。国家无线电管理机构批准使用有跨省联网功能的除外。
-/

/- 外地电台发射设备在自治区内使用的备案。自治区外设置电台的单位或者个人携带发射设备在自治区内使用，应持所在地无线电管理机构核发的电台执照办理备案。经国家无线电管理机构批准使用且有跨省联网功能的，适用例外。 -/
def mustFileWithStationLicense (carriedForUse : Bool) (nationalApproval : Bool)
    (crossProvinceNetworking : Bool) : Bool :=
  carriedForUse && !(nationalApproval && crossProvinceNetworking)

theorem filingExceptionRequiresApprovalAndNetworking
    (nationalApproval crossProvinceNetworking : Bool) :
    mustFileWithStationLicense true nationalApproval crossProvinceNetworking = false ↔
      nationalApproval = true ∧ crossProvinceNetworking = true := by
  cases nationalApproval <;> cases crossProvinceNetworking <;> decide

example : mustFileWithStationLicense true true false = true := rfl
example : mustFileWithStationLicense true false true = true := rfl
example : mustFileWithStationLicense true true true = false := rfl
example : mustFileWithStationLicense false false false = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区无线电管理条例»
