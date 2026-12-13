import Std

/- 《广州市水务管理条例》
广州市人民代表大会常务委员会 · 索引公布日 2018-12-21，施行日 2018-12-21
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
-/

namespace LocalLaw.«广东省».«广州市».«广州市水务管理条例»

/- 原文
第二十条　珠江干流广州河段、流溪河干流、白坭河干流、增江、新街河堤防和捍卫重要城镇或者五万亩以上农田的堤防，其管理范围为内、外坡堤脚每侧外延三十米；捍卫一万亩至五万亩农田的堤防，其管理范围为内、外坡堤脚每侧外延二十至三十米；无明显背水坡脚的堤防，其管理范围为堤身结构外延三十米。
-/

/- 全文。指定河段或保护重要城镇及五万亩以上农田的堤防每侧外延三十米；一万至五万亩农田档按核定二十至三十米；无明显背水坡脚的自堤身结构外延三十米。 -/
def dikeManagementExtent20 (namedMajorDike importantTown noVisibleHeel : Bool)
    (protectedMu selectedExtent distance : Nat) : Bool :=
  if namedMajorDike || importantTown || noVisibleHeel || decide (50000 ≤ protectedMu) then
    decide (distance ≤ 30)
  else
    decide (10000 ≤ protectedMu ∧ 20 ≤ selectedExtent ∧ selectedExtent ≤ 30 ∧ distance ≤ selectedExtent)
theorem guangzhouDikeBoundary20 : dikeManagementExtent20 true false false 0 0 30 = true := by decide
example : dikeManagementExtent20 false false false 20000 24 24 = true := by decide
example : dikeManagementExtent20 false false false 20000 19 18 = false := by decide
example : dikeManagementExtent20 false false true 0 0 31 = false := by decide

end LocalLaw.«广东省».«广州市».«广州市水务管理条例»
