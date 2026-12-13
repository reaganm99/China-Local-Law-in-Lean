import Std

/- 《山西省企业集体合同条例》
山西省人民代表大会常务委员会 · 索引公布日 1998-11-30，施行日 1999-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
-/

namespace LocalLaw.«山西省».«本级».«山西省企业集体合同条例»

/- 原文
第八条　双方可以根据实际签订综合性集体合同或单项集体合同。
集体合同的期限为一至三年。
-/

/- 第二款。以整年表示合同期限时，适用一至三年的闭区间 -/
def validWholeYearTerm (years : Nat) : Prop := 1 ≤ years ∧ years ≤ 3

theorem term_at_most_three {years : Nat}
    (valid : validWholeYearTerm years) : years ≤ 3 := valid.2

example : validWholeYearTerm 1 := by unfold validWholeYearTerm; decide
example : validWholeYearTerm 3 := by unfold validWholeYearTerm; decide
example : ¬ validWholeYearTerm 4 := by unfold validWholeYearTerm; decide

/- 原文
第十三条　企业应保证职工协商代表履行职责必要的工作时间。
职工协商代表在劳动合同期内，除具有《劳动法》规定的有关情形外，企业不得与其解除劳动合同。
企业不得对协商代表进行打击报复。
企业经济性裁减人员，协商代表有保留工作的优先权。
-/

/- 第二款。职工协商代表在劳动合同期内，且不存在劳动法规定的有关情形时，企业受到解除限制 -/
def dismissalRestricted (employeeRepresentative contractInForce statutoryException : Bool) :
    Bool :=
  employeeRepresentative && contractInForce && !statutoryException

theorem exception_excludes_dismissal_restriction (representative inForce : Bool) :
    dismissalRestricted representative inForce true = false := by
  cases representative <;> cases inForce <;> rfl

example : dismissalRestricted true true false = true := rfl
example : dismissalRestricted true true true = false := rfl
example : dismissalRestricted true false false = false := rfl

end LocalLaw.«山西省».«本级».«山西省企业集体合同条例»
