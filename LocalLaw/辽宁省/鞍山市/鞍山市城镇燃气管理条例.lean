import Std

/- 《鞍山市城镇燃气管理条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2021-04-19，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市城镇燃气管理条例»

/- 原文
第十五条　在市政燃气管网覆盖范围内，除具有应急调峰储备功能的供气设施外，不得新建瓶组站、供应站、气化站等区域性供气设施，已建成的区域性供气设施，燃气经营许可期满后，应当停止使用。
-/

/- 市政燃气管网覆盖范围内的区域性供气设施。覆盖范围内的新建区域性供气设施受禁止，应急调峰储备设施属于新建限制的例外。 -/
def barsNewRegionalSupplyFacility (withinCoverage reserveFunction : Bool) : Bool :=
  withinCoverage && !reserveFunction

theorem reserve_function_exempts_new_construction (withinCoverage : Bool) :
    barsNewRegionalSupplyFacility withinCoverage true = false := by
  cases withinCoverage <;> rfl

example : barsNewRegionalSupplyFacility true false = true := by rfl
example : barsNewRegionalSupplyFacility true true = false := by rfl
example : barsNewRegionalSupplyFacility false false = false := by rfl

end LocalLaw.«辽宁省».«鞍山市».«鞍山市城镇燃气管理条例»
