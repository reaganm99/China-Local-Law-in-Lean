import Std

/- 《广西壮族自治区漓江流域生态环境保护条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2011-11-24
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区漓江流域生态环境保护条例»

/- 原文
第三十六条　合理规划漓江沿岸餐饮项目布局，在当地人民政府划定的重点保护河段河堤、河滩、洲岛禁止经营餐饮、自助烧烤和野炊。
-/

/- 重点保护河段内的活动管理。同时满足政府已划定重点保护河段、地点属于河堤河滩或洲岛、活动属于经营餐饮自助烧烤或野炊时，触发本条禁止规定。 -/
inductive RiverSite where
  | embankment | beach | island | other
  deriving DecidableEq

inductive RiverActivity where
  | catering | barbecue | outdoorCooking | other
  deriving DecidableEq

def prohibitedRiverActivity (designated : Bool) (site : RiverSite)
    (activity : RiverActivity) : Bool :=
  designated && !(decide (site = .other)) && !(decide (activity = .other))

theorem barbecueOnDesignatedIslandProhibited :
    prohibitedRiverActivity true .island .barbecue = true := by decide

example : prohibitedRiverActivity true .beach .catering = true := by decide
example : prohibitedRiverActivity false .island .outdoorCooking = false := by decide
example : prohibitedRiverActivity true .other .barbecue = false := by decide

/- 原文
第五十条　漓江干流和桃花江、小东江、遇龙河等主要支流两岸的建设项目应当遵守下列规定：
（一）提交有生态评价和对策内容的环境影响评价文件；
（二）对生态环境有影响的，制定并实施生态环境保护措施；
（三）依法做好生态环境恢复工作。
-/

/- 干流及主要支流两岸建设项目的生态要求。适用的建设项目须提交含生态评价和对策的环评文件并依法做好生态环境恢复。有生态影响时还须制定并实施保护措施。 -/
def riverProjectMeetsArticle50
    (coveredBank hasImpact submittedAssessment lawfulRestoration plannedProtection
      implementedProtection : Bool) : Bool :=
  !coveredBank || (submittedAssessment && lawfulRestoration &&
    (!hasImpact || (plannedProtection && implementedProtection)))

theorem affectedProjectMustImplementProtection
    (assessment restoration plan implemented : Bool)
    (h : riverProjectMeetsArticle50 true true assessment restoration plan implemented = true) :
    implemented = true := by
  cases implemented <;> simp_all [riverProjectMeetsArticle50]

example : riverProjectMeetsArticle50 true true true true true false = false := by decide
example : riverProjectMeetsArticle50 true false true true false false = true := by decide
example : riverProjectMeetsArticle50 true false false true false false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区漓江流域生态环境保护条例»
