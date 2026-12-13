import Std

/- 《平顶山市农村自建住房建设管理条例》
平顶山市人民代表大会常务委员会 · 索引公布日 2025-01-02，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101945d94fc3e57b4
-/

namespace LocalLaw.«河南省».«平顶山市».«平顶山市农村自建住房建设管理条例»

/- 原文
第二十一条　违反本条例规定，在村庄规划区内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行住房建设的，依法处理。
-/

/- 村庄规划区内的住房建设。村庄规划区内的住房建设未依法取得乡村建设规划许可证，或者不按许可证规定施工的，依法处理。 -/
def triggersStatutoryHandling
    (villagePlanningArea buildsHousing lawfulPermit followsPermit : Bool) : Bool :=
  villagePlanningArea && buildsHousing && (!lawfulPermit || !followsPermit)

theorem permitDoesNotExcuseNonconformingConstruction :
    triggersStatutoryHandling true true true false = true := by decide

example : triggersStatutoryHandling true true false false = true := by decide
example : triggersStatutoryHandling true true true true = false := by decide
example : triggersStatutoryHandling false true false false = false := by decide

end LocalLaw.«河南省».«平顶山市».«平顶山市农村自建住房建设管理条例»
