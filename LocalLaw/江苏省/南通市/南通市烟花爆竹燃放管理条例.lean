import Std

/- 《南通市烟花爆竹燃放管理条例》
南通市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08410f08905bc
-/

namespace LocalLaw.«江苏省».«南通市».«南通市烟花爆竹燃放管理条例»

/- 原文
第八条　县（市）人民政府可以根据实际情况，确定本行政区域内禁止燃放烟花爆竹的区域或者限制燃放烟花爆竹的区域、时间和种类，并向社会公布。
-/

/- 县（市）人民政府确定燃放管理措施后的公布义务。县（市）人民政府确定禁放区域，或确定限放的区域、时间和种类后，应向社会公布。 -/
def publicationRequired08 (determinedProhibitedArea determinedRestrictions : Bool) : Bool :=
  determinedProhibitedArea || determinedRestrictions

theorem publication_required_after_restriction (b : Bool) :
    publicationRequired08 b true = true := by
  cases b <;> decide

example : publicationRequired08 true false = true := by decide
example : publicationRequired08 false false = false := by decide

/- 原文
第十三条　宾馆、饭店以及歌舞娱乐场所对在其市容环境卫生责任区内违法燃放烟花爆竹的行为，应当予以劝阻，并及时向公安部门报告。
-/

/- 经营场所在环境卫生责任区内的劝阻与报告。宾馆、饭店和歌舞娱乐场所发现其市容环境卫生责任区内违法燃放时，应劝阻并及时向公安部门报告。 -/
def venueDuties13 (listedVenue inResponsibilityArea unlawfulDischarge : Bool) : Bool × Bool :=
  let triggered := listedVenue && inResponsibilityArea && unlawfulDischarge
  (triggered, triggered)

theorem duties_triggered_in_responsibility_area :
    venueDuties13 true true true = (true, true) := by decide

example : venueDuties13 true false true = (false, false) := by decide
example : venueDuties13 true true false = (false, false) := by decide
example : venueDuties13 false true true = (false, false) := by decide

end LocalLaw.«江苏省».«南通市».«南通市烟花爆竹燃放管理条例»
