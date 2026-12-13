import Std

/- 《宿迁市住宅物业管理条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2025-10-13，施行日 2025-10-13
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市住宅物业管理条例»

/- 原文
第十八条　业主委员会由五至十一人的单数成员组成，每届任期三至五年，委员可以连选连任。业主委员会主任、副主任在业主委员会委员中推选产生。
-/

/- 委员会人数和任期。人数须为五至十一之间的单数，任期三至五年 -/
def committeeTermValid (members years : Nat) : Prop :=
  5 ≤ members ∧ members ≤ 11 ∧ members % 2 = 1 ∧ 3 ≤ years ∧ years ≤ 5

theorem committeeHasOddSize {members years : Nat} (h : committeeTermValid members years) :
    5 ≤ members ∧ members ≤ 11 ∧ members % 2 = 1 :=
  ⟨h.1, h.2.1, h.2.2.1⟩

example : committeeTermValid 11 5 := by unfold committeeTermValid; decide
example : ¬ committeeTermValid 10 5 := by unfold committeeTermValid; decide
example : ¬ committeeTermValid 7 2 := by unfold committeeTermValid; decide

/- 原文
第四十条　新建物业应当由建设单位在物业管理区域内，按照不低于地上地下总建筑面积千分之四的比例（不低于一百平方米）配置物业服务用房，其中业主活动用房不低于三十平方米。
-/

/- 新建物业的物业服务用房面积（整数平方米模型）。物业服务用房须同时达到地上地下总建筑面积的千分之四和一百平方米，业主活动用房至少三十平方米 -/
def newPropertySpaceValid (gross service activity : Nat) : Prop :=
  gross * 4 ≤ service * 1000 ∧ 100 ≤ service ∧ 30 ≤ activity ∧ activity ≤ service

theorem newPropertySpaceMeetsThresholds {gross service activity : Nat}
    (h : newPropertySpaceValid gross service activity) :
    gross * 4 ≤ service * 1000 ∧ 100 ≤ service ∧ 30 ≤ activity :=
  ⟨h.1, h.2.1, h.2.2.1⟩

example : newPropertySpaceValid 25000 100 30 := by unfold newPropertySpaceValid; decide
example : ¬ newPropertySpaceValid 25001 100 30 := by unfold newPropertySpaceValid; decide
example : ¬ newPropertySpaceValid 10000 99 30 := by unfold newPropertySpaceValid; decide

end LocalLaw.«江苏省».«宿迁市».«宿迁市住宅物业管理条例»


/- 《宿迁市住宅物业管理条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2025-10-13，施行日 2025-10-13
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市住宅物业管理条例».Extra32

/- 原文
第三十二条　前期物业服务合同期限未满，但业主大会召开会议并选聘物业服务企业的，自业主委员会与物业服务企业签订的物业服务合同生效之日起，前期物业服务合同终止。
-/

/- 前期物业服务合同提前终止条件。期限未满但业主大会选聘企业，业委会同企业所签新物业合同生效日起原合同终止 -/
def preliminaryPropertyContractTermination (preliminaryContractUnexpired selectedAtOwnersMeeting newContractSignedByCommitteeAndEnterprise newContractEffective : Bool) : Bool :=
  preliminaryContractUnexpired && selectedAtOwnersMeeting && newContractSignedByCommitteeAndEnterprise && newContractEffective

theorem preliminaryPropertyContractTerminationBoundary :
    preliminaryPropertyContractTermination true true true true = true ∧ preliminaryPropertyContractTermination true true true false = false := by decide

example : preliminaryPropertyContractTermination true true true true = true := by decide
example : preliminaryPropertyContractTermination true true true false = false := by decide

end LocalLaw.«江苏省».«宿迁市».«宿迁市住宅物业管理条例».Extra32
