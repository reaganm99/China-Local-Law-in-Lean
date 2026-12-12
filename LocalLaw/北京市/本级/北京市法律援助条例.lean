/-
北京市法律援助条例
北京市人民代表大会常务委员会，2008年12月19日通过，2009年3月1日起施行。
法源 https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
-/

namespace LocalLaw.«北京市».«法律援助»

/-
第二十六条
由人民法院指定辩护的案件，人民法院应当在开庭10日前将指定辩护通知书和起诉书副本或者判决书副本送交其所在地的法律援助机构。

法律援助机构应当及时将与案件有关的材料转交法律援助服务机构，并在人民法院开庭3日前，将确定的承办人员名单告知作出指定的人民法院。

建模范围：第一款送交材料、第二款通知名单的期限。
-/
def meetsDesignatedDefenseDeadlines (courtDaysBefore noticeDaysBefore : Nat) : Prop :=
  10 ≤ courtDaysBefore ∧ 3 ≤ noticeDaysBefore

theorem bothDeadlinesRequired (courtDaysBefore noticeDaysBefore : Nat) :
    meetsDesignatedDefenseDeadlines courtDaysBefore noticeDaysBefore ↔
      10 ≤ courtDaysBefore ∧ 3 ≤ noticeDaysBefore := Iff.rfl

example : meetsDesignatedDefenseDeadlines 10 3 := by
  simp [meetsDesignatedDefenseDeadlines]
example : ¬ meetsDesignatedDefenseDeadlines 9 3 := by
  simp [meetsDesignatedDefenseDeadlines]
example : ¬ meetsDesignatedDefenseDeadlines 10 2 := by
  simp [meetsDesignatedDefenseDeadlines]

/-
第二十七条
法律援助机构提供法律援助的诉讼案件，受援人向人民法院提起诉讼的，人民法院应当缓收诉讼费。

人民法院判决受援人胜诉的，诉讼费应当由对方当事人负担；判决受援人败诉的，人民法院根据受援人的经济状况决定减收、免收诉讼费。

建模范围：第二款。
-/
inductive RecipientJudgment where
  | wins | loses

inductive LitigationFeeDisposition where
  | paidByOtherParty | courtDecidesReductionOrWaiver
  deriving DecidableEq

def litigationFeeDisposition : RecipientJudgment → LitigationFeeDisposition
  | .wins => .paidByOtherParty
  | .loses => .courtDecidesReductionOrWaiver

theorem otherPartyPaysIffRecipientWins (judgment : RecipientJudgment) :
    litigationFeeDisposition judgment = .paidByOtherParty ↔ judgment = .wins := by
  cases judgment <;> simp [litigationFeeDisposition]

example : litigationFeeDisposition .wins = .paidByOtherParty := rfl
example : litigationFeeDisposition .loses ≠ .paidByOtherParty := by decide

/-
第二十九条 有下列情形之一的，法律援助机构可以先行提供法律援助：

（一）不及时提供法律援助可能使当事人面临重大人身或者财产危险的；

（二）不及时提供法律援助可能会造成不良社会影响的；

（三）有其他紧急或者特殊情形的。

法律援助机构发现先行提供法律援助的受援人不符合本条例规定的法律援助条件，应当终止法律援助。因先行提供法律援助而发生的费用，由受援人承担。

建模范围：全条。
-/
def permitsEarlyAid (majorRisk socialImpact otherUrgentOrSpecial : Bool) : Bool :=
  majorRisk || socialImpact || otherUrgentOrSpecial

def requiresTerminationOfEarlyAid (alreadyProvided ineligibilityFound : Bool) : Bool :=
  alreadyProvided && ineligibilityFound

def recipientBearsEarlyAidCosts (alreadyProvided ineligibilityFound : Bool) : Bool :=
  alreadyProvided && ineligibilityFound

theorem discoveredIneligibilityAfterEarlyAid (ineligibilityFound : Bool) :
    requiresTerminationOfEarlyAid true ineligibilityFound = true ∧
      recipientBearsEarlyAidCosts true ineligibilityFound = true ↔
        ineligibilityFound = true := by
  cases ineligibilityFound <;> decide

example : permitsEarlyAid false true false = true := rfl
example : permitsEarlyAid false false false = false := rfl
example : requiresTerminationOfEarlyAid true true = true := rfl
example : requiresTerminationOfEarlyAid true false = false := rfl

/-
第三十条
发现下列情形之一的，法律援助人员应当向作出提供法律援助决定的法律援助机构报告，法律援助机构经审查核实，应当终止法律援助：

（一）以欺骗、隐瞒事实或者其他不正当手段获得法律援助的；

（二）受援人的经济状况发生变化，不再符合法律援助条件的；

（三）案件终止审理或者已被撤销的；

（四）受援人另行委托律师或者其他代理人的；

（五）受援人要求终止法律援助的；

（六）受援人违反法律援助协议，使协议难以继续履行的。

建模范围：全条。
-/
structure TerminationGrounds where
  improperMeans : Bool
  financialChangeAndIneligible : Bool
  proceedingsEndedOrRevoked : Bool
  retainedAnotherRepresentative : Bool
  recipientRequestedTermination : Bool
  agreementBreachImpairsPerformance : Bool

def requiresAidReport (grounds : TerminationGrounds) : Bool :=
  grounds.improperMeans || grounds.financialChangeAndIneligible ||
    grounds.proceedingsEndedOrRevoked || grounds.retainedAnotherRepresentative ||
    grounds.recipientRequestedTermination || grounds.agreementBreachImpairsPerformance

def requiresAidTermination (grounds : TerminationGrounds) (verified : Bool) : Bool :=
  requiresAidReport grounds && verified

theorem verificationNeededForTermination (grounds : TerminationGrounds) :
    requiresAidTermination grounds false = false := by
  simp [requiresAidTermination]

example : requiresAidTermination ⟨false, false, false, false, true, false⟩ true = true := rfl
example : requiresAidTermination ⟨false, false, false, false, true, false⟩ false = false := rfl
example : requiresAidTermination ⟨false, false, false, false, false, false⟩ true = false := rfl

end LocalLaw.«北京市».«法律援助»
