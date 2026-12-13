import Std

/- 《九江市立法条例》
九江市人民代表大会 · 索引公布日 2018-04-13，施行日 2018-04-13
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
-/

namespace LocalLaw.«江西省».«九江市».«九江市立法条例»

/- 原文
第一条　为了规范本市立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，建设法治九江，根据《中华人民共和国[立法法](javascript:SLC(245693,0))》《[江西省立法条例](javascript:SLC(16798488,0))》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。条文列明规范立法活动与提高立法质量。 -/
def listsLegislativePurposes (regulatesLawmaking : Bool) (improvesQuality : Bool) := regulatesLawmaking && improvesQuality

theorem listsLegislativePurposesCondition (regulatesLawmaking : Bool) (improvesQuality : Bool) (h₁ : regulatesLawmaking = true) (h₂ : improvesQuality = true) :
    listsLegislativePurposes regulatesLawmaking improvesQuality = true := by
  simp [listsLegislativePurposes, *]

example : listsLegislativePurposes true true = true := by decide
example : listsLegislativePurposes true false = false := by decide

/- 原文
第十四条　市人民政府向市人民代表大会或者其常务委员会提出的地方性法规案，应当经市人民政府全体会议或者常务会议讨论通过，并由市长签署。
-/

/- 政府提案签署。市政府全体会议或常务会议通过，并经市长签署。 -/
def governmentBillReady (plenaryApproved : Bool) (executiveApproved : Bool) (mayorSigned : Bool) := (plenaryApproved || executiveApproved) && mayorSigned

theorem governmentBillReadyCondition (plenaryApproved : Bool) (executiveApproved : Bool) (mayorSigned : Bool) (h₁ : executiveApproved = true) (h₂ : mayorSigned = true) :
    governmentBillReady plenaryApproved executiveApproved mayorSigned = true := by
  simp [governmentBillReady, *]

example : governmentBillReady false true true = true := by decide
example : governmentBillReady true false false = false := by decide

/- 原文
第二十条　列入市人民代表大会会议议程的地方性法规案，由有关专门委员会进行审议，向主席团提出审议意见，并印发会议。\
-/

/- 专门委员会审议。列入议程的法规案由专门委员会审议，向主席团提出意见并印发会议。 -/
def committeeReviewComplete (reviewed : Bool) (submittedToPresidium : Bool) (circulated : Bool) := reviewed && submittedToPresidium && circulated

theorem committeeReviewCompleteCondition (reviewed : Bool) (submittedToPresidium : Bool) (circulated : Bool) (h₁ : reviewed = true) (h₂ : submittedToPresidium = true) (h₃ : circulated = true) :
    committeeReviewComplete reviewed submittedToPresidium circulated = true := by
  simp [committeeReviewComplete, *]

example : committeeReviewComplete true true true = true := by decide
example : committeeReviewComplete true true false = false := by decide

/- 原文
第五十二条　地方性法规一般称为条例、规定、办法、实施办法、规则。
-/

/- 通常名称。判断是否为列举的五种常用法规名称。 -/
def usualInstrumentTitle (title : String) := title == "条例" || title == "规定" || title == "办法" || title == "实施办法" || title == "规则"

theorem usualInstrumentTitleCondition (title : String) (h : title = "规则") :
    usualInstrumentTitle title = true := by
  simp [usualInstrumentTitle, *]

example : usualInstrumentTitle "实施办法" = true := by decide
example : usualInstrumentTitle "通知" = false := by decide

/- 原文
第五十三条　交付市人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案或者未获得省人民代表大会常务委员会批准的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出。
-/

/- 重新提出。全体会议未通过或省人大常委会未批准的法规案，提案人认为确须制定且遵循法定程序时可以再提。 -/
def mayResubmitBill (localRejection : Bool) (provincialNonapproval : Bool) (proposerDeemsNecessary : Bool) (followsProcedure : Bool) := (localRejection || provincialNonapproval) && proposerDeemsNecessary && followsProcedure

theorem mayResubmitBillCondition (localRejection : Bool) (provincialNonapproval : Bool) (proposerDeemsNecessary : Bool) (followsProcedure : Bool) (h₁ : provincialNonapproval = true) (h₂ : proposerDeemsNecessary = true) (h₃ : followsProcedure = true) :
    mayResubmitBill localRejection provincialNonapproval proposerDeemsNecessary followsProcedure = true := by
  simp [mayResubmitBill, *]

example : mayResubmitBill false true true true = true := by decide
example : mayResubmitBill true false false true = false := by decide

/- 原文
第五十九条　本条例自公布之日起施行。
-/

/- 施行日。以公布当日为起点，公布日作为参数。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveOn (publicationDay day : Int) : Bool := decide (publicationDay ≤ day)
theorem publicationDayBoundary (publicationDay : Int) :
    effectiveOn publicationDay publicationDay = true ∧
    effectiveOn publicationDay (publicationDay - 1) = false := by
  simp only [effectiveOn, Int.le_refl, decide_true, true_and, decide_eq_false_iff_not]
  omega
example : effectiveOn 10 10 = true := by decide
example : effectiveOn 10 9 = false := by decide

end LocalLaw.«江西省».«九江市».«九江市立法条例»
