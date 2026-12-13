import Std

/- 《眉山市城乡规划条例》
眉山市人民代表大会常务委员会 · 索引公布日 2016-12-15，施行日 2017-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
-/

namespace LocalLaw.«四川省».«眉山市».«眉山市城乡规划条例»

/- 原文
第六十三条　建设项目未按照依法批准的设计方案实施绿地建设的，市、县人民政府城乡规划主管部门责令限期改正，经改正符合要求的，市、县人民政府城乡规划主管部门方可办理建设工程规划核实合格证。
-/

/- 偏离依法批准设计方案的绿地建设。城乡规划主管部门责令限期改正，办理规划核实合格证须以改正符合要求为前提 -/
def greenSpacePlanningResponse (followedApprovedPlan correctedToStandard : Bool) : Bool × Bool :=
  (!followedApprovedPlan, followedApprovedPlan || correctedToStandard)

theorem noncompliantGreenSpaceBlocksCertificate :
    greenSpacePlanningResponse false false = (true, false) := by decide

example : greenSpacePlanningResponse false true = (true, true) := by decide
example : greenSpacePlanningResponse true false = (false, true) := by decide

/- 原文
第六十七条　市、县（区）人民政府公安机关应当按照法定职责，及时制止查处以暴力、威胁或者其他方式阻碍城乡规划行政执法的违法行为。
-/

/- 城乡规划行政执法受阻时的职责主体。市、县（区）人民政府公安机关对违法阻碍城乡规划行政执法的行为，在法定职责范围内承担及时处置职责 -/
def planningObstructionPoliceDuty
    (withinStatutoryDuty unlawful obstructsPlanningEnforcement : Bool) : Bool :=
  withinStatutoryDuty && unlawful && obstructsPlanningEnforcement

theorem planningEnforcementObstructionRequiresStatutoryDuty
    (unlawful obstructsPlanningEnforcement : Bool) :
    planningObstructionPoliceDuty false unlawful obstructsPlanningEnforcement = false := by
  simp [planningObstructionPoliceDuty]

example : planningObstructionPoliceDuty true true true = true := by decide
example : planningObstructionPoliceDuty true false true = false := by decide

end LocalLaw.«四川省».«眉山市».«眉山市城乡规划条例»
