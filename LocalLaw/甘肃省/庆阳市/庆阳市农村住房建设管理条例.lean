import Std

/- 《庆阳市农村住房建设管理条例》
庆阳市人民代表大会常务委员会 · 索引公布日 2023-12-21，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
-/

namespace LocalLaw.«甘肃省».«庆阳市».«庆阳市农村住房建设管理条例»

/- 原文
第二十七条　农村村民经批准易地新建住房的，应当在新建住房核查验收后，一年内拆除原有住房及其构筑物或者其他附属设施，并将原宅基地退还本集体经济组织。
-/

/- 易地新建住房后的拆除与宅基地退还。获准易地新建住房的农村村民，应在新房核查验收后一年内完成拆除，并将原宅基地退还本集体经济组织。 -/
def relocationDutiesFulfilled
    (approvedRelocation completedInspection demolishedWithinYear returnedToCollective : Bool) : Bool :=
  approvedRelocation && completedInspection && demolishedWithinYear && returnedToCollective

theorem demolition_alone_does_not_satisfy_relocation_duties :
    relocationDutiesFulfilled true true true false = false := by decide

example : relocationDutiesFulfilled true true true true = true := by decide
example : relocationDutiesFulfilled true true false true = false := by decide

end LocalLaw.«甘肃省».«庆阳市».«庆阳市农村住房建设管理条例»
