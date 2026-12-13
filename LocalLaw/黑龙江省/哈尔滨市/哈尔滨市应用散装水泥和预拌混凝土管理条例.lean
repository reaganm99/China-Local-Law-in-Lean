import Std

/- 《哈尔滨市应用散装水泥和预拌混凝土管理条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2020-10-23，施行日 2020-10-23
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176266df2bc54a1
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市应用散装水泥和预拌混凝土管理条例»

/- 原文
第十一条　市区以及县（市）建制镇内禁止在建设工程施工现场搅拌混凝土,但法规规定可以现场搅拌的情形除外。
-/

/- 规定区域的施工现场。市区及县（市）建制镇原则上禁止现场搅拌混凝土，符合依法允许现场搅拌的情形除外 -/
def onSiteMixingProhibited (inUrbanDistrict inEstablishedCountyTown
    statutoryException : Bool) : Bool :=
  (inUrbanDistrict || inEstablishedCountyTown) && !statutoryException

theorem coveredSiteBanIffNoException (urban town exception : Bool)
    (covered : (urban || town) = true) :
    onSiteMixingProhibited urban town exception = true ↔ exception = false := by
  unfold onSiteMixingProhibited
  rw [covered]
  cases exception <;> decide

example : onSiteMixingProhibited false true false = true := by decide
example : onSiteMixingProhibited true false true = false := by decide
example : onSiteMixingProhibited false false false = false := by decide

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市应用散装水泥和预拌混凝土管理条例»
