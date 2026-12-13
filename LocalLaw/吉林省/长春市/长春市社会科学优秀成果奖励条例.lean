import Std

/- 《长春市社会科学优秀成果奖励条例》
长春市人民代表大会常务委员会 · 索引公布日 2012-10-19
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887a9403f02
-/

namespace LocalLaw.«吉林省».«长春市».«长春市社会科学优秀成果奖励条例»

/- 原文
第三条　长春市社会科学优秀成果奖（以下简称社会科学优秀成果奖）每二年评审一次，由市人民政府颁奖，为本市社会科学研究领域的最高奖励。
-/

/- 评审周期、颁奖机关与奖励层级。两年评审一次，由市政府颁奖，为该领域全市最高奖励。 -/
inductive AwardAuthority where
  | municipalGovernment | other

def reviewDue (yearsSinceLastReview : Nat) : Bool :=
  yearsSinceLastReview == 2

def designatedAwardAuthority : AwardAuthority → Bool
  | .municipalGovernment => true
  | .other => false

def awardRank (isMunicipalSocialScienceAward : Bool) : Option Nat :=
  if isMunicipalSocialScienceAward then some 1 else none

theorem twoYearReviewByMunicipalGovernment :
    reviewDue 2 = true ∧ designatedAwardAuthority .municipalGovernment = true ∧
    designatedAwardAuthority .other = false := by decide

example : reviewDue 1 = false := by decide
example : awardRank true = some 1 := by decide

/- 原文
第十六条　对社会科学优秀成果奖获得者，颁发证书和奖金。
-/

/- 获奖者待遇。获奖者同时获颁证书和奖金。 -/
def awardBenefitsSatisfied (winner certificate prizeMoney : Bool) : Bool :=
  !winner || (certificate && prizeMoney)

theorem certificateAloneInsufficient :
    awardBenefitsSatisfied true true false = false := by decide

example : awardBenefitsSatisfied true true true = true := by decide
example : awardBenefitsSatisfied true false true = false := by decide

/- 原文
第十八条　有关评审经费和奖励经费，由市政府专项核拨，专款专用。
-/

/- 评审和奖励经费。评审及奖励经费须由市政府专项核拨并专款专用。 -/
inductive Expense where
  | review | award

def compliantFunding (_ : Expense) (municipalAllocation dedicatedAllocation dedicatedUse : Bool) : Bool :=
  municipalAllocation && dedicatedAllocation && dedicatedUse

theorem earmarkedUseRequired (expense : Expense) :
    compliantFunding expense true true false = false := by cases expense <;> decide

example : compliantFunding .review true true true = true := by decide
example : compliantFunding .award false true true = false := by decide

/- 原文
第十九条　获得社会科学优秀成果奖后，因知识产权引起纠纷，由获奖作者承担由此引起的法律责任。
-/

/- 获奖后知识产权纠纷责任。获奖后因知识产权产生纠纷的，由获奖作者承担由此产生的法律责任。 -/
inductive LiableParty where
  | winningAuthor
  deriving DecidableEq

def assignedLiability (afterAward ipDispute : Bool) : Option LiableParty :=
  if afterAward && ipDispute then some .winningAuthor else none

theorem winningAuthorBearsIPDisputeLiability :
    assignedLiability true true = some .winningAuthor := by decide

example : assignedLiability true false = none := by decide
example : assignedLiability false true = none := by decide

end LocalLaw.«吉林省».«长春市».«长春市社会科学优秀成果奖励条例»
