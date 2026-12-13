import Std

/- 《张家口市物业管理条例》
张家口市人民代表大会常务委员会 · 索引公布日 2021-06-08，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
-/

namespace LocalLaw.«河北省».«张家口市».«张家口市物业管理条例»

/- 原文
第二十四条　一个物业管理区域内，已交付业主的专有部分达到建筑物总面积百分之五十以上的，占业主总人数百分之五以上的业主、专有部分占建筑物总面积百分之五以上的业主或者建设单位均可以向街道办事处（乡镇人民政府）提出成立业主大会的申请。
物业管理区域业主人数较少且经全体业主一致同意，决定不成立业主大会的，由业主共同履行业主大会、业主委员会职责。
-/

/- 申请成立业主大会。已交付面积达到五成后，三类申请人之一可以提出申请。输入为同一管理区域面积或人数折算的整数百分比。 -/
def mayApplyForOwnersAssembly (delivered applicantOwners applicantArea : Nat)
    (isDeveloper : Bool) : Bool :=
  decide (50 ≤ delivered) &&
    (decide (5 ≤ applicantOwners) || decide (5 ≤ applicantArea) || isDeveloper)

theorem deliveryBelowThresholdBlocksApplication (delivered applicantOwners applicantArea : Nat)
    (isDeveloper : Bool) (below : delivered < 50) :
    mayApplyForOwnersAssembly delivered applicantOwners applicantArea isDeveloper = false := by
  simp [mayApplyForOwnersAssembly, Nat.not_le_of_gt below]

example : mayApplyForOwnersAssembly 50 0 5 false = true := by decide
example : mayApplyForOwnersAssembly 49 5 5 true = false := by decide
example : mayApplyForOwnersAssembly 50 4 4 false = false := by decide

/- 原文
第四十二条　有下列情形之一的，可以组建物业管理委员会：
不具备成立业主大会条件；
具备成立业主大会条件，但是确有困难未成立；
业主大会成立后，未能选举产生业主委员会。
-/

/- 组建物业管理委员会。组建许可适用于业主大会不具备成立条件、具备条件但确有困难未成立、或大会成立后未能选举产生业主委员会三种情形。 -/
def mayFormPropertyCommittee (eligible assemblyFormed genuineDifficulty
    ownersCommitteeElected : Bool) : Bool :=
  (!eligible && !assemblyFormed) ||
    (eligible && !assemblyFormed && genuineDifficulty) ||
    (assemblyFormed && !ownersCommitteeElected)

theorem eligibleWithoutDifficultyDoesNotQualify (elected : Bool) :
    mayFormPropertyCommittee true false false elected = false := by rfl

example : mayFormPropertyCommittee true false true false = true := by decide
example : mayFormPropertyCommittee true true false true = false := by decide

end LocalLaw.«河北省».«张家口市».«张家口市物业管理条例»


/- 《张家口市物业管理条例》
张家口市人民代表大会常务委员会 · 索引公布日 2021-06-08，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
-/

namespace LocalLaw.«河北省».«张家口市».«张家口市物业管理条例».Extra41

/- 原文
第四十一条　街道办事处（乡镇人民政府）负责组建物业管理委员会。物业管理委员会作为临时机构，组织业主共同决定物业管理事项，并推动符合条件的物业管理区域成立业主大会、选举产生业主委员会。
-/

/- 全文。街道办事处或乡镇人民政府负责组建临时物业管理委员会，由其组织业主作决定，并推动符合条件区域组建业主大会及选举业委会。 -/
def mustFormCommittee41 (streetOffice townshipGovernment : Bool) : Bool :=
  streetOffice || townshipGovernment

def mustOrganizeOwners41 (temporaryPropertyCommittee : Bool) (commonPropertyMatter : Bool) : Bool :=
  temporaryPropertyCommittee && commonPropertyMatter

def mustAdvanceElection41 (temporaryPropertyCommittee eligibleArea : Bool) : Bool :=
  temporaryPropertyCommittee && eligibleArea

theorem eligibleElectionSupport41 : mustAdvanceElection41 true true = true := rfl
example : mustAdvanceElection41 true false = false := rfl
example : mustOrganizeOwners41 true true = true := rfl
example : mustOrganizeOwners41 false true = false := rfl
example : mustFormCommittee41 false true = true := rfl
example : mustFormCommittee41 false false = false := rfl

/- 原文
第四十八条　物业服务人不得将其应当提供的全部物业服务转委托给第三人，或者将全部物业服务支解后分别转委托给第三人。
-/

/- 全文。物业服务人不得整体转委托全部应提供服务，也不得拆分并转委托全部服务。 -/
def fullDelegationProhibited48 (propertyProvider allOwedServices delegationToThirdParty splitThenDelegateAll : Bool) : Bool := propertyProvider && allOwedServices && (delegationToThirdParty || splitThenDelegateAll)
theorem fullDelegationProhibited48Positive : fullDelegationProhibited48 true true false true = true := rfl
example : fullDelegationProhibited48 true true false true = true := rfl
example : fullDelegationProhibited48 true false true false = false := rfl

end LocalLaw.«河北省».«张家口市».«张家口市物业管理条例».Extra41
