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


/- 《抚顺市非税收入管理条例》
抚顺市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612801566342d1
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市非税收入管理条例».Extra2

/- 原文
第二条　本条例所称非税收入，是指除税收以外，由各级国家机关、事业单位、代行政府职能的社会团体及其他组织依法利用政府权力、政府信誉、国家资源、国有资产或者提供特定公共服务、准公共服务取得并用于满足社会公共需要或者准公共需要的财政资金。包括：
（一）行政事业性收费；
（二）政府性基金；
（三）罚没收入；
（四）国有资源和国有资产有偿使用收入；
（五）国有资本经营收入；
（六）彩票公益金；
（七）以政府名义接受的捐赠收入；
（八）主管部门集中收入；
（九）政府财政资金产生的利息收入；
（十）其他非税收入。
社会保障基金、住房公积金不纳入政府非税收入管理范围。
-/

/- 非税收入定义与排除项。依法取得的非税财政资金须具备列明主体、取得渠道、公共或准公共用途并属法定收入类型；社会保障基金和住房公积金排除。 -/
def managedNonTaxRevenue (tax : Bool) (eligibleCollector : Bool) (authorizedSource : Bool) (lawful : Bool) (fiscalFunds : Bool) (publicOrQuasiPublicPurpose : Bool) (statutoryCategory : Bool) (socialSecurity : Bool) (housingFund : Bool) : Bool := !tax && eligibleCollector && authorizedSource && lawful && fiscalFunds && publicOrQuasiPublicPurpose && statutoryCategory && !socialSecurity && !housingFund

theorem managedNonTaxRevenue_criterion (tax : Bool) (eligibleCollector : Bool) (authorizedSource : Bool) (lawful : Bool) (fiscalFunds : Bool) (publicOrQuasiPublicPurpose : Bool) (statutoryCategory : Bool) (socialSecurity : Bool) (housingFund : Bool) :
    managedNonTaxRevenue tax eligibleCollector authorizedSource lawful fiscalFunds publicOrQuasiPublicPurpose statutoryCategory socialSecurity housingFund = true ↔ (!tax && eligibleCollector && authorizedSource && lawful && fiscalFunds && publicOrQuasiPublicPurpose && statutoryCategory && !socialSecurity && !housingFund) = true := by
  simp [managedNonTaxRevenue]

example : managedNonTaxRevenue false true true true true true true false false = true := by decide
example : managedNonTaxRevenue false true true true true true true true false = false := by decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市非税收入管理条例».Extra2
