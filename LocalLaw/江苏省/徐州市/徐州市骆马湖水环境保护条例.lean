import Std

/- 《徐州市骆马湖水环境保护条例》
徐州市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市骆马湖水环境保护条例»

/- 原文
第二条　本条例适用于本市骆马湖水环境保护区域内的水污染防治、水生态修复以及水环境监督管理等活动。
前款所称骆马湖水环境保护区域（以下简称骆马湖区域），包括骆马湖湖区（含水体、湖中岛、湖滩地、堤防及护堤地）以及邳州市、新沂市区域内入湖河流上溯十公里范围内汇水区，具体范围由市人民政府根据依法批准的水生态环境保护规划，结合工作实际划定并公布。
法律、法规对骆马湖水环境保护另有规定的，适用其规定。
-/

/- 骆马湖保护区域的划定与公布。市人民政府应当根据依法批准的水生态环境保护规划、结合工作实际，划定并公布保护区域的具体范围。 -/
def boundaryDesignationComplete
    (basedOnApprovedPlan reflectsActualConditions designated published : Bool) : Bool :=
  basedOnApprovedPlan && reflectsActualConditions && designated && published

theorem boundaryDesignationNeedsPublication (plan actual designated : Bool) :
    boundaryDesignationComplete plan actual designated false = false := by
  simp [boundaryDesignationComplete]

example : boundaryDesignationComplete true true true true = true := by decide
example : boundaryDesignationComplete true true true false = false := by decide

/- 原文
第二十八条　骆马湖区域新建、改建、扩建对生态环境有影响的建设项目，应当依法进行生态环境影响评价，并符合国家和省有关生态保护红线、生态环境准入清单、生态环境质量、水域岸线功能分区管控和资源利用的要求。
不符合生态环境准入清单的已经建成和在建项目，应当通过整改、搬迁等方式依法退出。
-/

/- 骆马湖区域内建设项目环评义务。区域内新建、改建、扩建且对生态环境有影响的建设项目，应依法进行生态环境影响评价。 -/
inductive ProjectChange where
  | newBuild | reconstruction | expansion | other

def requiresAssessment (inRegion hasImpact : Bool) (change : ProjectChange) : Bool :=
  inRegion && hasImpact &&
    (match change with
     | .newBuild | .reconstruction | .expansion => true
     | .other => false)

theorem expansionWithImpactRequiresAssessment :
    requiresAssessment true true .expansion = true := by decide

example : requiresAssessment true true .reconstruction = true := by decide
example : requiresAssessment true false .expansion = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市骆马湖水环境保护条例»
