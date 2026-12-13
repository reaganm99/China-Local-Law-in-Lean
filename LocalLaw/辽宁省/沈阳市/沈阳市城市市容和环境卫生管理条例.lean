import Std

/- 《沈阳市城市市容和环境卫生管理条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市城市市容和环境卫生管理条例»

/- 原文
第一条　根据《中华人民共和国生态环境法典》和国务院《城市市容和环境卫生管理条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 制定依据。记录条文明列的两项制定依据。 -/
def namedBasesPresent (ecologyCode cityAppearanceRegulation : Bool) : Bool :=
  ecologyCode && cityAppearanceRegulation

theorem NamedBasesPresent : namedBasesPresent true true = true := by decide

example : namedBasesPresent true true = true := by decide
example : namedBasesPresent true false = false := by decide

/- 原文
第十二条　主要街道两侧和繁华地区的建筑物前，应当根据需要与可能，选用透景、半透景的围墙、栅栏或者绿篱、花坛（池）、草坪等作为分界，除特殊情况外，不得设置实体围墙。
-/

/- 建筑前分界。主要街道两侧或繁华地区建筑前设置实体围墙须有特殊情况。 -/
def solidWallAllowed (mainStreet busyArea exceptional : Bool) : Bool :=
  !(mainStreet || busyArea) || exceptional

theorem SolidWallAllowed : solidWallAllowed true false true = true := by decide

example : solidWallAllowed true false true = true := by decide
example : solidWallAllowed false true false = false := by decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市城市市容和环境卫生管理条例»
