import Std

/- 《昆明市消防条例》
昆明市人民代表大会常务委员会 · 索引公布日 2019-08-07，施行日 2019-08-07
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市消防条例»

/- 原文
第二十九条　在下列场所内禁止吸烟、使用明火、燃放烟花爆竹：
（一）生产、储存、装卸易燃易爆危险品的场所；
（二）存放可燃物品的仓库区、堆场；
（三）销售可燃物品的商场；
（四）具有火灾、爆炸危险的其他场所。
-/

/- 行政禁令。所列火灾风险场所不得吸烟明火或燃放。 -/
def fireRiskVenueConduct29 (listedFireRiskPlace smoking openFlame fireworks : Bool) : Bool := listedFireRiskPlace && (smoking || openFlame || fireworks)
theorem fireRiskVenueConduct29Positive : fireRiskVenueConduct29 true false false true = true := rfl
example : fireRiskVenueConduct29 true false false true = true := rfl
example : fireRiskVenueConduct29 false false false true = false := rfl

/- 原文
第三十七条　政府专职消防队参照国家综合性消防救援队的有关规定建立执勤、训练、工作、生活制度，保证执勤训练、灭火救援和其他任务的完成。
-/

/- 组织工作制度。政府专职消防队参照国家相关规定建立执勤训练及工作生活制度。 -/
def fullTimeFireServiceRules37 (governmentFullTimeFireTeam nationalReference dutyRules trainingRules workAndLifeRules : Bool) : Bool := governmentFullTimeFireTeam && nationalReference && dutyRules && trainingRules && workAndLifeRules
theorem fullTimeFireServiceRules37Positive : fullTimeFireServiceRules37 true true true true true = true := rfl
example : fullTimeFireServiceRules37 true true true true true = true := rfl
example : fullTimeFireServiceRules37 true true true false true = false := rfl

end LocalLaw.«云南省».«昆明市».«昆明市消防条例»
