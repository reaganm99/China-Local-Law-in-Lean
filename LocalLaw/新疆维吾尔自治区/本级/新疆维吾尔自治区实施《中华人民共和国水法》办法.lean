import Std

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2023-10-04，施行日 2023-10-04
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国水法》办法»

/- 原文
第十四条　引水、开采地下水、截（蓄）水、排水以及建设其他水资源开发利用项目，应当兼顾上下游、左右岸和有关各方的利益。
在不同行政区域之间的边界河流、跨界河流上建设水资源开发利用项目，未经有关各方协商一致，并报经其共同的上一级人民政府水行政主管部门或者有关流域管理机构批准，任何一方不得单方面建设水资源开发利用项目。
-/

/- 在行政区域间边界河流或跨界河流上单方面建设水资源开发利用项目。须有关各方协商一致，并获得共同上一级政府水行政主管部门或有关流域管理机构批准 -/
def CrossBoundaryPrerequisites (consensus commonSuperiorApproval basinApproval : Bool) : Bool :=
  consensus && (commonSuperiorApproval || basinApproval)

theorem crossBoundaryProjectRequiresConsensus (commonSuperiorApproval basinApproval : Bool) :
    CrossBoundaryPrerequisites false commonSuperiorApproval basinApproval = false := by
  rfl

example : CrossBoundaryPrerequisites true false true = true := by decide
example : CrossBoundaryPrerequisites true true false = true := by decide
example : CrossBoundaryPrerequisites true false false = false := by decide

/- 原文
第三十一条　用水单位和个人应当安装符合规定的计量设施，并保证计量设施正常运行。无计量设施或者设施运行不正常的，可按用水设施的最大设计能力计算用水量。
-/

/- 按用水设施最大设计能力计算用水量的条件。没有计量设施或者计量设施运行不正常时，可按最大设计能力计算用水量 -/
def MayUseDesignCapacity (installed operatingNormally : Bool) : Bool :=
  !installed || !operatingNormally

theorem installedButMalfunctioningAllowsDesignCapacity :
    MayUseDesignCapacity true false = true := by decide

example : MayUseDesignCapacity false false = true := by decide
example : MayUseDesignCapacity true true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国水法》办法»
