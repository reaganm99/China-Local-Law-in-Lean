import Std

/- 《广西壮族自治区抗旱条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2017-05-25，施行日 2017-07-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区抗旱条例»

/- 原文
第六条　县级以上人民政府应当建立、完善与经济社会发展水平和抗旱减灾要求相适应的资金投入机制，将抗旱工作所需经费纳入本级财政预算，保障抗旱工作的正常开展。
发生严重干旱和特大干旱时，有关人民政府应当及时增加抗旱减灾资金。
-/

/- 财政经费。县级以上政府须建立与发展水平及减灾要求相适应的投入机制，将所需经费纳入本级预算。 -/
def budgetCompliant (mechanismMatches localBudget : Bool) : Prop :=
  mechanismMatches = true ∧ localBudget = true

def mustIncreaseFunding (governmentConcerned severe extreme : Bool) : Prop :=
  governmentConcerned = true ∧ (severe || extreme) = true

theorem increaseFunding_iff (governmentConcerned severe extreme : Bool) :
    mustIncreaseFunding governmentConcerned severe extreme ↔
      governmentConcerned = true ∧ (severe = true ∨ extreme = true) := by
  cases governmentConcerned <;> cases severe <;> cases extreme <;>
    simp [mustIncreaseFunding]

example : mustIncreaseFunding true false true := by unfold mustIncreaseFunding; decide
example : ¬ mustIncreaseFunding true false false := by unfold mustIncreaseFunding; decide
example : ¬ mustIncreaseFunding false true false := by unfold mustIncreaseFunding; decide
example : ¬ budgetCompliant true false := by unfold budgetCompliant; decide

/- 原文
第二十四条　县级以上人民政府应当鼓励、扶持、引导农村集体经济组织、社会组织和个人兴办抗旱服务组织，参与抗旱减灾工作。
干旱灾害发生地县级人民政府防汛抗旱指挥机构可以采取政府公开招标、邀请招标、定向委托等方式，向社会抗旱服务组织购买抗旱服务。 
-/

/- 购买社会抗旱服务。受灾地县级政府防汛抗旱指挥机构可通过公开招标、邀请招标、定向委托等方式向社会抗旱服务组织购买服务。 -/
inductive ListedPurchaseMethod where
  | publicTender | invitedTender | directEntrustment
  deriving DecidableEq

def listedPurchaseEligible (_method : ListedPurchaseMethod)
    (affectedCounty countyCommand socialProvider : Bool) : Prop :=
  (affectedCounty && countyCommand && socialProvider) = true

theorem publicTenderEligible_iff (affectedCounty countyCommand socialProvider : Bool) :
    listedPurchaseEligible .publicTender affectedCounty countyCommand socialProvider ↔
      affectedCounty = true ∧ countyCommand = true ∧ socialProvider = true := by
  cases affectedCounty <;> cases countyCommand <;> cases socialProvider <;>
    simp [listedPurchaseEligible]

example : listedPurchaseEligible .invitedTender true true true := by unfold listedPurchaseEligible; decide
example : ¬ listedPurchaseEligible .directEntrustment false true true := by unfold listedPurchaseEligible; decide
example : ¬ listedPurchaseEligible .publicTender true true false := by unfold listedPurchaseEligible; decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区抗旱条例»
