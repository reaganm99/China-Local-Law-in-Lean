import Std

/- 《天津市促进大数据发展应用条例》
天津市人民代表大会常务委员会 · 索引公布日 2018-12-14，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
-/

namespace LocalLaw.«天津市».«本级».«天津市促进大数据发展应用条例»

/- 原文
第十五条　政务数据以在政务部门之间共享为原则、不共享为例外。政务数据共享分为无条件共享、有条件共享和不予共享三种类型。
-/

/- 政务共享原则和分类。部门间共享为原则，区分无条件、有条件和不共享；有条件共享需要满足条件 -/
def governmentDataInteragencySharing (governmentData betweenGovernmentDepartments unconditionalSharing conditionalSharing satisfiesConditions nonShareable : Bool) : Bool :=
  governmentData && betweenGovernmentDepartments && (unconditionalSharing || (conditionalSharing && satisfiesConditions)) && !nonShareable

theorem governmentDataInteragencySharingBoundary :
    governmentDataInteragencySharing true true true true true false = true ∧ governmentDataInteragencySharing true true true true true true = false := by decide

example : governmentDataInteragencySharing true true true true true false = true := by decide
example : governmentDataInteragencySharing true true true true true true = false := by decide

/- 原文
第十八条　政务部门通过共享平台获取的政务数据，应当用于本部门履行职责需要，不得提供给第三方，也不得用于或者变相用于其他目的。
-/

/- 共享数据的履职用途限制。共享平台所得政务数据仅供本部门履职，不得提供第三方或用于其他目的 -/
def governmentDataPurposeLimitation (governmentDataViaPlatform forOwnAgencyDuty givenToThirdParty : Bool) : Bool :=
  governmentDataViaPlatform && (!forOwnAgencyDuty || givenToThirdParty)

theorem governmentDataPurposeLimitationBoundary :
    governmentDataPurposeLimitation true true true = true ∧ governmentDataPurposeLimitation true true false = false := by decide

example : governmentDataPurposeLimitation true true true = true := by decide
example : governmentDataPurposeLimitation true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市促进大数据发展应用条例»
