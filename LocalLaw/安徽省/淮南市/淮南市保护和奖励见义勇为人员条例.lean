import Std

/- 《淮南市保护和奖励见义勇为人员条例》
淮南市人民代表大会常务委员会 · 施行日 2009-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
-/

namespace LocalLaw.«安徽省».«淮南市».«淮南市保护和奖励见义勇为人员条例»

/- 原文
第十三条　见义勇为负伤人员的医疗费、误工费等费用，依法由加害人或者责任人承担；没有加害人、责任人或者加害人、责任人没有能力承担的，由有关单位和部门按照本条例第十四条、第十五条的规定承担。
受益人应当对见义勇为负伤人员的医疗费、误工费等费用，依法给予适当补偿。
-/

/- 见义勇为负伤相关费用的承担顺序。没有可承担费用的加害人或责任人时，由有关单位和部门按第十四、十五条承担。 -/
def fallbackExpenseAllocation (hasWrongdoer wrongdoerCanPay hasResponsible responsibleCanPay : Bool) :
    Bool :=
  !((hasWrongdoer && wrongdoerCanPay) || (hasResponsible && responsibleCanPay))

theorem able_responsible_party_precludes_fallback (wrongdoerCanPay : Bool) :
    fallbackExpenseAllocation false wrongdoerCanPay true true = false := by
  simp [fallbackExpenseAllocation]

example : fallbackExpenseAllocation true false false false = true := by decide
example : fallbackExpenseAllocation false false true true = false := by decide

/- 原文
第二十四条　市见义勇为专项基金（资金）应当用于:
（一）表彰、奖励和抚恤、慰问见义勇为人员;
（二）办理见义勇为牺牲或伤残人员无记名人身保险;
（三）补助因见义勇为而伤残、牺牲、家庭生活困难的人员或者按照本条例第十四条、第十五条规定承担的医疗费、误工费等；
（四）保护和奖励见义勇为人员需要支付的其他费用。
县、区见义勇为专项经费主要用于慰问、补助见义勇为生活困难人员等发生的费用。
-/

/- 市见义勇为专项基金用途。市专项基金可用于条文列明的用途及保护和奖励见义勇为人员所需的其他费用。 -/
def municipalFundPurpose (commendationOrSupport qualifyingInsurance qualifyingSubsidy
    otherNecessaryCost : Bool) : Bool :=
  commendationOrSupport || qualifyingInsurance || qualifyingSubsidy || otherNecessaryCost

theorem unrelated_expense_outside_municipal_fund_purposes (otherNecessaryCost : Bool) :
    municipalFundPurpose false false false otherNecessaryCost = otherNecessaryCost := by
  simp [municipalFundPurpose]

example : municipalFundPurpose false true false false = true := by decide
example : municipalFundPurpose false false false false = false := by decide

end LocalLaw.«安徽省».«淮南市».«淮南市保护和奖励见义勇为人员条例»
