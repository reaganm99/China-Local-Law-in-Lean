import Std

/- 《大同市档案条例》
大同市人民代表大会常务委员会 · 索引公布日 2025-04-02，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
-/

namespace LocalLaw.«山西省».«大同市».«大同市档案条例»

/- 原文
第九条　机关、团体、企业事业单位和其他组织应当按照国家有关规定，编制本单位档案分类方案、文件材料归档范围和档案保管期限表，报送同级档案主管部门；内设机构或者工作职能发生重大变化的，应当及时修订档案分类方案、文件材料归档范围和档案保管期限表，重新报送同级档案主管部门。
-/

/- 档案方案修订和报送。内设机构或者工作职能发生重大变化时，应及时修订三项文件并重新报送同级档案主管部门。 -/
def reviseAndResubmit (majorInternalChange majorFunctionChange : Bool) : Bool :=
  majorInternalChange || majorFunctionChange

theorem majorFunctionChangeTriggersResubmission (majorInternalChange : Bool) :
    reviseAndResubmit majorInternalChange true = true := by
  simp [reviseAndResubmit]

example : reviseAndResubmit true false = true := by decide
example : reviseAndResubmit false false = false := by decide

/- 原文
第十条　机关、团体、企业事业单位和其他组织应当按照归档范围和档案保管期限，收集整理应当归档的文字、图表、声像、实物等材料，并按照国家有关规定定期向档案馆移交，不得拒绝归档或者据为己有，档案馆不得拒绝接收。
由于单位保管条件不符合要求或者存在其他原因可能导致不安全或者严重损毁的档案，经协商可以提前交档案馆保管。
-/

/- 档案提前交馆保管。单位保管条件不符合要求，或者其他原因可能导致档案不安全或严重损毁，经协商可以提前交馆保管。 -/
def earlyTransferAllowed (inadequateStorage otherSafetyRisk otherSevereDamageRisk
    consultationCompleted : Bool) : Bool :=
  (inadequateStorage || otherSafetyRisk || otherSevereDamageRisk) && consultationCompleted

theorem earlyTransferNeedsConsultation (inadequateStorage otherSafetyRisk
    otherSevereDamageRisk : Bool) :
    earlyTransferAllowed inadequateStorage otherSafetyRisk otherSevereDamageRisk false =
      false := by simp [earlyTransferAllowed]

example : earlyTransferAllowed false false true true = true := by decide
example : earlyTransferAllowed true false false false = false := by decide

/- 原文
第十九条　档案馆应当根据职责权限和馆藏档案实际，会同档案形成单位或者移交单位依法确定延期向社会开放的档案目录，并报同级档案主管部门审核。
-/

/- 延期开放目录程序。档案馆应依职责权限及馆藏实际，会同形成单位或移交单位依法确定目录，并报同级档案主管部门审核。 -/
def deferredCatalogProcedure (withinAuthority basedOnHoldings lawful
    withOriginator withTransferor submittedForPeerReview : Bool) : Bool :=
  withinAuthority && basedOnHoldings && lawful &&
    (withOriginator || withTransferor) && submittedForPeerReview

theorem deferredCatalogNeedsSubmission (withinAuthority basedOnHoldings lawful
    withOriginator withTransferor : Bool) :
    deferredCatalogProcedure withinAuthority basedOnHoldings lawful withOriginator
      withTransferor false = false := by simp [deferredCatalogProcedure]

example : deferredCatalogProcedure true true true false true true = true := by decide
example : deferredCatalogProcedure true true true true false false = false := by decide

/- 原文
第二十八条　鼓励、支持档案馆和机关、团体、企业事业单位以及其他组织开展传统载体档案数字化工作，保证档案数字化成果的质量。
实现传统载体档案数字化的，向档案馆移交传统载体档案时，应当同步移交档案数字化成果。
-/

/- 数字化成果同步移交。已实现传统载体档案数字化且正在向档案馆移交原传统载体档案时，应同步移交数字化成果。 -/
def simultaneousDigitalTransferRequired (digitized transferringOriginalToArchive : Bool) :
    Bool := digitized && transferringOriginalToArchive

theorem digitizationWithoutTransferDoesNotTrigger :
    simultaneousDigitalTransferRequired true false = false := by decide

example : simultaneousDigitalTransferRequired true true = true := by decide
example : simultaneousDigitalTransferRequired false true = false := by decide

end LocalLaw.«山西省».«大同市».«大同市档案条例»
