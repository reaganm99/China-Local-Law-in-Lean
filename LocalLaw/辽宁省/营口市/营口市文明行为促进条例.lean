import Std

/- 《营口市文明行为促进条例》
营口市人民代表大会常务委员会 · 索引公布日 2023-08-10，施行日 2023-08-10
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
-/

namespace LocalLaw.«辽宁省».«营口市».«营口市文明行为促进条例»

/- 原文
第四十条　违反本条例规定实施不文明行为应当受到行政罚款处罚，违法行为人自愿参加与文明行为促进工作相关的社会服务的，有关行政主管部门可以安排其参加相应的社会服务；违法行为人参加并完成相应的社会服务，经有关行政主管部门认定的，应当依法从轻或者减轻处罚。
-/

/- 行政罚款案件中的社会服务与处罚裁量。本条例所罚不文明行为的行为人自愿参加相关服务时，主管部门可以安排。行为人完成相应服务并经主管部门认定时，应当依法从轻或者减轻处罚。 -/
def mayArrangeSocialService (fineApplies volunteersForRelevantService : Bool) : Prop :=
  fineApplies = true ∧ volunteersForRelevantService = true

def mustMitigateAfterService (fineApplies completed recognized : Bool) : Prop :=
  fineApplies = true ∧ completed = true ∧ recognized = true

theorem recognitionNeededForMitigationDuty (fineApplies completed recognized : Bool)
    (h : recognized = false) : ¬ mustMitigateAfterService fineApplies completed recognized := by
  intro duty
  have hr := duty.2.2
  simp [h] at hr

example : mustMitigateAfterService true true true := by
  unfold mustMitigateAfterService
  decide

example : ¬ mustMitigateAfterService true true false := by
  unfold mustMitigateAfterService
  decide

end LocalLaw.«辽宁省».«营口市».«营口市文明行为促进条例»
