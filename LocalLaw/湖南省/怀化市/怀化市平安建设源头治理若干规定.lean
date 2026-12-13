import Std

/- 《怀化市平安建设源头治理若干规定》
怀化市人民代表大会常务委员会 · 索引公布日 2024-08-29，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ee7359547570
-/

namespace LocalLaw.«湖南省».«怀化市».«怀化市平安建设源头治理若干规定»

/- 原文
第六条　市、县（市、区）平安建设管理机构应当加强社会治理信息系统建设、运用和管理，高效汇集矛盾纠纷各类相关数据信息，实现分级分类处置，推动线上线下有机联动，提升风险研判、矛盾化解、治安防控的信息化水平。
-/

/- 市、县（市、区）平安建设管理机构的社会治理信息系统工作。机构应建设、运用和管理信息系统，汇集矛盾纠纷相关数据，实行分级分类处置，并推动线上线下联动。 -/
def disputeInformationWorkflow
    (systemBuilt systemUsed systemManaged dataCollected
      handledByTier handledByCategory channelsCoordinated : Bool) : Bool :=
  systemBuilt && systemUsed && systemManaged && dataCollected &&
    handledByTier && handledByCategory && channelsCoordinated

theorem classificationRequiredForDisputeWorkflow
    (built used managed collected tiered coordinated : Bool) :
    disputeInformationWorkflow built used managed collected tiered false coordinated = false := by
  simp [disputeInformationWorkflow]

example : disputeInformationWorkflow true true true true true true true = true := by decide
example : disputeInformationWorkflow true true true true false true true = false := by decide

end LocalLaw.«湖南省».«怀化市».«怀化市平安建设源头治理若干规定»
