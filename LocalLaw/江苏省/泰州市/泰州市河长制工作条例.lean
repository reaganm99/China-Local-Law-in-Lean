import Std

/- 《泰州市河长制工作条例》
泰州市人民代表大会常务委员会 · 索引公布日 2021-10-11，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市河长制工作条例»

/- 原文
第十五条　村（居）级河长负责落实上级总河长、河长决策和交办事项，开展河湖保护宣传教育和责任河湖巡查，劝阻、制止涉河湖违法行为。
市、县级市（区）、乡镇人民政府和街道办事处应当为村（居）级河长履行职责，开展河湖治理管护工作提供经费、技术等支持。
-/

/- 村居级河长职责及履职支持。村居级河长开展宣传教育、巡查等工作，有关政府和街道办事处须提供经费和技术等支持。 -/
inductive VillageChiefSupportBody where
  | municipality | county | township | subdistrictOffice | other

def villageChiefSupportRequirementsMet (body : VillageChiefSupportBody)
    (funding technicalSupport : Bool) : Bool :=
  match body with
  | .municipality | .county | .township | .subdistrictOffice => funding && technicalSupport
  | .other => false

theorem fundingAloneInsufficient (body : VillageChiefSupportBody) :
    villageChiefSupportRequirementsMet body true false = false := by
  cases body <;> rfl

example : villageChiefSupportRequirementsMet .subdistrictOffice true true = true := rfl
example : villageChiefSupportRequirementsMet .township true false = false := rfl

/- 原文
第十九条　总河长、河长应当落实河湖巡查机制。
各级总河长对管辖区域内河湖开展巡查，每年不少于一次。
各级河长应当按照下列规定对责任河湖开展巡查：
（一）市、县级市（区）级河长巡查责任河湖每季度不少于一次；
（二）乡镇（街道）级河长巡查责任河湖每月不少于一次；
（三）村（居）级河长巡查责任河湖每周不少于一次。
对作为饮用水源地、应急水源地、备用水源地的河湖或者巡查发现治理管护问题较多的河湖，河长应当增加巡查次数。
-/

/- 责任河湖加密巡查。饮用、应急、备用水源地或治理管护问题较多的责任河湖应增加巡查次数。 -/
def requiresAdditionalPatrol (drinking emergency reserve manyIssues : Bool) : Bool :=
  drinking || emergency || reserve || manyIssues

def patrolFrequencyMet (baseline visits : Nat)
    (drinking emergency reserve manyIssues : Bool) : Prop :=
  baseline ≤ visits ∧
    (requiresAdditionalPatrol drinking emergency reserve manyIssues = true → baseline < visits)

theorem specialPatrolExceedsBaseline (baseline visits : Nat)
    (drinking emergency reserve manyIssues : Bool)
    (met : patrolFrequencyMet baseline visits drinking emergency reserve manyIssues)
    (extra : requiresAdditionalPatrol drinking emergency reserve manyIssues = true) :
    baseline < visits :=
  met.2 extra

example : patrolFrequencyMet 1 2 false true false false := by
  unfold patrolFrequencyMet requiresAdditionalPatrol
  decide

example : ¬ patrolFrequencyMet 1 1 false false true false := by
  unfold patrolFrequencyMet requiresAdditionalPatrol
  decide

end LocalLaw.«江苏省».«泰州市».«泰州市河长制工作条例»
