import Std

/- 《梅州市优化要素配置促进创新创业条例》
梅州市人民代表大会常务委员会 · 索引公布日 2026-02-06，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
-/

namespace LocalLaw.«广东省».«梅州市».«梅州市优化要素配置促进创新创业条例»

/- 原文
第三十五条　镇人民政府、农村集体经济组织结合本地实际，主导设立强镇富村公司，吸纳农民专业合作社、家庭农场、乡村创客、青年创客等创新创业主体参股经营。
-/

/- 强镇富村公司的设立和参股经营。镇人民政府、农村集体经济组织结合本地实际主导设立公司，并吸纳创新创业主体参股经营。条文列举农民专业合作社、家庭农场、乡村创客和青年创客，另保留其他创新创业主体。 -/
inductive Participant35 where
  | farmerCooperative
  | familyFarm
  | ruralMaker
  | youngMaker
  | other

def eligibleParticipant35 (participant : Participant35)
    (otherInnovationEntrepreneurshipSubject : Bool) : Bool :=
  match participant with
  | .farmerCooperative | .familyFarm | .ruralMaker | .youngMaker => true
  | .other => otherInnovationEntrepreneurshipSubject

def followsArticle35 (townGovernmentAndCollectiveLead : Bool)
    (reflectsLocalConditions admitsForShareholdingAndOperation : Bool)
    (participant : Participant35) (otherInnovationEntrepreneurshipSubject : Bool) : Bool :=
  townGovernmentAndCollectiveLead && reflectsLocalConditions &&
    admitsForShareholdingAndOperation &&
    eligibleParticipant35 participant otherInnovationEntrepreneurshipSubject

theorem listedParticipantMeetsArticle35 (participant : Participant35) (otherSubject : Bool)
    (h : participant ≠ .other) : followsArticle35 true true true participant otherSubject = true := by
  cases participant <;> simp_all [followsArticle35, eligibleParticipant35]

example : followsArticle35 true true true .familyFarm false = true := by decide
example : followsArticle35 true true true .other true = true := by decide
example : followsArticle35 true true true .other false = false := by decide
example : followsArticle35 true true false .youngMaker false = false := by decide

end LocalLaw.«广东省».«梅州市».«梅州市优化要素配置促进创新创业条例»
