import Std

/- 《广州市邮政管理条例》
广州市人民代表大会常务委员会 · 索引公布日 2020-08-20，施行日 2020-08-20
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
-/

namespace LocalLaw.«广东省».«广州市».«广州市邮政管理条例»

/- 原文
第二十四条　收件人领取给据邮件或汇款，凭本人居民身份证或户口簿等有效身份证件，并在相关单式上盖章或签名。
-/

/- 收件凭证和签收。领取给据邮件或汇款须出示本人有效身份证明，并在单式盖章或签名。 -/
def postalCollectionComplies (validOwnIdentity stamped signed : Bool) : Bool :=
  validOwnIdentity && (stamped || signed)
theorem postalCollectionReceiptIff (validOwnIdentity stamped signed : Bool) :
    postalCollectionComplies validOwnIdentity stamped signed = true ↔
    validOwnIdentity = true ∧ (stamped = true ∨ signed = true) := by
  simp [postalCollectionComplies, Bool.and_eq_true, Bool.or_eq_true]
example : postalCollectionComplies true false true = true := by decide
example : postalCollectionComplies false true true = false := by decide

end LocalLaw.«广东省».«广州市».«广州市邮政管理条例»
