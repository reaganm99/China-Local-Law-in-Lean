import Std

/- 《常德市大气污染防治若干规定》
常德市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0610709ce45f0
-/

namespace LocalLaw.«湖南省».«常德市».«常德市大气污染防治若干规定»

/- 原文
第十二条　禁止在城市、县城、集镇燃放烟花爆竹。市、县（市、区）人民政府可以根据本行政区域的实际情况，制定在其他区域禁止或者限制燃放烟花爆竹的时间、种类、地点的具体规定。
-/

/- 烟花爆竹燃放的法定区域禁令与政府制定规则的权限。城市、县城和集镇适用条文本身的燃放禁令。市、县（市、区）人民政府可结合辖区实际，对其他区域制定涉及时间、种类、地点的禁止或限制规定。 -/
inductive Area where
  | city | countySeat | marketTown | other
  deriving DecidableEq

inductive RuleMaker where
  | municipalGovernment | countyLevelGovernment | otherBody
  deriving DecidableEq

def directBan (area : Area) : Bool :=
  area != .other

def authorizedToSetLocalRestrictions (maker : RuleMaker) (area : Area) : Bool :=
  maker != .otherBody && area == .other

theorem marketTownIsCoveredByDirectBan (maker : RuleMaker) :
    directBan .marketTown = true &&
      authorizedToSetLocalRestrictions maker .marketTown = false := by
  cases maker <;> decide

example : authorizedToSetLocalRestrictions .countyLevelGovernment .other = true := by decide
example : authorizedToSetLocalRestrictions .otherBody .other = false := by decide

end LocalLaw.«湖南省».«常德市».«常德市大气污染防治若干规定»
