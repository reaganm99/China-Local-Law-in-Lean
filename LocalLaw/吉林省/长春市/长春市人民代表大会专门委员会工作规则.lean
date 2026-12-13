import Std

/- 《长春市人民代表大会专门委员会工作规则》
长春市人民代表大会常务委员会 · 索引公布日 2023-04-14，施行日 2023-04-14
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
-/

namespace LocalLaw.«吉林省».«长春市».«长春市人民代表大会专门委员会工作规则»

/- 原文
第四条　专门委员会由主任委员、副主任委员和委员若干人组成。专门委员会主任委员、副主任委员和委员人选，由主席团在代表中提名，市人民代表大会全体会议通过。市人民代表大会闭会期间，常务委员会可以任免专门委员会的个别副主任委员和部分委员，由主任会议在代表中提名，常务委员会会议通过。
专门委员会每届任期同市人民代表大会每届任期相同，履行职责到下届市人民代表大会产生新的专门委员会为止。
-/

/- 闭会期间的个别副主任委员和部分委员任免。闭会期间的常委会任免程序以规定的人选范围、主任会议在代表中提名及常委会会议通过为条件。 -/
def interimCommitteeChange (inRecess eligibleOffice candidateIsDeputy nominatedByChairs approvedByStandingCommittee : Bool) : Bool :=
  inRecess && eligibleOffice && candidateIsDeputy && nominatedByChairs && approvedByStandingCommittee

theorem interimChangeRequiresEligibleOfficeAndNomination (recess office deputy nominated approved : Bool)
    (h : interimCommitteeChange recess office deputy nominated approved = true) :
    recess = true ∧ office = true ∧ nominated = true := by
  cases recess <;> cases office <;> cases deputy <;> cases nominated <;> cases approved <;>
    simp_all [interimCommitteeChange]

example : interimCommitteeChange true true true true true = true := rfl
example : interimCommitteeChange true true true false true = false := rfl
example : interimCommitteeChange true false true true true = false := rfl

end LocalLaw.«吉林省».«长春市».«长春市人民代表大会专门委员会工作规则»
