import Std

/- 《新余市农村房屋建设管理条例》
新余市人民代表大会常务委员会 · 索引公布日 2023-07-01，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
-/

namespace LocalLaw.«江西省».«新余市».«新余市农村房屋建设管理条例»

/- 原文
第三十五条　本条例中农村村民是指具有本市农村集体经济组织常住户口的村民。
户是指具有本市农村集体经济组织常住户口且享有法定权利、履行相应义务、享受集体资产和收益分配的集体经济组织成员家庭。
-/

/- 农村村民及户的定义。农村村民须具有本市农村集体经济组织常住户口。户还须为集体经济组织成员家庭，并享有法定权利、履行相应义务及享受集体资产和收益分配。 -/
def isXinyuRuralVillager (isVillager hasLocalCollectivePermanentRegistration : Bool) : Bool :=
  isVillager && hasLocalCollectivePermanentRegistration

structure XinyuRuralHouseholdFacts where
  hasLocalCollectivePermanentRegistration : Bool
  isCollectiveMemberFamily : Bool
  enjoysStatutoryRights : Bool
  fulfillsCorrespondingDuties : Bool
  enjoysCollectiveAssetAndIncomeDistribution : Bool

def isXinyuRuralHousehold (facts : XinyuRuralHouseholdFacts) : Bool :=
  facts.hasLocalCollectivePermanentRegistration &&
  facts.isCollectiveMemberFamily &&
  facts.enjoysStatutoryRights &&
  facts.fulfillsCorrespondingDuties &&
  facts.enjoysCollectiveAssetAndIncomeDistribution

theorem xinyuRuralHouseholdEligibility (facts : XinyuRuralHouseholdFacts) :
    isXinyuRuralHousehold facts = true ↔
      facts.hasLocalCollectivePermanentRegistration = true ∧
      facts.isCollectiveMemberFamily = true ∧
      facts.enjoysStatutoryRights = true ∧
      facts.fulfillsCorrespondingDuties = true ∧
      facts.enjoysCollectiveAssetAndIncomeDistribution = true := by
  simp [isXinyuRuralHousehold, and_assoc]

example : isXinyuRuralVillager true true = true := rfl
example : isXinyuRuralVillager true false = false := rfl
example : isXinyuRuralHousehold ⟨true, true, true, true, true⟩ = true := rfl
example : isXinyuRuralHousehold ⟨true, true, true, false, true⟩ = false := rfl

end LocalLaw.«江西省».«新余市».«新余市农村房屋建设管理条例»
