import Std

/- 《山西省劳动合同条例》
山西省人民代表大会常务委员会 · 索引公布日 2009-02-24，施行日 2010-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
-/

namespace LocalLaw.«山西省».«本级».«山西省劳动合同条例»

/- 原文
第七条　用人单位有权了解劳动者与劳动合同直接相关的健康状况、工作经历、知识技能等基本情况，核对劳动者的居民身份证或者其他有效证件，劳动者应当如实说明或者提供。
用人单位应当对劳动者的个人信息予以保密，除依法公开的内容外，未经劳动者本人同意，不得公开其个人信息。
-/

/- 劳动者个人信息公开。用人单位原则上应当保密，依法公开或劳动者本人同意的内容不受本条未经同意不得公开的限制。 -/
def disclosureBarred (lawfulDisclosure workerConsents : Bool) : Prop :=
  lawfulDisclosure = false ∧ workerConsents = false

theorem disclosureBarredWithoutEitherGround {lawful consent : Bool}
    (noLawfulDisclosure : lawful = false) (noConsent : consent = false) :
    disclosureBarred lawful consent :=
  ⟨noLawfulDisclosure, noConsent⟩

example : disclosureBarred false false := by
  unfold disclosureBarred
  decide

example : ¬ disclosureBarred true false := by
  unfold disclosureBarred
  decide

example : ¬ disclosureBarred false true := by
  unfold disclosureBarred
  decide

/- 原文
第二十四条　协商中止履行劳动合同的，双方应当书面约定劳动合同恢复履行的期限或者条件。
中止履行劳动合同的期间，不计入劳动者在用人单位的工作年限。
中止履行劳动合同的情形消失，除劳动合同已经无法履行外，劳动合同应当恢复履行。
-/

/- 劳动合同中止后的恢复。劳动合同中止履行情形消失且合同仍可履行时，应当恢复履行。 -/
def requiresResumedPerformance (groundsEnded performancePossible : Bool) : Prop :=
  groundsEnded = true ∧ performancePossible = true

theorem noResumptionDutyWhenPerformanceImpossible (groundsEnded : Bool) :
    ¬ requiresResumedPerformance groundsEnded false := by
  intro required
  have possible : false = true := required.2
  cases possible

example : requiresResumedPerformance true true := by
  unfold requiresResumedPerformance
  decide

example : ¬ requiresResumedPerformance false true := by
  unfold requiresResumedPerformance
  decide

end LocalLaw.«山西省».«本级».«山西省劳动合同条例»
