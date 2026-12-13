import Std

/- 《本溪市中心城区山体保护条例》
本溪市人民代表大会常务委员会 · 索引公布日 2021-12-20，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市中心城区山体保护条例»

/- 原文
第十一条　一级保护山体除下列项目外，禁止其他侵占、破坏山体的行为：
（一）必要的基础设施或公益性公共服务设施；
（二）山体防灾设施；
（三）必要的山体景观游憩设施；
（四）军事、保密等特殊用途设施；
（五）法律法规允许的其他建设行为。
-/

/- 一级保护山体。侵占、破坏山体的行为在一级保护山体内受禁止，列举项目作为例外。特殊用途设施只使用既有分类结果。 -/
def prohibitedMountainActivity
    (firstLevel encroachesOrDamages necessaryInfrastructure publicService disasterPrevention
      necessaryScenicRecreation specialPurpose otherwiseAllowed : Bool) : Bool :=
  firstLevel && encroachesOrDamages &&
    !(necessaryInfrastructure || publicService || disasterPrevention || necessaryScenicRecreation ||
      specialPurpose || otherwiseAllowed)

theorem otherLawfulConstructionExcepted (level activity infrastructure service disaster scenic special : Bool) :
    prohibitedMountainActivity level activity infrastructure service disaster scenic special true = false := by
  simp [prohibitedMountainActivity]

example : prohibitedMountainActivity true true false false false false false false = true := by decide
example : prohibitedMountainActivity true true false false true false false false = false := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市中心城区山体保护条例»
