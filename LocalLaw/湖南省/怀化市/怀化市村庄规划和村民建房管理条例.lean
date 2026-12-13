import Std

/- 《怀化市村庄规划和村民建房管理条例》
怀化市人民代表大会常务委员会 · 索引公布日 2020-06-22，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a7724d3f25bb
-/

namespace LocalLaw.«湖南省».«怀化市».«怀化市村庄规划和村民建房管理条例»

/- 原文
第二条　城市和乡、镇规划区以外村庄规划的制定、实施、修改，以及村民住房建设的管理等活动，适用本条例。
-/

/- 村庄规划适用范围。城市和乡、镇规划区以外的村庄规划制定、实施和修改适用本条例。 -/
def coversVillagePlanning (urban township villagePlanning : Bool) : Bool :=
  !urban && !township && villagePlanning

theorem urbanPlanningExcluded (township villagePlanning : Bool) :
    coversVillagePlanning true township villagePlanning = false := rfl

example : coversVillagePlanning false false true = true := rfl
example : coversVillagePlanning false true true = false := rfl

/- 原文
第十一条　村民建房应当集约节约用地，优先利用原有的住宅用地、空闲地、荒山荒地，不得擅自占用耕地建房，不得占用永久基本农田。
-/

/- 村民建房用地禁限。不得占用永久基本农田，不得擅自占用耕地建房。 -/
def passesFarmlandRestrictions (permanent farmland authorized : Bool) : Bool :=
  !permanent && (!farmland || authorized)

theorem permanentFarmlandExcluded (farmland authorized : Bool) :
    passesFarmlandRestrictions true farmland authorized = false := rfl

example : passesFarmlandRestrictions false true true = true := rfl
example : passesFarmlandRestrictions false true false = false := rfl

end LocalLaw.«湖南省».«怀化市».«怀化市村庄规划和村民建房管理条例»
