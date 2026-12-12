import Std

/- 《宁波市燃气管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2020-08-17，施行日 2020-08-17
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市燃气管理条例»

/- 原文
第二条　本市行政区域内燃气规划和建设，燃气经营和使用，燃气设施保护和燃气燃烧器具管理，燃气安全和应急管理及相关管理活动，适用本条例。
天然气、液化石油气的生产和进口，城市门站以外的天然气管道输送，燃气作为工业生产原料使用，沼气、秸秆气的生产和使用，不适用本条例。
-/

/- 地域范围和第二款例外。本市列举的管理活动适用条例，第二款明定的活动排除适用 -/
def ordinanceApplies (withinCity listedActivity excludedActivity : Bool) : Bool :=
  withinCity && listedActivity && !excludedActivity

theorem excludedActivityOutsideScope (withinCity listedActivity : Bool) :
    ordinanceApplies withinCity listedActivity true = false := by
  simp [ordinanceApplies]

example : ordinanceApplies true true false = true := by decide
example : ordinanceApplies false true false = false := by decide

/- 原文
第二十九条　在本市从事燃气燃烧器具生产、销售单位应当在本市设立或者委托设立售后服务点。
燃气燃烧器具生产、销售单位应当告知消费者燃气燃烧器具的气源适配范围、安装和安全使用说明等内容，并按照规定或者约定向燃气用户提供售后服务。
-/

/- 第一款售后服务点。在本市从事燃气燃烧器具生产或销售的单位可自行或委托在本市设立服务点 -/
def meetsServicePointDuty
    (producesLocally sellsLocally ownLocalPoint entrustedLocalPoint : Bool) : Bool :=
  !(producesLocally || sellsLocally) || ownLocalPoint || entrustedLocalPoint

theorem noLocalPointFailsDuty (producesLocally sellsLocally : Bool)
    (covered : (producesLocally || sellsLocally) = true) :
    meetsServicePointDuty producesLocally sellsLocally false false = false := by
  simp [meetsServicePointDuty, covered]

example : meetsServicePointDuty true false true false = true := by decide
example : meetsServicePointDuty false true false true = true := by decide
example : meetsServicePointDuty false true false false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市燃气管理条例»
