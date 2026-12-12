import Std

/- 《天津市促进天开高教科创园发展条例》
天津市人民代表大会常务委员会 · 索引公布日 2024-07-30，施行日 2024-07-30
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
-/

namespace LocalLaw.«天津市».«天津市促进天开高教科创园发展条例»

/- 原文
第二十六条　鼓励高等学校、科研院所将财政资金支持形成、超过三年无正当理由未实施的专利，依据国家规定在信息平台发布，支持向天开高教科创园等开放许可。
鼓励高等学校、科研院所将专利进行阶段性免费许可，探索先试用、后付费等方式，面向天开高教科创园企业转化，促进存量专利加快转化。
-/

/- 第一款信息平台发布的鼓励范围。以月为单位，超过三十六个月无正当理由未实施的财政资金支持专利，且由高等学校或科研院所依国家规定发布，符合该项鼓励条件 -/
def patentPublicationEncouraged (researchOrHigherEd fiscallySupported
    unjustifiedNonuse followsNationalRules : Bool) (monthsWithoutImplementation : Nat) : Bool :=
  researchOrHigherEd && fiscallySupported && unjustifiedNonuse && followsNationalRules &&
    decide (36 < monthsWithoutImplementation)

theorem exactlyThreeYearsInsufficient (institution funding nonuse rules : Bool) :
    patentPublicationEncouraged institution funding nonuse rules 36 = false := by
  simp [patentPublicationEncouraged]

example : patentPublicationEncouraged true true true true 37 = true := by decide
example : patentPublicationEncouraged true true false true 37 = false := by decide
example : patentPublicationEncouraged true true true true 36 = false := by decide

end LocalLaw.«天津市».«天津市促进天开高教科创园发展条例»
