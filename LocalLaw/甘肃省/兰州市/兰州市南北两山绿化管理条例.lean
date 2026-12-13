import Std

/- 《兰州市南北两山绿化管理条例》
兰州市人民代表大会常务委员会 · 索引公布日 2018-05-07，施行日 2018-05-07
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
-/

namespace LocalLaw.«甘肃省».«兰州市».«兰州市南北两山绿化管理条例»

/- 原文
第四十五条　直接为南北两山绿化服务的工程设施是指：
（一）护林、森林病虫害防治、森林防火、木材检疫设施；
（二）培育、生产、贮存种子、苗木的设施；
（三）林业科研、试验、示范设施；
（四）管护及办公设施；
（五）供水、供电、供热、供气、通讯、道路等基础设施；
（六）环境整治、地质灾害隐患消除设施。
-/

/- 直接为两山绿化服务的设施范围。符合所列用途且直接服务南北两山绿化的设施纳入术语范围 -/
def mountainGreeningDirectServiceFacilities (servesNorthAndSouthMountainGreening forestryStewardship seedlingServices research administration infrastructure environmentalRemediation : Bool) : Bool :=
  servesNorthAndSouthMountainGreening && (forestryStewardship || seedlingServices || research || administration || infrastructure || environmentalRemediation)

theorem mountainGreeningDirectServiceFacilitiesBoundary :
    mountainGreeningDirectServiceFacilities true true true true true true true = true ∧ mountainGreeningDirectServiceFacilities false true true true true true true = false := by decide

example : mountainGreeningDirectServiceFacilities true true true true true true true = true := by decide
example : mountainGreeningDirectServiceFacilities false true true true true true true = false := by decide

end LocalLaw.«甘肃省».«兰州市».«兰州市南北两山绿化管理条例»
