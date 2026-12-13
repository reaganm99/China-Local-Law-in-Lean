import Std

/- 《曲靖市乡村清洁条例》
曲靖市人民代表大会常务委员会 · 索引公布日 2022-12-01，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856243182e7bae
-/

namespace LocalLaw.«云南省».«曲靖市».«曲靖市乡村清洁条例»

/- 原文
第三条　乡村清洁遵循政府主导、部门协同、村（居）民自治、社会参与、多元投入、因地制宜、统筹推进的原则。
-/

/- 乡村清洁基本原则。适用政府主导、部门协同、村居民自治、社会参与、多元投入、因地制宜和统筹推进原则 -/
def villageCleaningPrinciples (leadership coordination selfGovernance participation diverseFunding localAdaptation overallPlanning : Bool) : Bool :=
  leadership && coordination && selfGovernance && participation && diverseFunding && localAdaptation && overallPlanning

theorem villageCleaningPrinciplesRule (localAdaptation : Bool) : villageCleaningPrinciples true true true true true localAdaptation true = localAdaptation := by
  simp [villageCleaningPrinciples, *]

example : villageCleaningPrinciples true true true true true true true = true := by decide
example : villageCleaningPrinciples true true true true true false true = false := by decide

/- 原文
第九条　村（居）民委员会、村（居）民小组负责本区域内乡村清洁工作，通过村规民约（居民公约），引导形成节约适度、绿色低碳、文明健康的生产生活方式。
村（居）民委员会、村（居）民小组可以通过"一事一议"等方式，确定保洁方式和保洁人员的聘用、清洁费用收取等事项，将集体经济部分收益用于补助乡村清洁管理工作经费。
-/

/- 村居民组织的清洁管理。委员会和小组负责本区域清洁，通过村规民约引导生产生活，并可经一事一议等方式确定保洁和收费事项 -/
def localCleaningManagement (localResponsibility guidanceThroughCompact decidesCleaningArrangements permittedDecisionProcess : Bool) : Bool :=
  localResponsibility && guidanceThroughCompact && (!decidesCleaningArrangements || permittedDecisionProcess)

theorem localCleaningManagementRule (permittedDecisionProcess : Bool) : localCleaningManagement true true true permittedDecisionProcess = permittedDecisionProcess := by
  simp [localCleaningManagement, *]

example : localCleaningManagement true true false false = true := by decide
example : localCleaningManagement true true true false = false := by decide

end LocalLaw.«云南省».«曲靖市».«曲靖市乡村清洁条例»
