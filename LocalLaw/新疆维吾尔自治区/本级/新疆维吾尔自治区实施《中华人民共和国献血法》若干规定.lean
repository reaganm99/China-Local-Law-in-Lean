import Std

/- 《新疆维吾尔自治区实施《中华人民共和国献血法》若干规定》
新疆维吾尔自治区人民代表大会常务委员会 · 施行日 2000-12-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6cfece8c2d25
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国献血法》若干规定»

/- 原文
第六条　无偿献血的公民，凭国务院卫生行政部门制作的无偿献血证书用血，享有下列用血权利：
（一）献血者自献血之日起５年内不限量免费用血；５年后按献血量等量免费用血；献血累计达800毫升以上的，终身免费用血；
（二）献血者的配偶和直系亲属按其献血量等量免费用血。
-/

/- 配偶和直系亲属的免费额度。在凭证条件满足时，单独表示配偶和直系亲属按献血量等量享有的免费额度。 -/
def withinRelativeAllowance (eligibleRelative certificate : Bool)
    (requested donated : Nat) : Prop :=
  eligibleRelative = true ∧ certificate = true ∧ requested ≤ donated

theorem relativeAllowanceBound (eligibleRelative certificate : Bool) (requested donated : Nat) :
    withinRelativeAllowance eligibleRelative certificate requested donated → requested ≤ donated :=
  fun conditions => conditions.2.2

example : withinRelativeAllowance true true 200 200 := by
  unfold withinRelativeAllowance
  decide

example : ¬ withinRelativeAllowance true true 201 200 := by
  unfold withinRelativeAllowance
  decide

/- 原文
第九条　用血互助金由献血管理机构管理，财政专户储存。
用血互助金除本规定第八条规定用途之外，只可用于无偿献血工作，不得挪作他用。
-/

/- 互助金管理、存储和用途。以三个布尔输入分别校验管理机关、财政专户和用途。用途限于第八条所定用途或无偿献血工作。 -/
def fundConditions (managed treasury articleEight unpaidDonationWork : Bool) : Bool :=
  managed && treasury && (articleEight || unpaidDonationWork)

theorem treasuryAccountRequired (managed articleEight unpaidDonationWork : Bool) :
    fundConditions managed false articleEight unpaidDonationWork = false := by
  cases managed <;> rfl

example : fundConditions true true false true = true := rfl
example : fundConditions true true false false = false := rfl

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国献血法》若干规定»
