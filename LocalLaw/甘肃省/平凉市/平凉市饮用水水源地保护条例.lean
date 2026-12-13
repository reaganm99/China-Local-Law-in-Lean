import Std

/- 《平凉市饮用水水源地保护条例》
平凉市人民代表大会常务委员会 · 索引公布日 2022-04-11，施行日 2022-08-01
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
-/

namespace LocalLaw.«甘肃省».«平凉市».«平凉市饮用水水源地保护条例»

/- 原文
第二十四条　县（市、区）人民政府公安机关应当根据饮用水水源地保护工作需要，划定危险化学品运输车辆限制通行的区域，并设置明显标志。
未经公安机关批准，运输危险化学品的车辆不得进入危险化学品车辆限制通行的区域。
-/

/- 第一款限制通行区域的行政程序。县（市、区）公安机关根据水源地保护需要划定限制通行区域并设置明显标志。 -/
def waterSourceZoneDesignationComplete (designated visibleSign : Bool) : Bool :=
  designated && visibleSign

theorem designatedZoneNeedsVisibleSign (visibleSign : Bool) :
    waterSourceZoneDesignationComplete true visibleSign = true ↔ visibleSign = true := by
  cases visibleSign <;> decide

example : waterSourceZoneDesignationComplete true true = true := rfl
example : waterSourceZoneDesignationComplete true false = false := rfl

/- 原文
第二十七条　违反本条例第十五条第二款规定，盗窃、损毁饮用水水源保护区地理界标、警示标志、隔离防护等公共设施的，由市、县（市、区）人民政府公安机关依法予以处罚。
-/

/- 水源保护区公共设施行政处罚。违反第十五条第二款且盗窃或损毁所列公共设施的，由市、县（市、区）公安机关依法处罚。 -/
def waterSourceFacilityPenaltyTriggered (violatesArticle15Paragraph2 stoleFacility damagedFacility : Bool) : Bool :=
  violatesArticle15Paragraph2 && (stoleFacility || damagedFacility)

theorem damageTriggersWaterSourcePenalty (stoleFacility : Bool) :
    waterSourceFacilityPenaltyTriggered true stoleFacility true = true := by
  cases stoleFacility <;> rfl

example : waterSourceFacilityPenaltyTriggered true false true = true := rfl
example : waterSourceFacilityPenaltyTriggered true false false = false := rfl

end LocalLaw.«甘肃省».«平凉市».«平凉市饮用水水源地保护条例»
