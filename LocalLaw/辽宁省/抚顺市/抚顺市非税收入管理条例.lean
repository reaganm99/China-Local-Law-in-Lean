import Std

/- 《抚顺市非税收入管理条例》
抚顺市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612801566342d1
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市非税收入管理条例»

/- 原文
第十三条　收缴非税收入实行执收单位开票、银行代收制度。但法律、法规、规章规定可以当场收缴的除外。可以当场收缴非税收入的，执收单位应当在财政部门规定的时间内，将所收款项全部缴入财政部门指定的非税收入账户。
-/

/- 非税收入收缴与合法当场收缴后的入账。一般应由执收单位开票、银行代收；法律、法规、规章允许当场收缴的，可当场收缴并在财政部门规定期限内足额缴入指定账户。 -/
def compliantNonTaxCollection (onSite onSiteAuthorized invoiced bankCollected onTime
    designatedAccount : Bool) (received deposited : Nat) : Bool :=
  if onSite then onSiteAuthorized && onTime && designatedAccount && decide (deposited = received)
  else invoiced && bankCollected

theorem authorizedTimelyDepositIffFullAmount (received deposited : Nat)
    (invoiced bankCollected : Bool) :
    compliantNonTaxCollection true true invoiced bankCollected true true received deposited =
      decide (deposited = received) := by
  rfl

example : compliantNonTaxCollection false false true true false false 100 0 = true := by decide
example : compliantNonTaxCollection true true false false true true 100 90 = false := by decide
example : compliantNonTaxCollection true false true true true true 100 100 = false := by decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市非税收入管理条例»
