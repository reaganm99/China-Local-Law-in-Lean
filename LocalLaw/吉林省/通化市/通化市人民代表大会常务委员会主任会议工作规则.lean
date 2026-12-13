import Std

/- 《通化市人民代表大会常务委员会主任会议工作规则》
通化市人民代表大会常务委员会 · 索引公布日 2024-04-02，施行日 2024-04-02
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
-/

namespace LocalLaw.«吉林省».«通化市».«通化市人民代表大会常务委员会主任会议工作规则»

/- 原文
第二十二条　可以在常务委员会组成人员中提出常务委员会代表资格审查委员会主任委员、副主任委员和委员人选名单草案，提请常务委员会任免。
-/

/- 代表资格审查委员会人选。主任会议可从常委会组成人员中提出三类人选，任免由常委会办理 -/
def maySubmitNomination (chairIsMember viceChairsAreMembers nomineesAreMembers : Bool) : Bool :=
  chairIsMember && viceChairsAreMembers && nomineesAreMembers

theorem nomination_requires_committee_members
    (chair vice members : Bool) :
    maySubmitNomination chair vice members = true ↔
      chair = true ∧ vice = true ∧ members = true := by
  cases chair <;> cases vice <;> cases members <;> decide

example : maySubmitNomination true true true = true := by decide
example : maySubmitNomination true false true = false := by decide

/- 原文
第二十九条　可以同意提案人在交付表决前要求撤回已经列入常务委员会会议议程的议案。
-/

/- 撤回已列入常委会会议议程的议案。主任会议可在议案交付表决前同意提案人的撤回要求 -/
def mayConsentToWithdrawal (onAgenda beforeSubmissionForVote requestedByProposer : Bool) : Bool :=
  onAgenda && beforeSubmissionForVote && requestedByProposer

theorem withdrawal_requires_agenda_and_request
    (onAgenda beforeVote requested : Bool) :
    mayConsentToWithdrawal onAgenda beforeVote requested = true ↔
      onAgenda = true ∧ beforeVote = true ∧ requested = true := by
  cases onAgenda <;> cases beforeVote <;> cases requested <;> decide

example : mayConsentToWithdrawal true true true = true := by decide
example : mayConsentToWithdrawal true false true = false := by decide

end LocalLaw.«吉林省».«通化市».«通化市人民代表大会常务委员会主任会议工作规则»
