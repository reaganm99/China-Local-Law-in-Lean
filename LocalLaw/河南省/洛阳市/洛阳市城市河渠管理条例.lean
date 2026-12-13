import Std

/- 《洛阳市城市河渠管理条例》
洛阳市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市城市河渠管理条例»

/- 原文
第一条　为了加强城市河渠的建设、保护和管理，保障城市防洪安全，改善城市河渠环境，发挥城市河渠的综合功能和效益，促进城市生态文明建设，根据《中华人民共和国生态环境法典》《中华人民共和国水法》《中华人民共和国防洪法》和《中华人民共和国河道管理条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。城市河渠管理兼顾防洪安全和河渠环境改善 -/
def riverManagementPurpose (floodSafety environmentImprovement : Bool) : Bool :=
  floodSafety && environmentImprovement

theorem riverManagementPurposeRequiresFloodSafety (floodSafety environmentImprovement : Bool)
    (h : riverManagementPurpose floodSafety environmentImprovement = true) : floodSafety = true :=
  (Bool.and_eq_true_iff.mp h).1

example : riverManagementPurpose true true = true := rfl
example : riverManagementPurpose false true = false := rfl

/- 原文
第六条　市水行政主管部门负责制定城市河渠建设、治理、养护、保护管理标准和规程，建立城市河渠保护监督管理体系，对工程设施的运行情况进行监督检查，完善监测预警管理制度，组织对城市河渠水量进行观测，加强执法队伍建设，规范执法行为，履行城市河渠保护管理的执法职责。
-/

/- 市水行政主管部门职责。市水行政主管部门制定河渠保护管理标准并监督检查工程设施运行 -/
def waterDepartmentOversight (setsProtectionStandards inspectsFacilityOperation : Bool) : Bool :=
  setsProtectionStandards && inspectsFacilityOperation

theorem waterDepartmentOversightRequiresSetsProtectionStandards (setsProtectionStandards inspectsFacilityOperation : Bool)
    (h : waterDepartmentOversight setsProtectionStandards inspectsFacilityOperation = true) : setsProtectionStandards = true :=
  (Bool.and_eq_true_iff.mp h).1

example : waterDepartmentOversight true true = true := rfl
example : waterDepartmentOversight false true = false := rfl

/- 原文
第二十八条　在城市河渠管理范围以外，市人民政府可以根据城市河渠保护的需要，划定必要的保护范围。
在城市河渠保护范围内，未经有关行政主管部门同意，不得进行采石、取土、挖坑、打井、建房、钻探、爆破等活动。
-/

/- 首款保护范围划定。市人民政府可以根据河渠保护需要在管理范围外划定必要的保护范围 -/
def outsideProtectionDesignation (outsideManagementArea neededForProtection : Bool) : Bool :=
  outsideManagementArea && neededForProtection

theorem outsideProtectionDesignationRequiresOutsideManagementArea (outsideManagementArea neededForProtection : Bool)
    (h : outsideProtectionDesignation outsideManagementArea neededForProtection = true) : outsideManagementArea = true :=
  (Bool.and_eq_true_iff.mp h).1

example : outsideProtectionDesignation true true = true := rfl
example : outsideProtectionDesignation false true = false := rfl

/- 原文
第三十四条　管委会按照管理权限和职能，参照本条例规定，履行城市河渠的保护管理职责。
-/

/- 管委会履职。管委会在其管理权限和职能内参照条例履行保护管理职责 -/
def committeeRiverDuties (withinAuthority withinFunctions : Bool) : Bool :=
  withinAuthority && withinFunctions

theorem committeeRiverDutiesRequiresWithinAuthority (withinAuthority withinFunctions : Bool)
    (h : committeeRiverDuties withinAuthority withinFunctions = true) : withinAuthority = true :=
  (Bool.and_eq_true_iff.mp h).1

example : committeeRiverDuties true true = true := rfl
example : committeeRiverDuties false true = false := rfl

end LocalLaw.«河南省».«洛阳市».«洛阳市城市河渠管理条例»
