import Std

/- 《茂名市古荔枝树保护条例》
茂名市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
-/

namespace LocalLaw.«广东省».«茂名市».«茂名市古荔枝树保护条例»

/- 原文
第三条　对古荔枝树实行分级保护。对树龄五百年以上的古荔枝树实行一级保护；对树龄三百年以上不满五百年的古荔枝树实行二级保护；对树龄一百年以上不满三百年的古荔枝树实行三级保护。
对古荔枝树群实行整体保护，群内古荔枝树按照其树龄对应的保护级别实施保护。
荔枝名木实行一级保护。
-/

/- 单株树龄分级与名木优先。名木适用一级保护，非名木在五百、三百、一百年分别达到一级、二级、三级树龄门槛。 -/
def lycheeLevel (age : Nat) (famous : Bool) : Option Nat :=
  if famous then some 1
  else if age >= 500 then some 1
  else if age >= 300 then some 2
  else if age >= 100 then some 3
  else none
theorem fiveHundredAtFirstLevel : lycheeLevel 500 false = some 1 := by decide
example : lycheeLevel 499 false = some 2 := by decide
example : lycheeLevel 99 false = none := by decide
example : lycheeLevel 0 true = some 1 := rfl

/- 原文
第四条　古荔枝树保护坚持政府主导、社会参与、保护优先、合理利用的原则，实行属地管理、科学管护。
-/

/- 保护与利用原则。保护优先并实行合理利用。 -/
def respectsUsePrinciples (protectionFirst reasonableUse : Bool) : Bool :=
  protectionFirst && reasonableUse
theorem useRequiresProtectionFirst : respectsUsePrinciples false true = false := rfl
example : respectsUsePrinciples true true = true := rfl
example : respectsUsePrinciples true false = false := rfl

/- 原文
第三十条　仍能产生明显经济效益的古荔枝树，相关权利人可以在不破坏古荔枝树生长环境和正常生长的前提下，依照传统习惯和技术规范进行施肥、防治病虫害、修枝和采果等活动，但不得进行整株更新。
古荔枝树主管部门、农业农村主管部门应当加强对古荔枝树生产活动的工作指导，防止过度施肥、施药、培土以及在采果过程中损害古荔枝树。
-/

/- 权利人采果及整株更新限制。仍有明显经济效益的古荔枝树，相关权利人可以在不破坏生长环境及正常生长且遵守传统习惯与技术规范时采果，禁止整株更新。 -/
def productionActivityAllowed (rightHolder profitable preservesGrowth followsNorms wholeRenewal : Bool) : Bool :=
  rightHolder && profitable && preservesGrowth && followsNorms && !wholeRenewal
theorem wholeTreeRenewalExcluded : productionActivityAllowed true true true true true = false := rfl
example : productionActivityAllowed true true true true false = true := rfl
example : productionActivityAllowed true true false true false = false := rfl

/- 原文
第三十八条　在不损害古荔枝树的前提下，允许合理利用古荔枝树的花、枝、叶和果实等资源开展物候学、生物学、遗传育种等科学研究。
支持科研机构、大专院校和企事业单位依法建立古荔枝树种质资源圃、基因库，开展种质资源研究，培育新优荔枝品种。
-/

/- 科研资源合理利用的条件。该条允许不损害古荔枝树的合理科研利用。 -/
def researchResourceUseAllowed (reasonable harmsTree : Bool) : Bool :=
  reasonable && !harmsTree
theorem researchUseMustPreserveTree : researchResourceUseAllowed true true = false := rfl
example : researchResourceUseAllowed true false = true := rfl
example : researchResourceUseAllowed false false = false := rfl

end LocalLaw.«广东省».«茂名市».«茂名市古荔枝树保护条例»
