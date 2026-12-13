import Std

/- 《内蒙古自治区科学技术进步条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2026-09-19，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区科学技术进步条例»

/- 原文
第六十二条　自治区鼓励科学技术人员自由探索、勇于承担风险，营造鼓励创新、宽容失败的良好氛围。原始记录等能够证明承担探索性强、风险高的科学技术研究开发项目的科学技术人员已经履行了勤勉尽责义务仍不能完成该项目的，予以免责，并可以按照有关规定允许结题。承担该项目的组织和科学技术人员后续申请其他科学技术研究、成果转化项目以及职称评聘等方面不受影响。
-/

/- 探索性强、风险高的研究开发项目。原始记录等证明科技人员已勤勉尽责仍无法完成项目时，予以免责。 -/
def researchExemptionApplies (highlyExploratory highRisk evidenceShowsDiligenceAndNoncompletion :
    Bool) : Bool :=
  highlyExploratory && highRisk && evidenceShowsDiligenceAndNoncompletion

theorem researchExemptionRequiresEvidence (evidenceShowsDiligenceAndNoncompletion : Bool) :
    researchExemptionApplies true true evidenceShowsDiligenceAndNoncompletion =
      evidenceShowsDiligenceAndNoncompletion := rfl

example : researchExemptionApplies true true true = true := by decide
example : researchExemptionApplies true true false = false := by decide
example : researchExemptionApplies true false true = false := by decide

/- 原文
第六十三条　利用财政性资金设立的科学技术研究开发机构、高等学校和企业，在推进科技管理改革、开展科学技术研究开发、实施科技成果转化活动过程中，相关负责人锐意创新探索，出现决策失误、偏差，但已经尽到合理注意义务和监督管理职责，未牟取非法利益的，相关单位应当不作负面评价，免除其决策责任。
-/

/- 利用财政性资金设立的相关机构、高校和企业的负责人。在规定创新探索活动出现决策失误或偏差时，已尽合理注意、履行监督管理职责且未牟取非法利益的，适用免除决策责任及不作负面评价的规定。 -/
def decisionProtectionApplies (publiclyEstablished innovationDecisionError
    reasonableCare supervisionFulfilled soughtIllegalGain : Bool) : Bool :=
  publiclyEstablished && innovationDecisionError && reasonableCare &&
    supervisionFulfilled && !soughtIllegalGain

theorem illegalGainPrecludesDecisionProtection
    (publiclyEstablished innovationDecisionError reasonableCare supervisionFulfilled : Bool) :
    decisionProtectionApplies publiclyEstablished innovationDecisionError reasonableCare
      supervisionFulfilled true = false := by
  simp [decisionProtectionApplies]

example : decisionProtectionApplies true true true true false = true := by decide
example : decisionProtectionApplies true true true false false = false := by decide
example : decisionProtectionApplies true true true true true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区科学技术进步条例»
