import Std

/- 《齐齐哈尔市城市供水用水管理条例》
齐齐哈尔市人民代表大会常务委员会 · 索引公布日 2020-12-30，施行日 2021-02-01
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市城市供水用水管理条例»

/- 原文
第二十四条　新装、改装、迁移用水计量器具以及改变用户信息和用水性质的，应当到城市供水企业办理相关手续。
5.  城市供水用水
-/

/- 计量器具及用户事项的办理。五类变动之一发生时，应到城市供水企业办理相关手续。 -/
def waterProcedureCompliant (installed modified relocated userChanged useChanged handledBySupplier : Bool) : Prop :=
  (installed || modified || relocated || userChanged || useChanged) = true →
    handledBySupplier = true

theorem meterRelocationRequiresWaterSupplierProcedure
    (installed modified userChanged useChanged handledBySupplier : Bool)
    (h : waterProcedureCompliant installed modified true userChanged useChanged handledBySupplier) :
    handledBySupplier = true := by
  apply h
  simp

example : waterProcedureCompliant false false false false true true := by
  unfold waterProcedureCompliant
  decide

example : ¬ waterProcedureCompliant false false true false false false := by
  unfold waterProcedureCompliant
  decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市城市供水用水管理条例»
