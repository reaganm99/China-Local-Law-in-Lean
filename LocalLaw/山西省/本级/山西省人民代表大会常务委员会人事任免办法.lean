import Std

/- 《山西省人民代表大会常务委员会人事任免办法》
山西省人民代表大会常务委员会 · 索引公布日 2023-05-26，施行日 2023-05-26
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
-/

namespace LocalLaw.«山西省».«本级».«山西省人民代表大会常务委员会人事任免办法»

/- 原文
第十一条　提请常务委员会决定任命、任命、批准任命的地方国家机关工作人员，如果两次提名未获通过，不得再提名其为同一职务的人选。
-/

/- 再次提名限制。两次或以上未获通过时限制同一职务的再次提名。 -/
def renominationBlocked (failed : Nat) (sameOffice : Bool) : Bool :=
  sameOffice && decide (2 ≤ failed)

theorem sameOfficeBlockedAfterTwo (failed : Nat) (h : 2 ≤ failed) :
    renominationBlocked failed true = true := by simp [renominationBlocked, h]

example : renominationBlocked 2 true = true := by decide
example : renominationBlocked 1 true = false := by decide
example : renominationBlocked 2 false = false := by decide

/- 原文
第十二条　提请常务委员会任免地方国家机关工作人员，提请机关应当在常务委员会会议召开十日前将人事任免案报送常务委员会。
提请常务委员会会议审议的人事任免案，应当附有拟任免人员的工作简历、任免理由等书面材料；属于合并、增设机构或者机构名称改变的，还应当附有有关机关的批准或者决定文件；提请批准任免的，应当附选举结果报告、接受辞职和罢免的决定及表决结果报告。
-/

/- 报送时限和材料。核验十日前报送、简历、任免理由及其余书面材料，并在相应情形核验机构文件或批准任免所需报告材料。 -/
def submissionReady (leadDays : Nat)
    (resume reasons otherMaterials institutionChanged institutionDocument
      approvalRequested approvalMaterials : Bool) : Bool :=
  decide (10 ≤ leadDays) && resume && reasons && otherMaterials &&
    (!institutionChanged || institutionDocument) && (!approvalRequested || approvalMaterials)

theorem missingInstitutionDocumentFails (days : Nat) (a b c d e : Bool) :
    submissionReady days a b c true false d e = false := by simp [submissionReady]

example : submissionReady 10 true true true true true true true = true := by decide
example : submissionReady 9 true true true true true true true = false := by decide
example : submissionReady 10 true true true false false true false = false := by decide

/- 原文
第二十六条　常务委员会决定任命、任命、批准任命的地方国家机关工作人员，因工作变动或者不符合有关法律规定情形的，应当由常务委员会免职后，再行办理离职或者退休手续；在任职期间去世的，原提请任命的机关应当及时报常务委员会备案。
-/

/- 离职退休顺序和在任去世备案。对规定范围内的工作人员，因工作变动或不符合法律规定情形时要求先免职再办手续，在任去世时要求原提请机关及时备案。 -/
def departureOrderSatisfied (workChange legallyIneligible removedFirst : Bool) : Bool :=
  (!(workChange || legallyIneligible)) || removedFirst

def deathFilingSatisfied (diedInOffice originalAgencyTimelyFiled : Bool) : Bool :=
  !diedInOffice || originalAgencyTimelyFiled

theorem workChangeWithoutRemovalFails (legallyIneligible : Bool) :
    departureOrderSatisfied true legallyIneligible false = false := by
  simp [departureOrderSatisfied]

example : departureOrderSatisfied false true true = true := by decide
example : departureOrderSatisfied false true false = false := by decide
example : deathFilingSatisfied true false = false := by decide
example : deathFilingSatisfied true true = true := by decide

end LocalLaw.«山西省».«本级».«山西省人民代表大会常务委员会人事任免办法»
