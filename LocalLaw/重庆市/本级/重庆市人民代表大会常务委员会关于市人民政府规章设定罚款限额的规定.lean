import Std

/- 《重庆市人民代表大会常务委员会关于市人民政府规章设定罚款限额的规定》
重庆市人民代表大会常务委员会 · 索引公布日 1997-07-17，施行日 1997-08-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb4fd3ec0
-/

namespace LocalLaw.«重庆市».«本级».«重庆市人民代表大会常务委员会关于市人民政府规章设定罚款限额的规定»

/- 原文
第一条　根据《中华人民共和国行政处罚法》第十三条规定，结合本市实际，制定本规定。
-/

/- 制定依据。依据行政处罚法第十三条并结合本市实际。 -/
def prescribedBasis (statutoryBasis localCircumstances : Bool) : Bool :=
  statutoryBasis && localCircumstances

theorem prescribedBasisRequiresBoth (statutoryBasis localCircumstances : Bool)
    (h : prescribedBasis statutoryBasis localCircumstances = true) : statutoryBasis = true ∧ localCircumstances = true := by
  simpa [prescribedBasis, Bool.and_eq_true] using h

example : prescribedBasis true true = true := by decide
example : prescribedBasis true false = false := by decide

/- 原文
第二条　重庆市人民政府制定的规章（以下简称规章），对违反行政管理秩序的行为设定罚款的限额，适用本规定。
-/

/- 适用范围。适用于市政府规章就违反行政管理秩序行为设定罚款限额。 -/
def limitApplies (cityGovernmentRule administrativeOrderFine : Bool) : Bool :=
  cityGovernmentRule && administrativeOrderFine

theorem limitAppliesRequiresBoth (cityGovernmentRule administrativeOrderFine : Bool)
    (h : limitApplies cityGovernmentRule administrativeOrderFine = true) : cityGovernmentRule = true ∧ administrativeOrderFine = true := by
  simpa [limitApplies, Bool.and_eq_true] using h

example : limitApplies true true = true := by decide
example : limitApplies true false = false := by decide

/- 原文
第三条　规章可以在法律、行政法规或本市地方性法规规定的给予罚款处罚的行为及其幅度范围内作出具体规定。
-/

/- 已有上位规定的具体化。罚款行为和幅度均不得超出已有规定。 -/
def specificationInBounds (conductCovered amountInRange : Bool) : Bool :=
  conductCovered && amountInRange

theorem specificationInBoundsRequiresBoth (conductCovered amountInRange : Bool)
    (h : specificationInBounds conductCovered amountInRange = true) : conductCovered = true ∧ amountInRange = true := by
  simpa [specificationInBounds, Bool.and_eq_true] using h

example : specificationInBounds true true = true := by decide
example : specificationInBounds true false = false := by decide

/- 原文
第四条　在某些领域尚未制定法律、行政法规或地方性法规的，对违反行政秩序的行为设定罚款的幅度，按下列规定执行：
（一）对非经营活动中的违反行政管理秩序的行为设定行政罚款最高金额不得超过一千元；
（二）对经营活动中违反行政管理秩序的行为设定行政罚款最高金额不得超过三万元；
（三）市人民政府制定规章时，可以在规定的罚款限额范围内，根据过罚相当的原则，对公民、法人或者其他组织设定不同幅度的处罚。
-/

/- 尚无所列法律规范时的罚款上限。非经营活动上限一千元，经营活动上限三万元。 -/
def fineWithinCap (business : Bool) (amount : Nat) : Bool :=
  amount ≤ (if business then 30000 else 1000)

theorem businessFineBound (amount : Nat)
    (h : fineWithinCap true amount = true) : amount ≤ 30000 := by
  simpa [fineWithinCap] using h

example : fineWithinCap false 1000 = true := by decide
example : fineWithinCap false 1001 = false := by decide
example : fineWithinCap true 30000 = true := by decide
example : fineWithinCap true 30001 = false := by decide

/- 原文
第五条　确因行政管理需要，个别规章设定的罚款数额需突破第四条第一项、第二项规定的，必须报市人民代表大会常务委员会批准。
-/

/- 突破第四条上限的审批。因行政管理需要突破限额须报市人大常委会批准。 -/
def exceptionCompliance (necessaryOverCap committeeApproval : Bool) : Bool :=
  !necessaryOverCap || committeeApproval

theorem exceptionComplianceRequiresCommitteeApproval (committeeApproval : Bool)
    (h : exceptionCompliance true committeeApproval = true) : committeeApproval = true := by
  simpa [exceptionCompliance] using h

example : exceptionCompliance true true = true := by decide
example : exceptionCompliance true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市人民代表大会常务委员会关于市人民政府规章设定罚款限额的规定»
