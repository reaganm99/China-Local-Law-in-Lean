import Std

/- 《内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2026-03-26，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad894f881cb5
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法»

/- 原文
第八条　各级人民政府应当深化落实建设国家重要农畜产品生产基地战略定位和使命任务，立足当地资源禀赋和环境承载能力，大力发展县域经济，优化农牧业生产力布局，因地制宜建设优势特色产业链、产业集群、现代农牧业产业园和农牧业产业强镇等项目，培育龙头企业和农畜产品加工园区，促进农村牧区一二三产业融合发展，统筹发展科技农牧业、绿色农牧业、质量农牧业、品牌农牧业，推进农牧业产业化进程。
-/

/- 各级人民政府推进县域经济与农牧业产业化。规划同时考虑当地资源禀赋和环境承载能力 -/
def planningBasisComplete (localResources environmentalCapacity : Bool) : Bool :=
  localResources && environmentalCapacity

theorem capacityRequired (localResources : Bool) :
    planningBasisComplete localResources false = false := by
  cases localResources <;> rfl

example : planningBasisComplete true true = true := rfl
example : planningBasisComplete true false = false := rfl

/- 原文
第五十六条　自治区实行乡村振兴战略实施目标责任制和考核评价制度，建立完善考核评价指标体系，上级人民政府应当对下级人民政府实施乡村振兴战略的目标完成情况等进行考核，考核结果作为各级人民政府及其负责人综合考核评价的重要内容。
-/

/- 对下级人民政府实施乡村振兴战略的考核。上级人民政府开展考核，结果纳入政府及负责人综合考核评价 -/
def assessmentComplete (isSuperior assesses includesGovernment includesLeader : Bool) : Bool :=
  !isSuperior || (assesses && includesGovernment && includesLeader)

theorem bothEvaluationsRequired (assesses includesGovernment includesLeader : Bool)
    (h : assessmentComplete true assesses includesGovernment includesLeader = true) :
    includesGovernment = true ∧ includesLeader = true := by
  cases assesses <;> cases includesGovernment <;> cases includesLeader <;> simp_all [assessmentComplete]

example : assessmentComplete true true true true = true := rfl
example : assessmentComplete true true true false = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法»
