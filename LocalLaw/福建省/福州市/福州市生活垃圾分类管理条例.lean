import Std

/- 《福州市生活垃圾分类管理条例》
福州市人民代表大会常务委员会 · 索引公布日 2026-09-29，施行日 2026-09-29
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
-/

namespace LocalLaw.«福建省».«福州市».«福州市生活垃圾分类管理条例»

/- 原文
第三十条　城乡结合部和人口密集区域的农村生活垃圾，纳入城市生活垃圾分类收集运输处理系统。
-/

/- 城乡结合及人口密集地区纳入统一系统。所列地区的农村生活垃圾纳入城市分类收集运输处理系统 -/
def ruralWasteUrbanIntegration (ruralHouseholdWaste urbanRuralFringe denselyPopulatedArea : Bool) : Bool :=
  ruralHouseholdWaste && (urbanRuralFringe || denselyPopulatedArea)

theorem ruralWasteUrbanIntegrationBoundary :
    ruralWasteUrbanIntegration true true true = true ∧ ruralWasteUrbanIntegration false true true = false := by decide

example : ruralWasteUrbanIntegration true true true = true := by decide
example : ruralWasteUrbanIntegration false true true = false := by decide

end LocalLaw.«福建省».«福州市».«福州市生活垃圾分类管理条例»
