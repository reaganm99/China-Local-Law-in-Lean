import Std

/- 《海南省保护公民举报权利条例》
海南省人民代表大会常务委员会 · 索引公布日 1995-09-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2270131f4
-/

namespace LocalLaw.«海南省».«本级».«海南省保护公民举报权利条例»

/- 原文
第三条　公民可以通过面述、信函、电话或者其他形式举报。
举报应当说明被举报单位的名称、地址或者被举报人的姓名、单位、职务、住址以及违纪、违法、犯罪行为的线索、事实或者有关证据等。
-/

/- 举报应说明的内容。举报应说明被举报单位或者被举报人的身份信息，并提供线索、事实或有关证据 -/
structure ReportContents where
  unitName : Bool
  unitAddress : Bool
  personName : Bool
  personEmployer : Bool
  personPosition : Bool
  personAddress : Bool
  clue : Bool
  fact : Bool
  evidence : Bool

def reportContainsRequiredInformation (report : ReportContents) : Bool :=
  ((report.unitName && report.unitAddress) ||
    (report.personName && report.personEmployer && report.personPosition && report.personAddress)) &&
    (report.clue || report.fact || report.evidence)

theorem reportNeedsSupportingInformation (report : ReportContents)
    (noClue : report.clue = false) (noFact : report.fact = false) (noEvidence : report.evidence = false) :
    reportContainsRequiredInformation report = false := by
  simp [reportContainsRequiredInformation, noClue, noFact, noEvidence]

example : reportContainsRequiredInformation ⟨true, true, false, false, false, false, true, false, false⟩ = true := rfl
example : reportContainsRequiredInformation ⟨false, false, true, true, false, true, false, true, false⟩ = false := rfl

/- 原文
第十一条　禁止利用举报捏造或者故意歪曲事实、伪造证据诬告陷害他人。违者，视其情节轻重，给予纪律处分或者行政处罚；构成犯罪的，依法追究刑事责任。
举报人因对事实了解不全面而误告、错告或者举报失实的，不适用前款规定。
-/

/- 诬告陷害与因事实了解不全面造成的举报失实。利用举报实施所列行为以诬告陷害他人的，适用第一款；因对事实了解不全面造成误告、错告或举报失实的除外 -/
def firstParagraphApplies (falseAccusationToHarm fabricatedFacts knowinglyDistortedFacts
    forgedEvidence errorDueToIncompleteKnowledge : Bool) : Bool :=
  falseAccusationToHarm && (fabricatedFacts || knowinglyDistortedFacts || forgedEvidence) &&
    !errorDueToIncompleteKnowledge

theorem incompleteKnowledgeExcludesFirstParagraph (harm fabricated distorted forged : Bool) :
    firstParagraphApplies harm fabricated distorted forged true = false := by
  simp [firstParagraphApplies]

example : firstParagraphApplies true false false true false = true := rfl
example : firstParagraphApplies false true true true false = false := rfl
example : firstParagraphApplies true false false true true = false := rfl

end LocalLaw.«海南省».«本级».«海南省保护公民举报权利条例»
