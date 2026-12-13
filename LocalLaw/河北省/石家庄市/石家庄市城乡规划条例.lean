import Std

/- 《石家庄市城乡规划条例》
石家庄市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281b19ad5c2e
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市城乡规划条例»

/- 原文
第四十六条　建筑规模在一千平米以下的建设项目和工业园区内的产业建设项目，不妨碍他人权益、不违背城乡规划强制性内容的，可以不再单独批复建设工程设计方案，直接办理建设工程规划许可证；建筑物外立面装修，项目内部综合管网建设，可以只批复建设工程设计方案，不再核发建设工程规划许可证。
-/

/- 直接办理建设工程规划许可证。符合条文面积条件的建设项目或工业园区内的产业建设项目，在不妨碍他人权益且不违背城乡规划强制性内容时，可以省略单独批复建设工程设计方案。 -/
def directPermitAllowed
    (meetsAreaThreshold industrialProjectInPark interferesWithRights
      violatesMandatoryPlanning : Bool) : Bool :=
  (meetsAreaThreshold || industrialProjectInPark) &&
    !interferesWithRights && !violatesMandatoryPlanning

theorem interference_precludes_direct_permit
    (meetsAreaThreshold industrialProjectInPark violatesMandatoryPlanning : Bool) :
    directPermitAllowed meetsAreaThreshold industrialProjectInPark true
      violatesMandatoryPlanning = false := by
  simp [directPermitAllowed]

example : directPermitAllowed false true false false = true := by decide
example : directPermitAllowed true false true false = false := by decide

/- 原文
第四十七条　建设单位或者个人应当在建设周期内，按规划要求同步完成相关配套设施建设。分期建设的，应当分期申请建设工程规划许可证，配套设施先期建设比例不得低于整体项目中配套设施建设比例。
-/

/- 分期建设项目配套设施先期建设比例。分期建设时，配套设施先期建设比例不得低于整体项目中配套设施建设比例。以两组正分母及交叉相乘比较比例。 -/
def earlyFacilitiesShareMeetsMinimum
    (earlyFacilities earlyTotal overallFacilities overallTotal : Nat) : Prop :=
  0 < earlyTotal ∧ 0 < overallTotal ∧
    overallFacilities * earlyTotal ≤ earlyFacilities * overallTotal

theorem one_fifth_minimum_for_early_facilities
    (earlyFacilities earlyTotal : Nat) (positive : 0 < earlyTotal)
    (enough : earlyTotal ≤ earlyFacilities * 5) :
    earlyFacilitiesShareMeetsMinimum earlyFacilities earlyTotal 1 5 := by
  exact ⟨positive, by decide, by simpa using enough⟩

example : earlyFacilitiesShareMeetsMinimum 2 10 3 15 := by
  unfold earlyFacilitiesShareMeetsMinimum
  decide

example : ¬ earlyFacilitiesShareMeetsMinimum 1 10 3 15 := by
  unfold earlyFacilitiesShareMeetsMinimum
  decide

end LocalLaw.«河北省».«石家庄市».«石家庄市城乡规划条例»


/- 《石家庄市城乡规划条例》
石家庄市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281b19ad5c2e
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市城乡规划条例».Extra43

/- 原文
第四十三条　涉及重要国家机关、涉密单位、军事禁区等周边环境安全的建设项目，除满足规划条件和城乡规划管理有关规定外，还应当符合国家和省关于限制距离的特殊规定。
-/

/- 特定建设项目的附加合规要求。条列单位周边环境安全相关项目须满足城乡规划及国家省特殊规定 -/
def specialPlanningCompliance (coveredProject planningConditionsMet mandatoryNationalAndProvincialRestrictionsMet : Bool) : Bool :=
  coveredProject && planningConditionsMet && mandatoryNationalAndProvincialRestrictionsMet

theorem specialPlanningComplianceBoundary :
    specialPlanningCompliance true true true = true ∧ specialPlanningCompliance true true false = false := by decide

example : specialPlanningCompliance true true true = true := by decide
example : specialPlanningCompliance true true false = false := by decide

/- 原文
第七十二条　井陉矿区的城乡规划管理适用本条例对市辖县的规定。
-/

/- 城乡规划的市辖县规则适用。井陉矿区城乡规划管理适用市辖县规定 -/
def jingxingCountyPlanningReference (jingxingMiningDistrict urbanRuralPlanningAdministration : Bool) : Bool :=
  jingxingMiningDistrict && urbanRuralPlanningAdministration

theorem jingxingCountyPlanningReferenceBoundary :
    jingxingCountyPlanningReference true true = true ∧ jingxingCountyPlanningReference true false = false := by decide

example : jingxingCountyPlanningReference true true = true := by decide
example : jingxingCountyPlanningReference true false = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市城乡规划条例».Extra43
