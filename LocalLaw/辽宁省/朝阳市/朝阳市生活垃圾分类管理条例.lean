import Std

/- 《朝阳市生活垃圾分类管理条例》
朝阳市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
-/

namespace LocalLaw.«辽宁省».«朝阳市».«朝阳市生活垃圾分类管理条例»

/- 原文
第二十三条　已经分类投放的生活垃圾应当分类收集、分类运输、分类处理。
-/

/- 已分类投放生活垃圾的后续管理。对已分类投放的生活垃圾分别核对收集、运输和处理环节。 -/
def sortedWasteChainComplies (sortedDisposal sortedCollection sortedTransport
    sortedTreatment : Bool) : Bool :=
  !sortedDisposal || (sortedCollection && sortedTransport && sortedTreatment)

theorem sortedWasteRequiresSortedTransport (sortedCollection sortedTreatment : Bool) :
    sortedWasteChainComplies true sortedCollection false sortedTreatment = false := by
  simp [sortedWasteChainComplies]

example : sortedWasteChainComplies true true true true = true := by decide
example : sortedWasteChainComplies true true true false = false := by decide

end LocalLaw.«辽宁省».«朝阳市».«朝阳市生活垃圾分类管理条例»
