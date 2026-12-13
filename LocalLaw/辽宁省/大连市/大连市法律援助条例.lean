import Std

/- 《大连市法律援助条例》
大连市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161280210c443a1
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市法律援助条例»

/- 原文
第十二条　公民申请法律援助的经济困难标准，按照申请人家庭成员人均收入不足居住地居民最低生活保障标准的二倍确定。
-/

/- 经济困难收入门槛。以同一计量单位比较家庭成员人均收入与居住地低保标准的二倍 -/
def economicHardship (perCapitaIncome localMinimum : Nat) : Prop :=
  perCapitaIncome < 2 * localMinimum

theorem twiceTheMinimumIsExcluded (localMinimum : Nat) :
    ¬ economicHardship (2 * localMinimum) localMinimum :=
  Nat.lt_irrefl _

example : economicHardship 1999 1000 := by
  unfold economicHardship
  decide
example : ¬ economicHardship 2000 1000 := by
  unfold economicHardship
  decide

/- 原文
第十八条　申请法律援助的公民持有下列证件或者证明材料的，无须提交经济状况证明表：
（一）城乡居民最低生活保障证或者农村"五保"供养证；
（二）人民法院给予申请人司法救助的决定；
（三）在社会福利机构中由政府出资供养或者由慈善机构出资供养的证明；
（四）残疾人证和申请人住所地或者经常居住地的村民委员会、居民委员会出具的无固定生活来源的证明；
（五）依靠政府或者单位给付抚恤金生活的证明；
（六）因自然灾害等原因导致生活出现暂时困难，正在接受政府临时救济的证明；
（七）法律、法规以及省人民政府规定的能够证明法律援助申请人经济困难的其他证件、证明材料。
-/

/- 第四项的经济状况证明表免交凭证。残疾人证须与住所地或者经常居住地的村委会或居委会出具的无固定生活来源证明共同具备 -/
def itemFourWaiver (disabilityCard domicileCertificate usualResidenceCertificate : Bool) :
    Bool :=
  disabilityCard && (domicileCertificate || usualResidenceCertificate)

theorem usualResidenceCertificateSufficesWithDisabilityCard (domicileCertificate : Bool) :
    itemFourWaiver true domicileCertificate true = true := by
  cases domicileCertificate <;> rfl

example : itemFourWaiver true false true = true := rfl
example : itemFourWaiver true false false = false := rfl
example : itemFourWaiver false true true = false := rfl

end LocalLaw.«辽宁省».«大连市».«大连市法律援助条例»
