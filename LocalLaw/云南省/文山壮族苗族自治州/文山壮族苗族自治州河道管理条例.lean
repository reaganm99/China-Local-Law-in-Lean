import Std

/- 《文山壮族苗族自治州河道管理条例》
文山壮族苗族自治州人民代表大会常务委员会 · 索引公布日 2022-12-01，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
-/

namespace LocalLaw.«云南省».«文山壮族苗族自治州».«文山壮族苗族自治州河道管理条例»

/- 原文
第十五条　修建拦河闸坝等工程取用水的，应当同步设计建设生态流量下泄设施，安装监测设备，按照有关规定要求保证下泄生态流量。
已建成的取用水工程，未建生态下泄流量设施或者生态下泄流量设施不符合要求的，应当限期修建或者改造。
-/

/- 已建成取用水工程的生态下泄流量设施。缺少设施或者设施不符合要求的，须限期修建或改造。 -/
def ecologicalReleaseRetrofitRequired (facilityExists meetsRequirements : Bool) : Bool :=
  !facilityExists || !meetsRequirements

theorem compliant_facility_needs_no_retrofit (existsFlag meetsRequirements : Bool)
    (h : existsFlag = true ∧ meetsRequirements = true) :
    ecologicalReleaseRetrofitRequired existsFlag meetsRequirements = false := by
  simp [ecologicalReleaseRetrofitRequired, h.1, h.2]

example : ecologicalReleaseRetrofitRequired true false = true := by decide
example : ecologicalReleaseRetrofitRequired true true = false := by decide

/- 原文
第二十八条　在自治州内各级行政分区的边界河和跨界河上开展河道整治和修建引水、排水、阻水、蓄水工程，需经双方或多方协商同意后，报共同的上一级水行政主管部门批准实施。
未经协商同意和未报经共同的上一级水行政主管部门批准的，不得单方修建。
-/

/- 自治州内各级行政分区的边界河、跨界河整治及指定工程。有关各方协商同意后，须报共同上一级水行政主管部门批准。 -/
def boundaryRiverProcedureSatisfied (partiesAgreed commonSuperiorApproved : Bool) : Bool :=
  partiesAgreed && commonSuperiorApproved

theorem boundary_river_needs_agreement_and_approval (agreed approved : Bool)
    (h : boundaryRiverProcedureSatisfied agreed approved = true) :
    agreed = true ∧ approved = true := by
  simpa [boundaryRiverProcedureSatisfied] using h

example : boundaryRiverProcedureSatisfied true true = true := by decide
example : boundaryRiverProcedureSatisfied true false = false := by decide

end LocalLaw.«云南省».«文山壮族苗族自治州».«文山壮族苗族自治州河道管理条例»


/- 《文山壮族苗族自治州河道管理条例》
文山壮族苗族自治州人民代表大会常务委员会 · 索引公布日 2022-12-01，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
-/

namespace LocalLaw.«云南省».«文山壮族苗族自治州».«文山壮族苗族自治州河道管理条例».Extra7

/- 原文
第七条　自治州、县（市）人民政府依据流域或者区域设置的河道管理执法机构，负责流域或者区域的河道日常管理工作，构建流域跨地区和跨部门多样性的联合执法协作机制。
-/

/- 流域区域机构的职责分工。州县市政府按流域区域设立机构负责辖区河道日常管理并建立跨地区跨部门联合执法机制 -/
def basinRiverEnforcementMandate (createdByPrefectureCountyGovernment riverWithinAssignedArea routineManagement crossRegionalAgencyCooperation : Bool) : Bool :=
  createdByPrefectureCountyGovernment && riverWithinAssignedArea && routineManagement && crossRegionalAgencyCooperation

theorem basinRiverEnforcementMandateBoundary :
    basinRiverEnforcementMandate true true true true = true ∧ basinRiverEnforcementMandate true true true false = false := by decide

example : basinRiverEnforcementMandate true true true true = true := by decide
example : basinRiverEnforcementMandate true true true false = false := by decide

end LocalLaw.«云南省».«文山壮族苗族自治州».«文山壮族苗族自治州河道管理条例».Extra7
