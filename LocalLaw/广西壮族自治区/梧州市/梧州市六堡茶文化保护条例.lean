import Std

/- 《梧州市六堡茶文化保护条例》
梧州市人民代表大会常务委员会 · 索引公布日 2021-11-30，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
-/

namespace LocalLaw.«广西壮族自治区».«梧州市».«梧州市六堡茶文化保护条例»

/- 原文
第九条　苍梧县六堡镇为六堡茶文化核心保护区。
-/

/- 六堡茶文化核心保护区的行政区识别。核心保护区为苍梧县六堡镇。 -/
def isCoreProtectionArea (county town : String) : Bool :=
  county == "苍梧县" && town == "六堡镇"

theorem countyAndTownMustMatch : isCoreProtectionArea "其他县" "六堡镇" = false := by decide

example : isCoreProtectionArea "苍梧县" "六堡镇" = true := by decide
example : isCoreProtectionArea "苍梧县" "其他镇" = false := by decide

/- 原文
第二十条　"茶船古道"是六堡茶历史文化的独特载体。
市、苍梧县人民政府应当加强普查、收集、整理、保护"茶船古道"相关文化资源，依法组织评审、推荐"茶船古道"申报自然遗产、文化与自然双重遗产。
-/

/- 茶船古道文化资源保护及遗产申报的政府职责。市及苍梧县政府承担相关资源的普查、收集、整理和保护，并依法组织遗产申报评审、推荐。 -/
def hasTeaRouteResourceDuties (government : String) : Bool :=
  government == "梧州市人民政府" || government == "苍梧县人民政府"

theorem cangwuCountyHasResourceDuties : hasTeaRouteResourceDuties "苍梧县人民政府" = true := by decide

example : hasTeaRouteResourceDuties "梧州市人民政府" = true := by decide
example : hasTeaRouteResourceDuties "其他县人民政府" = false := by decide

/- 原文
第二十一条　市、苍梧县人民政府应当组织水行政、生态环境等主管部门加强对"茶船古道"河道、岸线和区域环境的综合整治，构建生态良好的滨河空间。
-/

/- 政府组织茶船古道环境综合整治的职责范围。市及苍梧县政府应组织有关部门加强对茶船古道河道、岸线和区域环境的综合整治。 -/
def hasTeaRouteRemediationDuty (government target : String) (teaRouteRelated : Bool) : Bool :=
  (government == "梧州市人民政府" || government == "苍梧县人民政府") &&
    teaRouteRelated && (target == "河道" || target == "岸线" || target == "区域环境")

theorem riverbankWithinRemediationScope : hasTeaRouteRemediationDuty "苍梧县人民政府" "岸线" true = true := by decide

example : hasTeaRouteRemediationDuty "梧州市人民政府" "河道" true = true := by decide
example : hasTeaRouteRemediationDuty "梧州市人民政府" "河道" false = false := by decide

end LocalLaw.«广西壮族自治区».«梧州市».«梧州市六堡茶文化保护条例»
