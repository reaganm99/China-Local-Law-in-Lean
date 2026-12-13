import Std

/- 《吕梁市城市道路挖掘管理条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2020-12-01，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb44c75012c0
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市城市道路挖掘管理条例»

/- 原文
第八条　因工程建设需要挖掘城市道路的单位，应当在每年年底前向市政管理部门申报下一年度挖掘工程计划，市政管理部门根据申报制定城市道路年度建设计划，严格控制重复开挖，同一路段上的不同挖掘工程安排在同一时段内进行，特殊路段挖掘采取非开挖技术。
-/

/- 城市道路挖掘工程年度计划。同一路段的不同挖掘工程应安排在同一时段进行。 -/
def requiresCoordinatedScheduling (sameSegment distinctProjects : Bool) : Bool :=
  sameSegment && distinctProjects

theorem coordination_requires_same_segment_and_distinct_projects
    (sameSegment distinctProjects : Bool) :
    requiresCoordinatedScheduling sameSegment distinctProjects = true ↔
      sameSegment = true ∧ distinctProjects = true := by
  cases sameSegment <;> cases distinctProjects <;> decide

example : requiresCoordinatedScheduling true true = true := by decide
example : requiresCoordinatedScheduling false true = false := by decide
example : requiresCoordinatedScheduling true false = false := by decide

/- 原文
第十三条　城市道路下敷设的管线发生故障需要紧急抢修的，管线单位可以先行挖掘抢修，同时通知市政管理部门和公安交通管理部门，并在二十四小时内按照规定补办手续。
-/

/- 城市道路地下管线紧急抢修后的补办手续。对本条适用的抢修，补办手续的时限为二十四小时内。经过时间使用非负整数小时。 -/
def meetsFilingDeadline (elapsedHours : Nat) : Prop :=
  elapsedHours ≤ 24

theorem filing_deadline_includes_twenty_four_hours (elapsedHours : Nat)
    (hoursAtMostDeadline : elapsedHours ≤ 24) : meetsFilingDeadline elapsedHours :=
  hoursAtMostDeadline

theorem filing_after_deadline_fails (elapsedHours : Nat) (late : 24 < elapsedHours) :
    ¬ meetsFilingDeadline elapsedHours := by
  exact Nat.not_le_of_gt late

example : meetsFilingDeadline 24 := by unfold meetsFilingDeadline; decide
example : ¬ meetsFilingDeadline 25 := by unfold meetsFilingDeadline; decide

end LocalLaw.«山西省».«吕梁市».«吕梁市城市道路挖掘管理条例»
