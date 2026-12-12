import Std

/- 《浙江省企业民主管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2010-03-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
-/

namespace LocalLaw.«浙江省».«本级».«浙江省企业民主管理条例»

/- 原文
第十四条　职工代表大会届期一般与本企业工会届期相同。
如遇企业停产停业、改制、重组等特殊情况，以书面形式报上一级工会同意，可以提前或者延期换届。
-/

/- 企业职工代表大会的特殊换届安排。提前或延期换届须有特殊情况，并书面报上一级工会同意。 -/
def alteredTermAllowed (specialCircumstances submittedInWriting superiorUnionAgreed : Bool) : Bool :=
  specialCircumstances && submittedInWriting && superiorUnionAgreed

theorem writtenSubmissionNecessary (specialCircumstances superiorUnionAgreed : Bool) :
    alteredTermAllowed specialCircumstances false superiorUnionAgreed = false := by
  cases specialCircumstances <;> rfl

example : alteredTermAllowed true true true = true := rfl
example : alteredTermAllowed true false true = false := rfl
example : alteredTermAllowed true true false = false := rfl

/- 原文
第二十五条　罢免职工董事、职工监事，应当有三分之一以上的职工代表或者十分之一以上职工联名提议，并经职工代表大会或者职工大会通过。
-/

/- 职工董事、职工监事的罢免程序。职工代表联名达到三分之一或职工联名达到十分之一，且职工代表大会或职工大会通过。 -/
def removalAllowed (representativeSigners representatives employeeSigners employees : Nat)
    (assemblyApproved : Bool) : Prop :=
  ((0 < representatives ∧ representatives ≤ 3 * representativeSigners) ∨
   (0 < employees ∧ employees ≤ 10 * employeeSigners)) ∧ assemblyApproved = true

theorem approvalCannotReplaceSignatureThreshold
    {representativeSigners representatives employeeSigners employees : Nat}
    (representativeShortfall : 3 * representativeSigners < representatives)
    (employeeShortfall : 10 * employeeSigners < employees) :
    ¬ removalAllowed representativeSigners representatives employeeSigners employees true := by
  rintro ⟨representativesMet | employeesMet, _⟩
  · exact (Nat.not_lt_of_ge representativesMet.2) representativeShortfall
  · exact (Nat.not_lt_of_ge employeesMet.2) employeeShortfall

example : removalAllowed 10 30 0 100 true := by
  unfold removalAllowed
  decide

example : removalAllowed 0 30 10 100 true := by
  unfold removalAllowed
  decide

example : ¬ removalAllowed 9 30 9 100 true := by
  unfold removalAllowed
  decide

example : ¬ removalAllowed 10 30 10 100 false := by
  unfold removalAllowed
  decide

end LocalLaw.«浙江省».«本级».«浙江省企业民主管理条例»
