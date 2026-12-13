import Std

/- 《大连市华侨权益保护条例》
大连市人民代表大会常务委员会 · 索引公布日 2019-06-10，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市华侨权益保护条例»

/- 原文
第九条　华侨在本市办理金融、教育、医疗、交通、电信、邮政、社会保险、财产登记、住宿登记、房屋租赁和买卖、投资创业、税务、公证、机动车买卖及驾驶证申领等事项，需要提供身份证明的，可以凭本人的中华人民共和国护照证明身份。
有关部门和单位应当采取措施，完善相关信息系统，依法为华侨办理前款规定的事项。
-/

/- 第一款护照身份证明。华侨在本市办理所列事项且需身份证明时，可凭本人中国护照证明身份 -/
def passportIdentity (overseasChinese listedLocalMatter identityRequired ownChinesePassport : Bool) : Bool :=
  overseasChinese && listedLocalMatter && identityRequired && ownChinesePassport

theorem passportIdentity_requirements (overseasChinese listedLocalMatter identityRequired ownChinesePassport : Bool)
    (h : overseasChinese = true ∧ listedLocalMatter = true ∧ identityRequired = true ∧ ownChinesePassport = true) : passportIdentity overseasChinese listedLocalMatter identityRequired ownChinesePassport = true := by
  rcases h with ⟨rfl, rfl, rfl, rfl⟩
  rfl

example : passportIdentity true true true true = true := by decide
example : passportIdentity true true true false = false := by decide

/- 原文
第三十四条　除法律、法规规定不可享有的特定权利外，外籍华人在本市的有关权益保护，可以参照本条例执行。
-/

/- 参照执行及例外。外籍华人在本市的相关权益可参照保护，法律法规规定不可享有的特定权利除外 -/
def referentialProtection (foreignCitizenOfChineseOrigin localRelatedRight excludedByLaw : Bool) : Bool :=
  foreignCitizenOfChineseOrigin && localRelatedRight && !excludedByLaw

theorem referentialProtection_requirements (foreignCitizenOfChineseOrigin localRelatedRight excludedByLaw : Bool)
    (h : excludedByLaw = true) : referentialProtection foreignCitizenOfChineseOrigin localRelatedRight excludedByLaw = false := by
  simp [referentialProtection, h]

example : referentialProtection true true false = true := by decide
example : referentialProtection true true true = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市华侨权益保护条例»
