import Std

/- 《南通市全域旅游促进条例》
南通市人民代表大会 · 索引公布日 2026-04-14，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
-/

namespace LocalLaw.«江苏省».«南通市».«南通市全域旅游促进条例»

/- 原文
第十三条　市、沿江县级人民政府应当做好长江生态环境保护，依托沿江地区自然生态、滨江风貌等资源，打造具有长江文化特色的旅游项目。
-/

/- 长江文化旅游项目。市人民政府和沿江县级人民政府并行落实生态环境保护和沿江资源利用 -/
inductive YangtzeGovernment where
  | city
  | riversideCounty
  | otherCounty

def yangtzeDutiesSatisfied (government : YangtzeGovernment)
    (protectsEcology buildsCulturalProjectUsingRiverResources : Bool) : Bool :=
  match government with
  | .city | .riversideCounty => protectsEcology && buildsCulturalProjectUsingRiverResources
  | .otherCounty => true

theorem riversideCountyNeedsCulturalProject (protectsEcology : Bool) :
    yangtzeDutiesSatisfied .riversideCounty protectsEcology false = false := by
  cases protectsEcology <;> rfl

example : yangtzeDutiesSatisfied .city true true = true := rfl
example : yangtzeDutiesSatisfied .riversideCounty true false = false := rfl
example : yangtzeDutiesSatisfied .otherCounty false false = true := rfl

/- 原文
第十六条　市、县级人民政府应当依托南通历史文化名城优势，有效保护、合理利用和科学管理历史文化街区、名镇名村、历史建筑等资源，加强历史名人资源的挖掘和利用，推动开发具有地方特色和历史文化内涵的旅游项目。
-/

/- 历史文化名城旅游。市、县级人民政府对历史文化资源实行保护、合理利用和科学管理，并发掘利用历史名人资源，推动地方历史文化旅游项目开发 -/
def historicTourismDutiesSatisfied
    (protectsResources usesResourcesReasonably managesResourcesScientifically
      developsHistoricalFigureResources promotesLocalHistoricTourism : Bool) : Bool :=
  protectsResources && usesResourcesReasonably && managesResourcesScientifically &&
    developsHistoricalFigureResources && promotesLocalHistoricTourism

theorem historicTourismNeedsScientificManagement
    (protects uses develops promotes : Bool) :
    historicTourismDutiesSatisfied protects uses false develops promotes = false := by
  simp [historicTourismDutiesSatisfied]

example : historicTourismDutiesSatisfied true true true true true = true := rfl
example : historicTourismDutiesSatisfied true true false true true = false := rfl

end LocalLaw.«江苏省».«南通市».«南通市全域旅游促进条例»
