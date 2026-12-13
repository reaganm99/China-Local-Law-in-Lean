import Std

/- 《乌海市海勃湾生态涵养区保护条例》
乌海市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95
-/

namespace LocalLaw.«内蒙古自治区».«乌海市».«乌海市海勃湾生态涵养区保护条例»

/- 原文
第九条　编制海勃湾生态涵养区保护规划、建设控制规划以及专项规划，应当准确把握海勃湾生态涵养区在全市经济发展和城市布局中的功能定位以及在周边地区的生态定位、产业定位和服务定位。
对允许发展的产业和项目、公共基础设施和公益项目、农区居民和涉农企业生产生活用地范围应当予以明确。
-/

/- 保护规划、建设控制规划及专项规划的编制。将全市功能定位、周边各项定位及三类事项的明确性作为内容条件 -/
def planningContent (cityRole ecologyRole industryRole serviceRole permittedProjects publicProjects ruralLandScope : Bool) : Bool :=
  cityRole && ecologyRole && industryRole && serviceRole && permittedProjects && publicProjects && ruralLandScope

theorem planningRequiresLandScope (cityRole ecologyRole industryRole serviceRole permittedProjects publicProjects : Bool) :
    planningContent cityRole ecologyRole industryRole serviceRole permittedProjects publicProjects false = false := by
  simp [planningContent]

example : planningContent true true true true true true true = true := by decide
example : planningContent true true true true true true false = false := by decide

/- 原文
第三十条　违反本条例规定的行为，《中华人民共和国生态环境法典》、《中华人民共和国黄河保护法》和有关法律、法规，已经作出具体处罚规定的，从其规定。
-/

/- 已有具体处罚规定的衔接。对违反本条例的行为，当列明法典、法律或者其他有关法律法规已有具体处罚规定时，从其规定 -/
def followSpecificPenalty (violation ecologicalCode yellowRiverLaw otherLawOrRegulation : Bool) : Bool :=
  violation && (ecologicalCode || yellowRiverLaw || otherLawOrRegulation)

theorem otherSpecificPenaltyApplies (ecologicalCode yellowRiverLaw : Bool) :
    followSpecificPenalty true ecologicalCode yellowRiverLaw true = true := by
  simp [followSpecificPenalty]

example : followSpecificPenalty true false false true = true := by decide
example : followSpecificPenalty true false false false = false := by decide

end LocalLaw.«内蒙古自治区».«乌海市».«乌海市海勃湾生态涵养区保护条例»
