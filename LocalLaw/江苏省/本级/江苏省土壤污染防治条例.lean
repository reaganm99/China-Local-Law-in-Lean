import Std

/- 《江苏省土壤污染防治条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
-/

namespace LocalLaw.«江苏省».«本级».«江苏省土壤污染防治条例»

/- 原文
第四十七条　建设用地土壤污染状况调查报告、风险评估报告、风险管控或者修复效果评估报告报送评审前，土壤污染责任人或者土地使用权人已经采取论证会或者其他方式征求专家意见的，可以在报送评审时附具专家意见及修改说明。
-/

/- 建设用地报告评审附件。建设用地有关报告送审时，责任人或者土地使用权人在送审前征求专家意见的，可以附具专家意见及修改说明。 -/
def reviewAttachmentsAllowed
    (constructionLand eligibleReport submitted responsibleParty landUseRightHolder priorConsultation : Bool) : Bool :=
  constructionLand && eligibleReport && submitted &&
    (responsibleParty || landUseRightHolder) && priorConsultation

theorem reviewAttachmentsRequirePriorConsultation
    (responsibleParty landUseRightHolder priorConsultation : Bool) :
    reviewAttachmentsAllowed true true true responsibleParty landUseRightHolder priorConsultation = true ↔
      (responsibleParty = true ∨ landUseRightHolder = true) ∧ priorConsultation = true := by
  simp [reviewAttachmentsAllowed]

example : reviewAttachmentsAllowed true true true false true true = true := by decide
example : reviewAttachmentsAllowed true true true true false false = false := by decide

/- 原文
第五十六条　设立省土壤污染防治基金，主要用于下列领域的土壤污染防治：
（一）农用地土壤污染防治；
（二）土壤污染责任人或者土地使用权人无法认定的地块的土壤污染风险管控和修复；
（三）省人民政府规定的其他污染防治事项。
依照前款第二项规定实施风险管控和修复后，能够认定土地污染责任人或者土地使用权人的，县级以上地方人民政府应当向其追偿，并将追偿所得纳入土壤污染防治基金。
鼓励设区的市设立土壤污染防治基金。
-/

/- 第二款追偿及所得归集。依第一款第二项实施风险管控和修复后，可以认定责任人或者土地使用权人的，县级以上地方政府承担追偿义务，追偿所得应纳入基金。 -/
def localGovernmentRecoveryRequired
    (itemTwoWorkCompleted liablePartyIdentified landUseRightHolderIdentified : Bool) : Bool :=
  itemTwoWorkCompleted && (liablePartyIdentified || landUseRightHolderIdentified)

def recoveryProceedsGoToFund
    (itemTwoWorkCompleted liablePartyIdentified landUseRightHolderIdentified proceedsReceived : Bool) : Bool :=
  localGovernmentRecoveryRequired itemTwoWorkCompleted liablePartyIdentified landUseRightHolderIdentified &&
    proceedsReceived

theorem recoveryWhenEitherPartyIdentified (liablePartyIdentified landUseRightHolderIdentified : Bool) :
    recoveryProceedsGoToFund true liablePartyIdentified landUseRightHolderIdentified true = true ↔
      liablePartyIdentified = true ∨ landUseRightHolderIdentified = true := by
  simp [recoveryProceedsGoToFund, localGovernmentRecoveryRequired]

example : recoveryProceedsGoToFund true false true true = true := by decide
example : recoveryProceedsGoToFund false true false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省土壤污染防治条例»
