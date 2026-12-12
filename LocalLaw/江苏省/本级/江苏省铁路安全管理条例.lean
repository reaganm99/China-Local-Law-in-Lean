import Std

/- 《江苏省铁路安全管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2021-12-02，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
-/

namespace LocalLaw.«江苏省».«本级».«江苏省铁路安全管理条例»

/- 原文
第十三条　从事铁路建设工程勘察、设计、施工、监理活动的单位应当依法取得相应资质，在其资质等级许可的范围内从事铁路工程建设活动，并加强对从业人员的资格管理。
铁路建设单位应当选择具备相应资质等级的勘察、设计、施工、监理单位进行工程建设，督促勘察、设计、施工、监理单位以及其他与铁路建设工程安全生产有关的单位实施安全风险管控和安全隐患排查治理，并对建设工程的质量安全进行监督检查，制作检查记录留存备查。
-/

/- 铁路工程单位的资质与人员资格管理。从事勘察、设计、施工、监理的单位应依法取得相应资质，在许可范围内从事活动并加强人员资格管理。 -/
def RailwayEngineeringQualification (credential withinScope personnelManagement : Bool) : Prop :=
  credential = true ∧ withinScope = true ∧ personnelManagement = true

theorem railwayEngineeringRequiresLicensedScope {credential withinScope personnelManagement : Bool}
    (h : RailwayEngineeringQualification credential withinScope personnelManagement) :
    withinScope = true :=
  h.2.1

example : RailwayEngineeringQualification true true true := by
  unfold RailwayEngineeringQualification
  decide

example : ¬ RailwayEngineeringQualification true false true := by
  unfold RailwayEngineeringQualification
  decide

/- 原文
第五十四条　编制本省铁路建设规划时，应当征求长江三角洲等区域相关省（市）的意见，推动区域内铁路建设规划相互协调。
-/

/- 编制本省铁路建设规划时的区域协商。编制本省铁路建设规划时须征求长三角等区域相关省市意见，并推动区域建设规划相互协调。 -/
def ProvincialRailwayCoordination (drafting consulted promotesCoordination : Bool) : Prop :=
  drafting = true → consulted = true ∧ promotesCoordination = true

theorem provincialRailwayPlanningRequiresConsultation {consulted promotesCoordination : Bool}
    (h : ProvincialRailwayCoordination true consulted promotesCoordination) :
    consulted = true :=
  (h rfl).1

example : ProvincialRailwayCoordination true true true := by
  unfold ProvincialRailwayCoordination
  decide

example : ¬ ProvincialRailwayCoordination true false true := by
  unfold ProvincialRailwayCoordination
  decide

end LocalLaw.«江苏省».«本级».«江苏省铁路安全管理条例»
