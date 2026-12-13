import Std

/- 《镜泊湖水域船舶管理条例》
牡丹江市人民代表大会常务委员会 · 索引公布日 2026-09-28，施行日 2026-09-28
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916
-/

namespace LocalLaw.«黑龙江省».«牡丹江市».«镜泊湖水域船舶管理条例»

/- 原文
第十六条　单位和个人必须通过镜泊湖水域水上交通到达生产、经营等区域的，其自用船舶应当在镜泊湖风景名胜区管理机构指定的水域航行。
-/

/- 单位或个人须经水上交通到达生产、经营等区域时的自用船舶航行。必须经过镜泊湖水域的主体，其自用船舶应在管理机构指定的水域航行。 -/
def navigationCompliant (needsLakeTransit selfUse inDesignatedWaters : Bool) : Prop :=
  needsLakeTransit = true → selfUse = true → inDesignatedWaters = true

theorem necessary_self_use_transit_outside_designation_violates
    (needsLakeTransit selfUse inDesignatedWaters : Bool)
    (hTransit : needsLakeTransit = true) (hSelfUse : selfUse = true)
    (hOutside : inDesignatedWaters = false) :
    ¬ navigationCompliant needsLakeTransit selfUse inDesignatedWaters := by
  intro h
  rw [hOutside] at h
  cases h hTransit hSelfUse

example : navigationCompliant true true true := by
  intro _ _
  rfl

example : ¬ navigationCompliant true true false :=
  necessary_self_use_transit_outside_designation_violates true true false rfl rfl rfl

end LocalLaw.«黑龙江省».«牡丹江市».«镜泊湖水域船舶管理条例»
