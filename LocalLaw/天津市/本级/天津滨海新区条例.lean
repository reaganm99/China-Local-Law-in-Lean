import Std

/- 《天津滨海新区条例》
天津市人民代表大会常务委员会 · 索引公布日 2025-11-28，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
-/

namespace LocalLaw.«天津市».«本级».«天津滨海新区条例»

/- 原文
第二条　本条例所称天津滨海新区（以下简称滨海新区），是国务院批准的全国综合配套改革试验区和国家级新区，是承担国家重大发展和改革开放战略任务的综合功能平台。
-/

/- 新区法定定位。国务院批准的综合配套改革试验区和国家级新区两项定位，以及综合功能平台职能 -/
structure BinhaiStatus where
  approvedByStateCouncil : Bool
  nationalReformPilot : Bool
  nationalNewArea : Bool
  servesNationalDevelopmentAndReform : Bool

def hasBinhaiStatus (s : BinhaiStatus) : Bool :=
  s.approvedByStateCouncil && s.nationalReformPilot &&
    s.nationalNewArea && s.servesNationalDevelopmentAndReform

theorem binhaisStatusRequiresNationalNewArea (s : BinhaiStatus)
    (h : s.nationalNewArea = false) : hasBinhaiStatus s = false := by
  simp [hasBinhaiStatus, h]

example : hasBinhaiStatus ⟨true, true, true, true⟩ = true := by decide
example : hasBinhaiStatus ⟨true, true, false, true⟩ = false := by decide

/- 原文
第十二条　赋予滨海新区更大自主发展权。除依法应当由市人民政府管理或者需要全市统筹的事项外，市人民政府及其部门可以将市级管理权限授权或者委托滨海新区人民政府及其部门行使，具体事项范围由市人民政府规定。
-/

/- 市级权限授权或委托的事项范围。依法须由市政府管理或须全市统筹的事项排除，具体范围由市政府规定 -/
def mayAssignMunicipalPower
    (reservedToCity requiresCitywideCoordination inCityDefinedScope : Bool) : Bool :=
  !reservedToCity && !requiresCitywideCoordination && inCityDefinedScope

theorem citywideCoordinationBarsDelegation (reserved scope : Bool) :
    mayAssignMunicipalPower reserved true scope = false := by
  simp [mayAssignMunicipalPower]

example : mayAssignMunicipalPower false false true = true := by decide
example : mayAssignMunicipalPower true false true = false := by decide

end LocalLaw.«天津市».«本级».«天津滨海新区条例»
