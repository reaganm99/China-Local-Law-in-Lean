import Std

/- 《六安市饮用水水源环境保护条例》
六安市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-08-03
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6
-/

namespace LocalLaw.«安徽省».«六安市».«六安市饮用水水源环境保护条例»

/- 原文
第二十四条　建立饮用水水源环境保护巡查制度。
县级以上人民政府环境保护、水行政、住房和城乡建设、城市综合管理、交通运输（海事）、农业（畜牧、渔业）、公安等部门或者淠史杭灌区、大型水库管理机构应当按照各自职责对饮用水水源保护区进行巡查，发现影响饮用水水源安全的行为和现象，应当依法处理。
-/

/- 饮用水水源保护区内按职责巡查和依法处理义务。列明的部门或管理机构在各自职责范围内应当对饮用水水源保护区巡查；发现影响水源安全的行为和现象，应依法处理。 -/
def sourceProtectionPatrolCompliant
    (coveredActor withinDuties inProtectionZone discoveredIssue patrolled handledLawfully : Bool) : Prop :=
  (coveredActor = true ∧ withinDuties = true ∧ inProtectionZone = true) →
    patrolled = true ∧ (discoveredIssue = true → handledLawfully = true)

theorem detected_issue_requires_patrol_and_handling
    {coveredActor withinDuties inProtectionZone discoveredIssue patrolled handledLawfully : Bool}
    (h : sourceProtectionPatrolCompliant coveredActor withinDuties inProtectionZone
      discoveredIssue patrolled handledLawfully)
    (ha : coveredActor = true) (hd : withinDuties = true) (hz : inProtectionZone = true)
    (hi : discoveredIssue = true) :
    patrolled = true ∧ handledLawfully = true :=
  ⟨(h ⟨ha, hd, hz⟩).1, (h ⟨ha, hd, hz⟩).2 hi⟩

example : sourceProtectionPatrolCompliant true true true false true false := by
  unfold sourceProtectionPatrolCompliant
  decide

example : ¬ sourceProtectionPatrolCompliant true true true true true false := by
  unfold sourceProtectionPatrolCompliant
  decide

end LocalLaw.«安徽省».«六安市».«六安市饮用水水源环境保护条例»


/- 《六安市饮用水水源环境保护条例》
六安市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-08-03
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6
-/

namespace LocalLaw.«安徽省».«六安市».«六安市饮用水水源环境保护条例».Extra25

/- 原文
第二十五条　供水单位应当在饮用水水源一级保护区内设立监控设施，进行实时监控，并在取水口开展日常巡查，发现异常情况，应当采取有效措施并按照有关规定立即向环境保护、水行政、公安等部门报告。
-/

/- 节选：供水单位发现异常后的处置与报告。供水单位发现异常情况，应当采取有效措施，并按照有关规定立即向环境保护、水行政、公安等部门报告。 -/
def article25ResponseDuties
    (isWaterSupplier abnormalityDiscovered : Bool) : Bool × Bool :=
  let triggered := isWaterSupplier && abnormalityDiscovered
  (triggered, triggered)

def article25ListedReportRecipients : List String :=
  ["环境保护部门", "水行政部门", "公安部门"]

theorem supplierFindingAbnormalityOwesBothDuties :
    article25ResponseDuties true true = (true, true) := rfl

example : (article25ResponseDuties true true).2 = true := rfl
example : article25ResponseDuties true false = (false, false) := rfl
example : article25ResponseDuties false true = (false, false) := rfl

end LocalLaw.«安徽省».«六安市».«六安市饮用水水源环境保护条例».Extra25
