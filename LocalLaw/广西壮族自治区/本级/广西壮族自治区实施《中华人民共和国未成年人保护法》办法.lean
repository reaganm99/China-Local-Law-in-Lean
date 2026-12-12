import Std

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2017-12-21，施行日 2017-12-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国未成年人保护法》办法»

/- 原文
第十二条　父母或者其他监护人不得实施下列行为：
（一）歧视、侮辱、虐待、遗弃未成年人；
（二）教唆、诱骗、胁迫、纵容或者包庇未成年人违法犯罪；
（三）强迫、纵容未成年人辍学，利用或者强迫未成年人卖艺、乞讨；
（四）强迫未成年人订婚或者与异性同居；
（五）未在确保安全的情况下让未满八周岁或者需要特别照顾的未成年人独处；
（六）非法侵占、处分未成年人财产；
（七）法律、法规规定的其他禁止行为。
-/

/- 监护人让未成年人独处的限制。父母或者其他监护人未确保安全时，不得让未满八周岁或者需要特别照顾的未成年人独处。 -/
def guardianAloneProhibited (age : Nat) (needsSpecialCare safetyEnsured : Bool) : Bool :=
  (decide (age < 8) || needsSpecialCare) && !safetyEnsured

theorem special_care_alone_without_safety (age : Nat) :
    guardianAloneProhibited age true false = true := by
  simp [guardianAloneProhibited]

example : guardianAloneProhibited 7 false false = true := by decide

example : guardianAloneProhibited 8 false false = false := by decide

example : guardianAloneProhibited 7 true true = false := by decide

/- 原文
第四十八条　父母应当在外出务工前将务工地点、居住地址和联系电话等信息，告知留守未成年人就读学校、住所地的居民委员会、村民委员会，并经常保持联系。
父母外出务工后应当与留守未成年子女每个月至少联系一次，及时了解其生活、学习和身心健康状况，并提供必要的生活保障。
-/

/- 外出务工后与留守子女联系。父母外出务工后应当每月至少与留守未成年子女联系一次。本模型仅覆盖联系频次。 -/
def monthlyContactCompliant (parentWorkingAway childLeftBehindMinor : Bool)
    (contactsInMonth : Nat) : Prop :=
  parentWorkingAway = true ∧ childLeftBehindMinor = true → 1 ≤ contactsInMonth

theorem monthly_contact_iff_positive (contactsInMonth : Nat) :
    monthlyContactCompliant true true contactsInMonth ↔ 0 < contactsInMonth := by
  simp [monthlyContactCompliant, Nat.succ_le_iff]

example : monthlyContactCompliant true true 1 := by
  unfold monthlyContactCompliant
  decide

example : ¬ monthlyContactCompliant true true 0 := by
  unfold monthlyContactCompliant
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国未成年人保护法》办法»
