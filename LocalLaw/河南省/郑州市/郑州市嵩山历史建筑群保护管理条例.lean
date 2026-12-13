import Std

/- 《郑州市嵩山历史建筑群保护管理条例》
郑州市人民代表大会常务委员会 · 索引公布日 2020-08-05，施行日 2020-08-05
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市嵩山历史建筑群保护管理条例»

/- 原文
第二条　本条例所称嵩山历史建筑群，包括登封市行政区域内的太室阙和中岳庙、少室阙、启母阙、嵩岳寺塔、少林寺建筑群（常住院、初祖庵、塔林）、会善寺、嵩阳书院、观星台等被确定为全国重点文物保护单位和省级文物保护单位的历史建筑。
-/

/- 嵩山历史建筑群定义。将列明建筑及符合条件的其他历史建筑纳入判断，要求位于登封市且属于全国重点或省级文物保护单位。 -/
inductive HeritageDesignation where
  | nationalMajor | provincial | other

inductive Structure where
  | taishiQueAndZhongyueTemple | shaoshiQue | qimuQue | songyuePagoda
  | shaolinMainCompound | chuZuHermitage | pagodaForest | huishanTemple
  | songyangAcademy | observatory | otherHistoric | nonHistoric

def coveredBuilding (building : Structure) (inDengfeng : Bool)
    (designation : HeritageDesignation) : Bool :=
  inDengfeng &&
    (match building with | .nonHistoric => false | _ => true) &&
    (match designation with | .nationalMajor | .provincial => true | .other => false)

theorem provincialHistoricalBuildingCovered :
    coveredBuilding .otherHistoric true .provincial = true := rfl

example : coveredBuilding .pagodaForest true .nationalMajor = true := rfl
example : coveredBuilding .observatory false .provincial = false := rfl
example : coveredBuilding .qimuQue true .other = false := rfl

/- 原文
第三条　凡在嵩山历史建筑保护区域内从事保护管理、生产经营、开发建设和旅游、考察、宗教、文化等活动的组织和个人，均应遵守本条例。
-/

/- 保护区活动适用范围。保护区域内从事保护管理、生产经营、开发建设、旅游、考察、宗教、文化等活动的组织或个人均须遵守条例，其他活动以是否属同类适用活动为输入。 -/
inductive Actor where
  | organization | individual

inductive Activity where
  | protectionManagement | business | development | tourism | investigation
  | religion | culture | other (isCovered : Bool)

def coveredActivity (activity : Activity) : Bool :=
  match activity with
  | .other isCovered => isCovered
  | _ => true

def mustComply (inside : Bool) (actor : Actor) (activity : Activity) : Bool :=
  match actor with
  | .organization | .individual => inside && coveredActivity activity

theorem tourismInProtectionAreaCovered (actor : Actor) :
    mustComply true actor .tourism = true := by
  cases actor <;> rfl

example : mustComply true .organization .religion = true := rfl
example : mustComply false .individual .culture = false := rfl

end LocalLaw.«河南省».«郑州市».«郑州市嵩山历史建筑群保护管理条例»
