import Std

/- 《宜宾市南广河流域生态环境保护条例》
宜宾市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
-/

namespace LocalLaw.«四川省».«宜宾市».«宜宾市南广河流域生态环境保护条例»

/- 原文
第十五条　市人民政府、南广河流域县级人民政府依法划定禁止采砂区和禁止采砂期，严格控制采砂区域、采砂总量和采砂区域内的采砂船舶数量。
禁止在南广河流域禁止采砂区和禁止采砂期从事采砂活动。
-/

/- 流域禁采范围。在南广河流域，禁采区和禁采期分别触发禁止采砂要求。 -/
def extractionProhibited (inBasin closedArea closedSeason : Bool) : Bool :=
  inBasin && (closedArea || closedSeason)
theorem closedSeasonProhibitsExtraction (area : Bool) :
    extractionProhibited true area true = true := by simp [extractionProhibited]
example : extractionProhibited true true false = true := by decide
example : extractionProhibited true false false = false := by decide

/- 原文
第二十五条　市人民政府、南广河流域县级人民政府农业农村主管部门会同有关部门制定南广河流域珍稀、濒危水生野生动植物保护计划，对南广河流域珍稀、濒危水生野生动植物实行重点保护，对南广河流域水生生物重要栖息地开展生物多样性调查。
-/

/- 南广河流域水生野生动植物保护计划。农业农村主管部门会同有关部门制定保护计划，模型聚焦部门会同程序。 -/
def planPreparationMeetsProcedure (agricultureAuthority otherDepartments : Bool) : Bool :=
  agricultureAuthority && otherDepartments
theorem jointPreparationRequired (a : Bool) :
    planPreparationMeetsProcedure a false = false := by simp [planPreparationMeetsProcedure]
example : planPreparationMeetsProcedure true true = true := by decide
example : planPreparationMeetsProcedure true false = false := by decide

end LocalLaw.«四川省».«宜宾市».«宜宾市南广河流域生态环境保护条例»
