import Std

/- 《广州市殡葬管理规定》
广州市人民代表大会常务委员会 · 索引公布日 2021-10-20，施行日 2021-10-20
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
-/

namespace LocalLaw.«广东省».«广州市».«广州市殡葬管理规定»

/- 原文
第十一条　火化后的骨灰不得装棺埋葬，可采取平地深埋、播撒、寄存等方式安置。
在骨灰堂（楼）寄存的骨灰，寄存期满后六个月内不办续存手续的，管理寄存骨灰的单位有权处理。
-/

/- 第二款，骨灰堂（楼）寄存期满后的处理权。寄存期满且六个月内未办理续存手续时，管理寄存骨灰的单位有权处理。 -/
def mayDisposeStoredAshes (termExpired renewedWithinSixMonths : Bool) : Bool :=
  termExpired && !renewedWithinSixMonths

theorem renewalBlocksDisposition (termExpired : Bool) :
    mayDisposeStoredAshes termExpired true = false := by
  cases termExpired <;> decide

example : mayDisposeStoredAshes true false = true := by decide
example : mayDisposeStoredAshes false false = false := by decide

/- 原文
第二十条　公益性骨灰堂（楼）、农村的公益性墓地内不得寄存、收埋非本地村民的遗体、骨殖、骨灰以及出售骨灰位、墓穴和进行经营性收费；火葬地区的公墓内不得违反国家有关规定埋葬遗体。
经村民委员会同意，祖籍在本地的非本地村民的骨灰可以寄存于本地公益性骨灰堂（楼），但不得提供墓穴用地实行土葬。
-/

/- 第二款，祖籍在本地的非本地村民骨灰寄存例外。对于非本地村民骨灰，祖籍在本地且经村民委员会同意时，可寄存于本地公益性骨灰堂（楼）。 -/
def mayStoreNonresidentAshes (localAncestralOrigin villageConsent : Bool) : Bool :=
  localAncestralOrigin && villageConsent

theorem ancestralOriginRequiresVillageConsent (villageConsent : Bool)
    (allowed : mayStoreNonresidentAshes true villageConsent = true) :
    villageConsent = true := by
  simpa [mayStoreNonresidentAshes] using allowed

example : mayStoreNonresidentAshes true true = true := by decide
example : mayStoreNonresidentAshes true false = false := by decide
example : mayStoreNonresidentAshes false true = false := by decide

end LocalLaw.«广东省».«广州市».«广州市殡葬管理规定»


/- 《广州市殡葬管理规定》
广州市人民代表大会常务委员会 · 索引公布日 2021-10-20，施行日 2021-10-20
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
-/

namespace LocalLaw.«广东省».«广州市».«广州市殡葬管理规定».Extra5

/- 原文
第五条　本市为实行火葬的地区（以下简称火葬地区）。
-/

/- 全文。本市实行火葬。 -/
def cremationArea5 (municipality : String) : Bool := municipality == "广州市"
theorem guangzhouCremationArea5 : cremationArea5 "广州市" = true := by decide
example : cremationArea5 "广州市" = true := by decide
example : cremationArea5 "佛山市" = false := by decide

/- 原文
第十二条　支付火葬费确有困难的烈属、军属、伤残军人以及社会救济户，可向所在街道办事处、镇人民政府或者村民委员会申请火葬补助金。
-/

/- 全文。确有缴费困难的列举对象可向所在街道镇或村委会申请补助。 -/
def cremationSubsidyApplication12 (feeHardship martyrFamily militaryFamily disabledServiceMember reliefHousehold streetOffice townGovernment villagersCommittee : Bool) : Bool := feeHardship && (martyrFamily || militaryFamily || disabledServiceMember || reliefHousehold) && (streetOffice || townGovernment || villagersCommittee)
theorem cremationSubsidyApplication12Positive : cremationSubsidyApplication12 true false false false true false false true = true := rfl
example : cremationSubsidyApplication12 true false false false true false false true = true := rfl
example : cremationSubsidyApplication12 false false false false true false false true = false := rfl

end LocalLaw.«广东省».«广州市».«广州市殡葬管理规定».Extra5
