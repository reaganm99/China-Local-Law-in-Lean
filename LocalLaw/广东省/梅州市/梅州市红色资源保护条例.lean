import Std

/- 《梅州市红色资源保护条例》
梅州市人民代表大会常务委员会 · 索引公布日 2020-12-04，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
-/

namespace LocalLaw.«广东省».«梅州市».«梅州市红色资源保护条例»

/- 原文
第十二条　任何单位或者个人认为有价值的红色资源应当列入保护名录的，可以向所在地的县级人民政府文化主管部门或者党史研究机构提出申报建议，并提供相关依据。
-/

/- 保护名录申报建议。认为应当列入保护名录并提供依据的单位或个人，可向所在地县级文化主管部门或党史研究机构提出建议。 -/
def nominationSuggestion (shouldList evidence localCultureDepartment localPartyHistoryOffice : Bool) : Bool :=
  shouldList && evidence && (localCultureDepartment || localPartyHistoryOffice)

theorem nominationSuggestionRule (listed culture history : Bool) : nominationSuggestion listed false culture history = false := by
  simp [nominationSuggestion]

example : nominationSuggestion true true false true = true := by decide
example : nominationSuggestion true false true false = false := by decide

/- 原文
第十八条　红色资源保护资金应当重点保障列入保护名录的红色资源的保护利用，并主要用于以下支出：
（一）红色资源保护规划编制；
（二）红色资源调查、认定、档案管理；
（三）保护单位标志制作、设置；
（四）不可移动红色资源的修缮、保养和抢救性保护；
（五）可移动红色资源的征集、收购、修复等；
（六）聘请红色资源保护管理人员；
（七）促进红色资源传承利用的项目申报；
（八）红色资源的理论和应用研究；
（九）对红色资源保护作出突出贡献的单位和个人的奖励；
（十）红色资源保护方面的其他支出。
保护资金实行专款专用，分账核算，接受财政、审计监督。
-/

/- 第二款资金管理。保护资金须专款专用、分账核算并接受财政和审计监督。 -/
def fundManagement (earmarked separateAccounts financeOversight auditOversight : Bool) : Bool :=
  earmarked && separateAccounts && financeOversight && auditOversight

theorem fundManagementRule (earmarked separateAccounts audit : Bool) : fundManagement earmarked separateAccounts false audit = false := by
  simp [fundManagement]

example : fundManagement true true true true = true := by decide
example : fundManagement true true false true = false := by decide

/- 原文
第二十二条　市、县级人民政府可以根据不可移动红色资源保护的实际需要，对保护范围内与不可移动红色资源历史风貌不相协调的建筑物、构筑物等依法进行改造，涉及非国有的不可移动红色资源应当征得所有权人的同意，并依照相关规定给予公平、合理的补偿。对不可移动红色资源保护范围内的违法建筑物、构筑物以及其他违法设施依法予以拆除。
-/

/- 非国有资源保护范围内的改造。依法改造风貌不协调的建筑物构筑物，涉及非国有不可移动红色资源的，还须取得所有权人同意并按规定给予公平合理补偿。 -/
def adaptationRequirements (protectionNeed inZone incompatible lawful nonStateResource consent fairCompensation : Bool) : Bool :=
  protectionNeed && inZone && incompatible && lawful && (!nonStateResource || (consent && fairCompensation))

theorem adaptationRequirementsRule (need zone incompatible lawful compensation : Bool) : adaptationRequirements need zone incompatible lawful true false compensation = false := by
  simp [adaptationRequirements]

example : adaptationRequirements true true true true true true true = true := by decide
example : adaptationRequirements true true true true true false true = false := by decide

/- 原文
第二十五条　红色资源按照下列规定确定保护责任人：
（一）红色资源为国有的，其使用人或者实际管理人为保护责任人；
（二）红色资源为非国有的，其所有权人为保护责任人，所有权人、使用人、实际管理人另有约定的，从其约定；
（三）所有权人、使用人、实际管理人都不明确的，红色资源所在地的镇人民政府或者街道办事处为保护责任人。
-/

/- 第三项属地兜底责任。所有权人、使用人和实际管理人均不明确时，由所在地镇政府或街道办担任保护责任人。 -/
def localProtectionFallback (ownerKnown userKnown managerKnown : Bool) : Bool :=
  !ownerKnown && !userKnown && !managerKnown

theorem localProtectionFallbackRule (owner manager : Bool) : localProtectionFallback owner true manager = false := by
  simp [localProtectionFallback]

example : localProtectionFallback false false false = true := by decide
example : localProtectionFallback false true false = false := by decide

end LocalLaw.«广东省».«梅州市».«梅州市红色资源保护条例»
