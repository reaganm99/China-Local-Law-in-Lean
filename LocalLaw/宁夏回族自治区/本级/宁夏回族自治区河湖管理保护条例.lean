import Std

/- 《宁夏回族自治区河湖管理保护条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2019-07-17，施行日 2019-09-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区河湖管理保护条例»

/- 原文
第十七条　自治区建立河湖生态评估制度。
自治区人民政府水行政主管部门会同相关主管部门依据国家有关规定，制定河湖生态评估办法，经自治区人民政府批准后实施。
河湖生态评估结果应当作为河湖生态修复和保护的依据。
-/

/- 生态评估办法的实施及结果使用。水行政主管部门会同相关主管部门制定办法，并经自治区政府批准后实施。评估结果应作为生态修复和保护依据。 -/
def ecologicalAssessmentProcedure
    (jointlyDrafted followsNationalRules approved resultsUsed : Bool) : Bool :=
  jointlyDrafted && followsNationalRules && approved && resultsUsed

theorem ecologicalAssessmentProcedureRequiresApproval (drafted follows approved used : Bool)
    (h : ecologicalAssessmentProcedure drafted follows approved used = true) :
    approved = true := by
  cases approved <;> simp_all [ecologicalAssessmentProcedure]

example : ecologicalAssessmentProcedure true true true true = true := by decide
example : ecologicalAssessmentProcedure true true false true = false := by decide

/- 原文
第二十条　各级人民政府应当建立河湖日常监督管理巡查制度，对河湖实行动态监管。
河湖跨行政区域的，应当明确日常监督管理巡查的界线，确保河湖相邻水域的管理保护相互衔接。
-/

/- 跨行政区域河湖的日常巡查。各级政府建立日常巡查制度并动态监管。河湖跨行政区域时，还须明确巡查界线并衔接相邻水域管理保护。 -/
def dailyPatrolArrangement
    (crossesBoundary routinePatrol dynamicOversight boundariesDefined coordinated : Bool) : Bool :=
  routinePatrol && dynamicOversight &&
    (!crossesBoundary || (boundariesDefined && coordinated))

theorem crossBoundaryPatrolRequiresCoordination (patrol oversight boundary coordinated : Bool)
    (h : dailyPatrolArrangement true patrol oversight boundary coordinated = true) :
    boundary = true ∧ coordinated = true := by
  simp [dailyPatrolArrangement] at h
  exact h.2

example : dailyPatrolArrangement false true true false false = true := by decide
example : dailyPatrolArrangement true true true true false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区河湖管理保护条例»
