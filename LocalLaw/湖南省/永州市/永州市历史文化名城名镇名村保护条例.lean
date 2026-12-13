import Std

/- 《永州市历史文化名城名镇名村保护条例》
永州市人民代表大会常务委员会 · 索引公布日 2018-12-12，施行日 2019-04-01
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
-/

namespace LocalLaw.«湖南省».«永州市».«永州市历史文化名城名镇名村保护条例»

/- 原文
第十一条　保护本市行政区域内的历史建筑。未公布为文物保护单位，也未登记为不可移动文物，具有下列条件之一的建筑物、构筑物，市、县（区）人民政府可以列为保护对象并确定公布为历史建筑：
（一）与重要历史事件、历史名人相关联，在城市发展与建设史或者某一行业发展史上有代表性等突出的历史文化价值；
（二）反映一定时期典型的建筑设计风格，建筑样式与细部等具有一定的建筑艺术价值；
（三）建筑材料、结构、施工技术反映当时的建筑工程技术和科技水平，建筑形体组合或者空间布局在一定时期具有先进性，体现一定的科学技术价值；
（四）具有其他价值特色。
-/

/- 历史建筑认定条件。本市建筑物、构筑物均未列为文物保护单位、未登记为不可移动文物且具有至少一类列举价值的，市、县（区）人民政府可以认定为历史建筑 -/
def canDesignateHistoricBuilding
    (inCity protectedUnit immovableRelic historical artistic technical other : Bool) : Bool :=
  inCity && !protectedUnit && !immovableRelic && (historical || artistic || technical || other)

theorem registeredRelicExcluded (inCity protectedUnit historical artistic technical other : Bool) :
    canDesignateHistoricBuilding inCity protectedUnit true historical artistic technical other =
      false := by
  cases inCity <;> cases protectedUnit <;> rfl

example : canDesignateHistoricBuilding true false false false true false false = true := by decide
example : canDesignateHistoricBuilding true false false false false false false = false := by decide

/- 原文
第二十七条　在历史文化名城、名镇、名村保护范围内禁止进行下列活动：
（一）开山、采石、开矿等破坏传统格局和历史风貌；
（二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
（三）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等；
（四）在历史建筑上刻划、涂污；
（五）损坏或者擅自迁移、拆除历史建筑；
（六）擅自设置、移动、涂改或者损毁保护标志；
（七）对保护对象可能造成破坏性影响的其他活动。
-/

/- 第二项。保护范围内不得占用保护规划确定保留的园林绿地、河湖水系、道路等 -/
def occupationForbidden (inProtectedArea occupying reservedByPlan : Bool) : Bool :=
  inProtectedArea && occupying && reservedByPlan

theorem outsideAreaExcludesOccupationBan (occupying reservedByPlan : Bool) :
    occupationForbidden false occupying reservedByPlan = false := rfl

example : occupationForbidden true true true = true := by decide
example : occupationForbidden true true false = false := by decide

end LocalLaw.«湖南省».«永州市».«永州市历史文化名城名镇名村保护条例»


/- 《永州市历史文化名城名镇名村保护条例》
永州市人民代表大会常务委员会 · 索引公布日 2018-12-12，施行日 2019-04-01
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
-/

namespace LocalLaw.«湖南省».«永州市».«永州市历史文化名城名镇名村保护条例».Extra10

/- 原文
第十条　保护本市行政区域内的文物。永州古城重点保护历史城区内柳子庙、零陵文武双庙、朝阳岩石刻、淡岩石刻、涧岩头周家大院古建筑群、廻龙塔、李达故居、《永州八记》和"永州八景"相关遗迹等各级文物保护单位。
-/

/- 第一句文物保护地域范围与第二句明确列举的重点保护对象。永州市行政区域内的文物属保护范围，条文明列的历史城区内对象属永州古城重点保护范围 -/
inductive Site where
  | liuziTemple | linglingTemples | chaoyangCarvings | danyanCarvings
  | zhouCourtyard | huilongTower | liDaResidence | eightAccountsRelics | eightViewsRelics
  | other

def withinMunicipalProtection (inMunicipality culturalRelic : Bool) : Bool :=
  inMunicipality && culturalRelic

def receivesListedPriority (inHistoricDistrict : Bool) (site : Site) : Bool :=
  match site with
  | .other => false
  | _ => inHistoricDistrict

theorem liuzi_temple_receives_priority_protection :
    receivesListedPriority true .liuziTemple = true ∧
    withinMunicipalProtection true false = false := by decide

example : withinMunicipalProtection true true = true := by decide
example : withinMunicipalProtection false true = false := by decide
example : receivesListedPriority true .huilongTower = true := by decide
example : receivesListedPriority false .huilongTower = false := by decide

end LocalLaw.«湖南省».«永州市».«永州市历史文化名城名镇名村保护条例».Extra10
