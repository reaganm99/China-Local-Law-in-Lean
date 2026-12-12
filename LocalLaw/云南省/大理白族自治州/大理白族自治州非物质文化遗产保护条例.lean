import Std

/- 《大理白族自治州非物质文化遗产保护条例》
大理白族自治州人民代表大会常务委员会 · 索引公布日 2020-12-25，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
-/

namespace LocalLaw.«云南省».«大理白族自治州».«大理白族自治州非物质文化遗产保护条例»

/- 原文
第十四条　因代表性项目保护责任单位保护不力或者片面追求经济利益，导致代表性项目及其所依存的文化场所和环境遭到严重破坏的，依法追究相关责任。
代表性项目因环境改变等客观原因而导致变异或者消亡的，保护责任单位应当向文化行政主管部门报告并及时采取合理保存措施。
-/

/- 第二款。代表性项目因客观原因变异或消亡时，保护责任单位须报告并及时采取合理保存措施。 -/
def preservationResponseDue (objectiveCause altered extinct : Bool) : Bool :=
  objectiveCause && (altered || extinct)

def preservationResponseMet (objectiveCause altered extinct reported timelyPreservation : Bool) : Bool :=
  !preservationResponseDue objectiveCause altered extinct || (reported && timelyPreservation)

theorem reportAloneInsufficient (altered : Bool) :
    preservationResponseMet true altered true true false = false := by
  cases altered <;> decide

example : preservationResponseMet true true false true true = true := by decide
example : preservationResponseMet true true false false true = false := by decide

/- 原文
第十七条　自治州、县（市）人民政府文化行政主管部门应当组织专家评审委员会对拟列入本级的代表性传承人进行评审，评审结果在征求有关部门意见后进行公示，公示期为20日。公示结果报本级人民政府批准、公布，并颁发标牌、证书。
-/

/- 评审结果公示。拟列入本级的代表性传承人由专家评审委员会评审，征求有关部门意见后公示20日。 -/
def reviewNoticeMet (committeeReviewed consultedBeforeNotice : Bool) (days : Nat) : Bool :=
  committeeReviewed && consultedBeforeNotice && decide (days = 20)

theorem twentyOneDaysFails (reviewed consulted : Bool) :
    reviewNoticeMet reviewed consulted 21 = false := by
  cases reviewed <;> cases consulted <;> decide

example : reviewNoticeMet true true 20 = true := by decide
example : reviewNoticeMet true false 20 = false := by decide

end LocalLaw.«云南省».«大理白族自治州».«大理白族自治州非物质文化遗产保护条例»
