import Std

/- 《重庆市基层法律服务条例》
重庆市人民代表大会常务委员会 · 索引公布日 2019-09-26，施行日 2019-09-26
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
-/

namespace LocalLaw.«重庆市».«本级».«重庆市基层法律服务条例»

/- 原文
第二十条　基层法律服务工作者在执业活动中的人身权利不受侵犯。
基层法律服务工作者在法庭上发表代理意见不受法律追究。但是，发表危害国家安全、恶意诽谤他人、严重扰乱法庭秩序的言论除外。
-/

/- 基层法律服务人员执业保护。执业时保护人身权利；法庭代理意见免遭追究，危害国安、恶意诽谤及严重扰乱法庭秩序除外。 -/
def professionalPersonalRightsProtected (legalServiceProvider practicing : Bool) : Bool :=
  legalServiceProvider && practicing
def courtAdvocacyProtected (coveredCourtOpinion harmsNationalSecurity maliciousDefamation seriousDisruption : Bool) : Bool :=
  coveredCourtOpinion && !(harmsNationalSecurity || maliciousDefamation || seriousDisruption)
theorem courtAdvocacyProtectionIff (harmsNationalSecurity maliciousDefamation seriousDisruption : Bool) :
    courtAdvocacyProtected true harmsNationalSecurity maliciousDefamation seriousDisruption = true ↔
    harmsNationalSecurity = false ∧ maliciousDefamation = false ∧ seriousDisruption = false := by
  cases harmsNationalSecurity <;> cases maliciousDefamation <;> cases seriousDisruption <;> decide
example : courtAdvocacyProtected true false false false = true := by decide
example : courtAdvocacyProtected true false true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市基层法律服务条例»
