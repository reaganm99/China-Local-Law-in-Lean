import Std

/- 《包头市实施《内蒙古自治区文明行为促进条例》办法》
包头市人民代表大会常务委员会 · 索引公布日 2025-04-09，施行日 2025-06-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市实施《内蒙古自治区文明行为促进条例》办法»

/- 原文
第三条　文明行为促进工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持法治与德治相结合、政府主导与社会共治相结合、自律与他律相结合、倡导与规制相结合、激励与惩戒相结合的原则，构建党委统一领导、政府组织实施、部门各负其责、公众共同参与、社会协同推进的工作机制。
-/

/- 文明行为促进工作的配对原则。条文要求同时落实政府主导与社会共治、自律与他律两组配对原则。 -/
def followsSelectedPairedPrinciples
    (governmentDirection sharedGovernance selfDiscipline externalDiscipline : Bool) : Bool :=
  (governmentDirection && sharedGovernance) && (selfDiscipline && externalDiscipline)

theorem pairedPrinciplesRequireBothSides :
    followsSelectedPairedPrinciples true false true false = false := by decide

example : followsSelectedPairedPrinciples true true true true = true := by decide
example : followsSelectedPairedPrinciples true true true false = false := by decide

/- 原文
第二十四条　各生产经营单位在开展生产经营活动过程中存在严重不文明行为，或者在大型活动中因发生不文明行为造成严重不良影响的，给予通报，有关行政主管部门可以联合市精神文明建设办公室共同约谈该单位或者大型活动的主办、承办单位和相关负责人。
-/

/- 生产经营活动及大型活动通报。严重不文明经营行为或者大型活动中不文明行为造成严重不良影响的，应给予通报。 -/
def requiresPublicNotification
    (seriousBusinessConduct largeEvent uncivilConduct seriousResultFromConduct : Bool) : Bool :=
  seriousBusinessConduct || (largeEvent && uncivilConduct && seriousResultFromConduct)

theorem largeEventNeedsBothConditions :
    requiresPublicNotification false true true false = false ∧
    requiresPublicNotification false true true true = true := by decide

example : requiresPublicNotification true false false false = true := by decide
example : requiresPublicNotification false false true true = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市实施《内蒙古自治区文明行为促进条例》办法»
