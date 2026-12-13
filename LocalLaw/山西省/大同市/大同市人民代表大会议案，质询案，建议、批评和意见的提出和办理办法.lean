import Std

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
大同市人民代表大会 · 国家库快照版本 4028abcc612777930161287071682e8b
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
-/

namespace LocalLaw.«山西省».«大同市».«大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法»

/- 原文
第七条　本办法所称代表议案，是指市人民代表大会十名以上的代表联名，向市人民代表大会提出属于市人民代表大会及其常务委员会职权范围内的要求列入市人民代表大会及其常务委员会会议议程的议事原案。
-/

/- 代表议案的界定。代表议案须由十名以上市人大代表联名，向市人大提出，属于市人大及其常委会职权范围并请求列入会议议程 -/
def representativeMotion
    (signatories : Nat) (submittedToCongress withinAuthority seeksAgendaEntry : Bool) :
    Bool :=
  decide (10 ≤ signatories) && submittedToCongress && withinAuthority && seeksAgendaEntry

theorem representativeMotionHasTenSignatories (signatories : Nat)
    (submittedToCongress withinAuthority seeksAgendaEntry : Bool)
    (valid : representativeMotion signatories submittedToCongress withinAuthority seeksAgendaEntry = true) :
    10 ≤ signatories := by
  simp [representativeMotion] at valid
  exact valid.1.1.1

example : representativeMotion 10 true true true = true := by decide
example : representativeMotion 9 true true true = false := by decide
example : representativeMotion 11 true false true = false := by decide

/- 原文
第十条　代表议案一般在市人民代表大会召开之日起，至大会主席团决定的代表提出议案截止时间之前提交。符合议案基本条件、准备成熟的代表议案，也可以在大会闭会期间提出。
-/

/- 闭会期间提交。符合议案基本条件且准备成熟的代表议案可以在闭会期间提出 -/
def outOfSessionFiling (basicConditions ready : Bool) : Bool :=
  basicConditions && ready

theorem outOfSessionRequiresConditionsAndReadiness (basicConditions ready : Bool) :
    outOfSessionFiling basicConditions ready = true ↔
      basicConditions = true ∧ ready = true := by
  simp [outOfSessionFiling]

example : outOfSessionFiling true true = true := by decide
example : outOfSessionFiling true false = false := by decide
example : outOfSessionFiling false true = false := by decide

end LocalLaw.«山西省».«大同市».«大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法»


/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
大同市人民代表大会 · 国家库快照版本 4028abcc612777930161287071682e8b
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
-/

namespace LocalLaw.«山西省».«大同市».«大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法».Extra2

/- 原文
第二条　代表依法向本级人民代表大会提出代表议案，质询案，建议、批评和意见，是执行代表职务，代表人民参与行使国家权力的一项重要工作，是法律赋予代表的权利。
-/

/- 代表向本级大会提出事项的履职性质。事项包括议案、质询案、建议、批评和意见。 -/
def exercisesDeputySubmissionRight (isDeputy submittedLawfully ownLevelCongress coveredSubmission : Bool) : Bool := isDeputy && submittedLawfully && ownLevelCongress && coveredSubmission
theorem exercisesDeputySubmissionRightRequiresIsDeputy (isDeputy submittedLawfully ownLevelCongress coveredSubmission : Bool) (h : exercisesDeputySubmissionRight isDeputy submittedLawfully ownLevelCongress coveredSubmission = true) :
    isDeputy = true := by
  cases isDeputy <;> simp_all [exercisesDeputySubmissionRight]
example : exercisesDeputySubmissionRight true true true true = true := by decide
example : exercisesDeputySubmissionRight false true true true = false := by decide

end LocalLaw.«山西省».«大同市».«大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法».Extra2
