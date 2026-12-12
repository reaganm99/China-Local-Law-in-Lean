import Std

/- 《杭州市大运河世界文化遗产保护条例》
杭州市人民代表大会常务委员会 · 索引公布日 2026-10-13，施行日 2026-10-13
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市大运河世界文化遗产保护条例»

/- 原文
第十五条　在大运河遗产区内，除下列工程外，不得进行其他建设：
（一）大运河遗产保护和展示、历史文化街区整治、景观维护、环境整治工程；
（二）防洪排涝、清淤疏浚、水工设施维护、水文水质监测设施、气象监测设施工程；
（三）航道和港口设施、跨河桥梁和隧道、水上交通安全设施工程；
（四）居民住宅修缮；
（五）市大运河遗产保护规划确定的不影响遗产安全的鼓励发展类产业项目。
在大运河遗产区内进行工程建设的，建设单位应当在建设项目立项前报请大运河遗产综合保护部门进行遗产影响评价。有关部门依法作出准予许可决定的，应当同时告知大运河遗产综合保护部门。
水工、航道等建设工程项目的选址，应当避开大运河遗产水工、附属遗存以及沿线文物古迹、遗址；因特殊情况不能避开的，应当采用对大运河遗产影响最小的建设方案，并按照规定对大运河遗产采取保护措施，实施原址保护。
-/

/- 第二款第一句，遗产影响评价的申报时序。在大运河遗产区内进行工程建设的，建设单位应当在立项前报请大运河遗产综合保护部门进行遗产影响评价。 -/
def heritageAssessmentTimingMet (inHeritageArea requestedFromProtectionDepartment : Bool)
    (requestTime projectApprovalTime : Nat) : Prop :=
  inHeritageArea = true → requestedFromProtectionDepartment = true ∧
    requestTime < projectApprovalTime

theorem heritageAssessmentRequiresPriorRequest (requestTime projectApprovalTime : Nat) :
    heritageAssessmentTimingMet true true requestTime projectApprovalTime ↔
      requestTime < projectApprovalTime := by
  simp [heritageAssessmentTimingMet]

example : heritageAssessmentTimingMet true true 9 10 := by
  simp [heritageAssessmentTimingMet]

example : ¬ heritageAssessmentTimingMet true true 10 10 := by
  simp [heritageAssessmentTimingMet]

example : ¬ heritageAssessmentTimingMet true false 9 10 := by
  simp [heritageAssessmentTimingMet]

/- 原文
第二十三条　大运河遗产所在地的区人民政府根据大运河遗产保护规划规定和大运河水质保护需要，可以在大运河遗产沿线区域划定畜禽、水产网箱养殖的禁养或者限养区域，并向社会公布。法律、法规另有规定的除外。
-/

/- 禁养、限养区域划定及公布。除法律、法规另有规定外，遗产所在地的区人民政府可以依遗产保护规划和水质保护需要，在沿线划定畜禽、水产网箱养殖禁养或限养区域，并向社会公布。 -/
structure CanalFarmingZoneFacts where
  byHostDistrictGovernment : Bool
  alongHeritageCanal : Bool
  basedOnProtectionPlan : Bool
  basedOnWaterProtectionNeed : Bool
  otherLawOrRegulationProvidesOtherwise : Bool

def canalFarmingZoneAuthority (facts : CanalFarmingZoneFacts) : Prop :=
  facts.byHostDistrictGovernment = true ∧ facts.alongHeritageCanal = true ∧
    facts.basedOnProtectionPlan = true ∧ facts.basedOnWaterProtectionNeed = true ∧
    facts.otherLawOrRegulationProvidesOtherwise = false

def canalFarmingZonePublicationMet (facts : CanalFarmingZoneFacts)
    (designated published : Bool) : Prop :=
  canalFarmingZoneAuthority facts → designated = true → published = true

theorem designatedCanalFarmingZoneRequiresPublication (facts : CanalFarmingZoneFacts)
    (authorized : canalFarmingZoneAuthority facts) (published : Bool) :
    canalFarmingZonePublicationMet facts true published ↔ published = true := by
  simp [canalFarmingZonePublicationMet, authorized]

example : canalFarmingZonePublicationMet ⟨true, true, true, true, false⟩ true true := by
  simp [canalFarmingZonePublicationMet]

example : ¬ canalFarmingZonePublicationMet ⟨true, true, true, true, false⟩ true false := by
  simp [canalFarmingZonePublicationMet, canalFarmingZoneAuthority]

example : ¬ canalFarmingZoneAuthority ⟨true, true, true, true, true⟩ := by
  simp [canalFarmingZoneAuthority]

end LocalLaw.«浙江省».«杭州市».«杭州市大运河世界文化遗产保护条例»
