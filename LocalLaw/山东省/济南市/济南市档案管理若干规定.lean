import Std

/- 《济南市档案管理若干规定》
济南市人民代表大会常务委员会 · 索引公布日 2000-10-26
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a9a433a9
-/

namespace LocalLaw.«山东省».«济南市».«济南市档案管理若干规定»

/- 原文
第二条　本市行政区域内的单位和个人，均应遵守本规定。
-/

/- 适用对象。本市行政区域的单位与个人均须遵守。 -/
inductive SubjectKind where
  | organization | individual
def mustComply (inCity : Bool) : SubjectKind → Bool
  | .organization | .individual => inCity
theorem localIndividualCovered : mustComply true .individual = true := by decide
example : mustComply true .organization = true := by decide
example : mustComply false .individual = false := by decide

/- 原文
第十六条　对有重要价值的档案史料，综合档案馆可以根据其价值征购或者收购，其费用由同级财政在预算内列支。
征购、收购和接受捐赠的档案史料归国家所有。
-/

/- 档案史料所有权。征购、收购、接受捐赠的档案史料归国家所有。 -/
inductive ArchiveTransfer where
  | requisitionPurchase | purchase | acceptedDonation | temporaryCustody
def stateOwnedByTransfer : ArchiveTransfer → Bool
  | .requisitionPurchase | .purchase | .acceptedDonation => true
  | .temporaryCustody => false
theorem donatedArchivesStateOwned : stateOwnedByTransfer .acceptedDonation = true := by decide
example : stateOwnedByTransfer .purchase = true := by decide
example : stateOwnedByTransfer .temporaryCustody = false := by decide

end LocalLaw.«山东省».«济南市».«济南市档案管理若干规定»
