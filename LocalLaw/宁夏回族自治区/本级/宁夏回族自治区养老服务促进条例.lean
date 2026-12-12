import Std

/- 《宁夏回族自治区养老服务促进条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2016-11-30，施行日 2017-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区养老服务促进条例»

/- 原文
第二十三条　养老机构应当依法设立。
养老机构因暂停或者终止养老服务的，应当提前六十日向民政部门提交老年人安置方案。民政部门、养老机构所在社区，应当协调监督做好相关事宜。
-/

/- 第二款前句。暂停或者终止养老服务的养老机构应提前至少六十日向民政部门提交安置方案。 -/
def placementPlanTimely (suspending terminating submittedToCivilAffairs : Bool)
    (daysBefore : Nat) : Prop :=
  suspending = true ∨ terminating = true →
    submittedToCivilAffairs = true ∧ 60 ≤ daysBefore

theorem placementDeadlineSameForSuspensionAndTermination (filed : Bool) (days : Nat) :
    placementPlanTimely true false filed days ↔ placementPlanTimely false true filed days := by
  simp [placementPlanTimely]

example : placementPlanTimely true false true 60 := by
  simp [placementPlanTimely]

example : ¬ placementPlanTimely false true true 59 := by
  simp [placementPlanTimely]

/- 原文
第三十一条　自治区财政应当每年统筹安排一定资金，用于养老服务设施建设和养老服务工作。
对符合条件的养老机构及其他养老服务组织，县级以上人民政府应当给予建设补贴和运营补贴。
县级以上人民政府本级福利彩票公益金的百分之五十以上应当用于发展养老服务业。
-/

/- 第三款。县级以上人民政府本级福利彩票公益金用于发展养老服务业的比例至少为百分之五十。 -/
def eldercareFundingFloorMet (total allocated : Nat) : Prop :=
  total ≤ 2 * allocated

theorem eldercareFundingFloorMonotone {total allocated increased : Nat}
    (funded : eldercareFundingFloorMet total allocated) (more : allocated ≤ increased) :
    eldercareFundingFloorMet total increased :=
  Nat.le_trans funded (Nat.mul_le_mul_left 2 more)

example : eldercareFundingFloorMet 100 50 := by
  unfold eldercareFundingFloorMet
  decide

example : ¬ eldercareFundingFloorMet 101 50 := by
  unfold eldercareFundingFloorMet
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区养老服务促进条例»
