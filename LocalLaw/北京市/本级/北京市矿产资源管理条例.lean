import Std

/-
《北京市矿产资源管理条例》 · 1998年4月16日通过，2006年7月28日第一次修正，2016年11月25日第二次修正
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
-/

namespace LocalLaw.«北京市».«矿产资源管理»

/- 原文
第十八条
地质矿产行政主管部门应当自颁发采矿许可证之日起90日内，对矿区范围予以公告，并可以根据采矿权人的申请，组织埋设界桩或者设置地面标志。
-/

-- 仅判断矿区范围公告义务，假定已经颁发采矿许可证。
-- 天数为从颁证日起计至公告日经过的天数。界桩和地面标志另有规定。
@[reducible]
def announcementMeetsDeadline (announced : Bool) (elapsedDays : Nat) : Prop :=
  announced = true ∧ elapsedDays ≤ 90

theorem announcementOnDayNinetyMeetsDeadline :
    announcementMeetsDeadline true 90 := by decide

example : announcementMeetsDeadline true 89 := by decide
example : ¬ announcementMeetsDeadline true 91 := by decide
example : ¬ announcementMeetsDeadline false 90 := by decide

end LocalLaw.«北京市».«矿产资源管理»
