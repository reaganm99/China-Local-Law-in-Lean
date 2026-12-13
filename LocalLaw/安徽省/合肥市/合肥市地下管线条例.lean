import Std

/- 《合肥市地下管线条例》
合肥市人民代表大会常务委员会 · 索引公布日 2018-12-29，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市地下管线条例»

/- 原文
第九条　在中心城区，不得规划新建生产经营性危险化学品输送管线。
其他地区新建的危险化学品输送管线，不得在穿越其他管线等地下设施时形成密闭空间，且距离应当满足有关技术标准、规范要求。
-/

/- 危险化学品输送管线新建项目的规划及合规判定。中心城区不得规划新建生产经营性危险化学品输送管线；其他地区的新建管线穿越地下设施时不得形成密闭空间，距离须符合有关要求。 -/
def centralPlanningProhibited (centralArea productionOrBusiness : Bool) : Bool :=
  centralArea && productionOrBusiness

def meetsCrossingRule (crossesUndergroundFacility formsEnclosedSpace distanceComplies : Bool) :
    Bool :=
  !crossesUndergroundFacility || (!formsEnclosedSpace && distanceComplies)

theorem outsideCrossingRequiresBothConditions (enclosed distanceComplies : Bool) :
    meetsCrossingRule true enclosed distanceComplies = true ↔
      enclosed = false ∧ distanceComplies = true := by
  cases enclosed <;> cases distanceComplies <;> decide

example : centralPlanningProhibited true true = true := rfl
example : centralPlanningProhibited false true = false := rfl
example : meetsCrossingRule true false true = true := rfl
example : meetsCrossingRule true true true = false := rfl
example : meetsCrossingRule true false false = false := rfl

end LocalLaw.«安徽省».«合肥市».«合肥市地下管线条例»
