import Std

/- 《本溪市科学技术进步条例》
本溪市人民代表大会常务委员会 · 索引公布日 2017-10-20，施行日 2017-10-20
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市科学技术进步条例»

/- 原文
第二十八条　各级人民政府应鼓励科研单位、大专院校和企业承担国家、省和市的科学技术计划项目，在项目完成鉴定后，经市科学技术行政部门批准，可以从项目完成后的结余经费中，提取一定数额奖励项目承担人员。
-/

/- 计划项目结余经费奖励。科研单位、大专院校和企业承担的国家、省或市科技计划项目完成鉴定后，经市科技行政部门批准，可从结余经费提取一定数额奖励项目承担人员。 -/
def rewardFromProjectBalance
    (coveredProjectAndEntity appraisalCompleted cityApproved : Bool)
    (amount remainingFunds : Nat) : Prop :=
  coveredProjectAndEntity = true ∧ appraisalCompleted = true ∧ cityApproved = true ∧
    0 < amount ∧ amount ≤ remainingFunds

theorem projectRewardRequiresMunicipalApproval
    (coveredProjectAndEntity appraisalCompleted cityApproved : Bool)
    (amount remainingFunds : Nat)
    (permitted : rewardFromProjectBalance coveredProjectAndEntity appraisalCompleted
      cityApproved amount remainingFunds) : cityApproved = true :=
  permitted.2.2.1

example : rewardFromProjectBalance true true true 2 3 := by
  unfold rewardFromProjectBalance
  decide
example : ¬ rewardFromProjectBalance true true false 2 3 := by
  unfold rewardFromProjectBalance
  decide
example : ¬ rewardFromProjectBalance true true true 4 3 := by
  unfold rewardFromProjectBalance
  decide

/- 原文
第三十条　各银行和其他金融机构，应当调剂资金，每年从贷款总规模中划出一定比例作为科学技术开发贷款。省级以上科学技术项目贷款规模下达到市后，优先于其他项目给予安排；市级科学技术贷款项目由市科学技术行政部门统一提出并与有关金融机构共同审定。
-/

/- 科技项目贷款安排和审定。省级以上科技项目贷款规模下达到市后优先安排，市级科技贷款项目由市科技行政部门统一提出并与有关金融机构共同审定。 -/
def priorityForHigherLevelLoan (provincialOrHigher quotaAllocatedToCity : Bool) : Bool :=
  provincialOrHigher && quotaAllocatedToCity

def cityLoanProcedure (unifiedSubmissionByCityDepartment jointReview : Bool) : Bool :=
  unifiedSubmissionByCityDepartment && jointReview

theorem cityLoanProcedureNeedsJointReview (submitted : Bool) :
    cityLoanProcedure submitted false = false := by simp [cityLoanProcedure]

example : priorityForHigherLevelLoan true true = true := by decide
example : priorityForHigherLevelLoan true false = false := by decide
example : cityLoanProcedure true true = true := by decide
example : cityLoanProcedure true false = false := by decide

/- 原文
第四十四条　违反财经制度，挪用、克扣、截留各级科学技术经费的，由主管机关责令限期归还。情节轻微的由其主管部门给予行政处分；情节严重的，对责任人员处以三个月以下基本工资总额的罚款；构成犯罪的，由司法机关追究责任人的刑事责任。
-/

/- 科技经费违规处理。违反财经制度挪用、克扣或截留科技经费的，主管机关责令限期归还。严重情节下对责任人员的罚款以三个月基本工资总额为上限。 -/
def returnOrder (financialRulesViolated misappropriated withheld retained : Bool) : Bool :=
  financialRulesViolated && (misappropriated || withheld || retained)

def seriousViolationFine (coveredViolation serious responsible : Bool)
    (fine threeMonthBasicPay : Nat) : Prop :=
  coveredViolation = true ∧ serious = true ∧ responsible = true ∧
    0 < fine ∧ fine ≤ threeMonthBasicPay

theorem seriousViolationFineWithinThreeMonthTotal (violation serious responsible : Bool)
    (fine threeMonthBasicPay : Nat)
    (covered : seriousViolationFine violation serious responsible fine threeMonthBasicPay) :
    fine ≤ threeMonthBasicPay :=
  covered.2.2.2.2

example : returnOrder true false true false = true := by decide
example : returnOrder false true false false = false := by decide
example : seriousViolationFine true true true 30 30 := by
  unfold seriousViolationFine
  decide
example : ¬ seriousViolationFine true true true 31 30 := by
  unfold seriousViolationFine
  decide

end LocalLaw.«辽宁省».«本溪市».«本溪市科学技术进步条例»
