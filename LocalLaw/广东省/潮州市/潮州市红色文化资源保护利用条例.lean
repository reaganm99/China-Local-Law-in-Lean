import Std

/- 《潮州市红色文化资源保护利用条例》
潮州市人民代表大会常务委员会 · 索引公布日 2021-12-16，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
-/

namespace LocalLaw.«广东省».«潮州市».«潮州市红色文化资源保护利用条例»

/- 原文
第三条　本条例所称红色文化资源是指新民主主义革命、社会主义革命和建设、改革开放以来，传播马克思主义和中国共产党团结带领人民进行革命活动所形成的具有纪念、教育意义或者史料价值的旧址、遗址、遗迹、建筑、纪念设施和可移动实物，以及新中国成立后兴建的与新民主主义革命、社会主义革命和建设、改革开放有关的纪念设施。包括：
（一）重要机构旧址、重要事件旧址、重要战役战斗遗址；
（二）重要领导人的故居、旧居、活动地、纪念设施及其遗物；
（三）革命烈士事迹发生地、烈士纪念设施或墓地，包括新中国成立后兴建的涉及新民主主义革命的各类纪念馆、陈列馆、纪念园、纪念碑、纪念亭、烈士陵园等纪念设施；
（四）反映革命历史、革命精神的重要文献资料和其他代表性可移动实物；
（五）法律法规规定需要保护利用的其他红色文化资源。
-/

/- 第一句历史形成类资源。历史形成类资源须具备规定历史渊源，并具有纪念、教育意义或史料价值之一。 -/
def historicResourceRequiresValueCheck (historicalOrigin coveredForm memorial educational historicalEvidence : Bool) : Bool :=
  historicalOrigin && coveredForm && (memorial || educational || historicalEvidence)

theorem HistoricResourceRequiresValue (historicalOrigin coveredForm memorial educational historicalEvidence : Bool)
    (h : historicResourceRequiresValueCheck historicalOrigin coveredForm memorial educational historicalEvidence = true) : (memorial = true ∨ educational = true) ∨ historicalEvidence = true := by
  simp [historicResourceRequiresValueCheck] at h
  exact h.2

example : historicResourceRequiresValueCheck true true false true false = true := rfl
example : historicResourceRequiresValueCheck true true false false false = false := rfl

/- 原文
第十二条　任何单位或者个人认为红色文化资源应当列入保护名录的，可以向红色文化资源所在地的县（区）人民政府文化主管部门或者党史工作部门提出申报建议，并提供相关依据。
-/

/- 申报建议。认为资源应当列名的单位或个人可向所在地县区文化主管部门或者党史工作部门提出建议，并提供依据。 -/
def listingProposalRequiresEvidenceCheck (supportsListing localCultureOffice localPartyHistoryOffice evidence : Bool) : Bool :=
  supportsListing && (localCultureOffice || localPartyHistoryOffice) && evidence

theorem ListingProposalRequiresEvidence (supportsListing localCultureOffice localPartyHistoryOffice evidence : Bool)
    (h : listingProposalRequiresEvidenceCheck supportsListing localCultureOffice localPartyHistoryOffice evidence = true) : evidence = true := by
  simp [listingProposalRequiresEvidenceCheck] at h
  exact h.2

example : listingProposalRequiresEvidenceCheck true false true true = true := rfl
example : listingProposalRequiresEvidenceCheck true true false false = false := rfl

/- 原文
第十七条　红色文化资源保护利用经费应当重点保障列入保护名录的项目，并主要用于以下支出：
（一）红色文化资源保护规划编制；
（二）红色文化资源调查、认定、档案管理；
（三）保护单位标志制作、设置；
（四）不可移动红色文化资源的修缮和抢救性保护；
（五）可移动红色文化资源的征集、收购、修复等；
（六）聘请红色文化资源保护管理人员；
（七）促进红色文化资源传承利用的项目申报；
（八）红色文化资源的理论和应用研究；
（九）对红色文化资源保护作出突出贡献的单位和个人的奖励；
（十）红色文化资源保护方面的其他支出。
保护利用经费实行专款专用，接受财政、审计监督。
-/

/- 经费专项使用和监督。保护利用经费实行专款专用，并接受财政和审计监督。 -/
def fundsRequireAuditCheck (earmarked fiscalOversight auditOversight : Bool) : Bool :=
  earmarked && fiscalOversight && auditOversight

theorem FundsRequireAudit (earmarked fiscalOversight auditOversight : Bool)
    (h : fundsRequireAuditCheck earmarked fiscalOversight auditOversight = true) : auditOversight = true := by
  simp [fundsRequireAuditCheck] at h
  exact h.2

example : fundsRequireAuditCheck true true true = true := rfl
example : fundsRequireAuditCheck true true false = false := rfl

/- 原文
第二十四条　红色文化资源应当按照产权情况确定保护责任人：
（一）红色文化资源为国有的，其使用人或者实际管理人为保护责任人；
（二）红色文化资源为非国有的，其所有权人为保护责任人。所有权人、使用人、实际管理人另有约定的，从其约定；
（三）红色文化资源的所有权人、使用人、实际管理人均不明确的，红色文化资源所在地的县（区）人民政府为保护责任人。
-/

/- 第三项政府兜底。所有权人、使用人、实际管理人均不明确时，资源所在地县区政府负责保护。 -/
def fallbackRequiresUnknownManagerCheck (ownerUnknown userUnknown managerUnknown : Bool) : Bool :=
  ownerUnknown && userUnknown && managerUnknown

theorem FallbackRequiresUnknownManager (ownerUnknown userUnknown managerUnknown : Bool)
    (h : fallbackRequiresUnknownManagerCheck ownerUnknown userUnknown managerUnknown = true) : managerUnknown = true := by
  simp [fallbackRequiresUnknownManagerCheck] at h
  exact h.2

example : fallbackRequiresUnknownManagerCheck true true true = true := rfl
example : fallbackRequiresUnknownManagerCheck true true false = false := rfl

end LocalLaw.«广东省».«潮州市».«潮州市红色文化资源保护利用条例»
