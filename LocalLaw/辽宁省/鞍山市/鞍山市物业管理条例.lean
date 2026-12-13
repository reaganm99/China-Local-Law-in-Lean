import Std

/- 《鞍山市物业管理条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2022-12-29，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市物业管理条例»

/- 原文
第三十七条　业主对其建筑物专有部分享有占有、使用、收益和处分的权利；对专有部分以外的共有部分享有共有和共同管理的权利，并承担相应的义务，不得以放弃权利为由不履行义务。
物业服务企业根据物业服务合同约定和有关法律、法规规定，利用物业管理区域内业主共有部分、共用设施设备进行经营的收入，去除合理成本后，收益归全体业主共同所有。
-/

/- 第二款。物业服务企业依合同和有关法规范利用共有资源经营，合理成本扣除后的收益归全体业主共同所有。 -/
def jointProceeds (governedSharedPropertyBusiness : Bool) (revenue reasonableCosts : Nat) :
    Option Nat :=
  if governedSharedPropertyBusiness then some (revenue - reasonableCosts) else none

theorem jointProceedsAfterReasonableCosts (revenue costs : Nat)
    (h : costs < revenue) :
    ∃ surplus, jointProceeds true revenue costs = some surplus ∧ surplus + costs = revenue := by
  exact ⟨revenue - costs, rfl, Nat.sub_add_cancel (Nat.le_of_lt h)⟩

example : jointProceeds true 100 30 = some 70 := by decide
example : jointProceeds false 100 30 = none := by decide

/- 原文
第四十八条　 
违反本条例的规定，挪用专项维修资金的，由县级以上住房和城乡建设行政主管部门追回挪用的专项维修资金，给予警告，没收违法所得，可以并处挪用数额二倍以下的罚款；构成犯罪的，依法追究直接负责的主管人员和其他直接责任人员的刑事责任。
-/

/- 行政执法中的并处罚款数额上限。对违反本条例规定挪用专项维修资金的行为，主管部门可以并处挪用数额二倍以下的罚款。 -/
def fineWithinMisappropriationCap (amount fine : Nat) : Prop :=
  fine ≤ 2 * amount

theorem fineAboveTwiceAmountExceedsCap (amount fine : Nat) (h : 2 * amount < fine) :
    ¬ fineWithinMisappropriationCap amount fine := by
  exact Nat.not_le_of_gt h

example : fineWithinMisappropriationCap 250 500 := by
  unfold fineWithinMisappropriationCap
  decide
example : ¬ fineWithinMisappropriationCap 250 501 := by
  unfold fineWithinMisappropriationCap
  decide

end LocalLaw.«辽宁省».«鞍山市».«鞍山市物业管理条例»


/- 《鞍山市物业管理条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2022-12-29，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市物业管理条例».Extra51

/- 原文
第五十一条　本条例自2023年6月1日起施行。
-/

/- 施行日。从2023年6月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def propertyManagementEffective (date : Nat) : Bool :=
  decide (20230601 ≤ date)

theorem propertyManagementEffectiveBoundary :
    propertyManagementEffective 20230601 = true ∧ propertyManagementEffective 20230531 = false := by decide

example : propertyManagementEffective 20230601 = true := by decide
example : propertyManagementEffective 20230531 = false := by decide

end LocalLaw.«辽宁省».«鞍山市».«鞍山市物业管理条例».Extra51
