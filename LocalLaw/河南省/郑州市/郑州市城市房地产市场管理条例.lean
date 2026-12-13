import Std

/- 《郑州市城市房地产市场管理条例》
郑州市人民代表大会常务委员会 · 索引公布日 2010-12-20
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市城市房地产市场管理条例»

/- 原文
第八条　土地使用权转让的，其地上建筑物、其他附着物随之转移。
地上建筑物、其他附着物所有权转让的，其使用范围内的土地使用权随之转让。但地上建筑物、其他附着物作为动产转让的除外。
-/

/- 房地一并转让。转让土地使用权时地上物随转；转让地上物所有权时使用范围内土地使用权随转，但作为动产转让时除外。 -/
def buildingTransferCarriesLandApplies (attachmentOwnershipTransfers asMovable : Bool) : Bool :=
  attachmentOwnershipTransfers && !asMovable

theorem buildingTransferCarriesLand (transfers : Bool) : buildingTransferCarriesLandApplies transfers true = false := by
  simp [buildingTransferCarriesLandApplies]

example : buildingTransferCarriesLandApplies true false = true := by decide
example : buildingTransferCarriesLandApplies true true = false := by decide

def landTransferCarriesAttachments (landUseTransfers hasAttachments : Bool) : Bool :=
  landUseTransfers && hasAttachments

/- 原文
第十条　转让房产必须持有房屋所有权证，预售商品房必须持有商品房预售许可证。
-/

/- 房产转让和商品房预售的凭证。房产转让须持房屋所有权证，商品房预售须持商品房预售许可证。 -/
def realEstateRequiredDocumentsApplies (transfersProperty presellsCommercialHousing ownershipCertificate presalePermit : Bool) : Bool :=
  (!transfersProperty || ownershipCertificate) && (!presellsCommercialHousing || presalePermit)

theorem realEstateRequiredDocuments  : realEstateRequiredDocumentsApplies true true true false = false := by
  simp [realEstateRequiredDocumentsApplies]

example : realEstateRequiredDocumentsApplies true true true true = true := by decide
example : realEstateRequiredDocumentsApplies true true true false = false := by decide

/- 原文
第二十五条　共有的房地产抵押，抵押人应取得其他共有人的书面同意。
-/

/- 共有房地产抵押。抵押人须取得其他共有人的书面同意。 -/
def coownedMortgageConsentApplies (coowned othersWrittenConsent : Bool) : Bool :=
  !coowned || othersWrittenConsent

theorem coownedMortgageConsent  : coownedMortgageConsentApplies true false = false := by
  simp [coownedMortgageConsentApplies]

example : coownedMortgageConsentApplies true true = true := by decide
example : coownedMortgageConsentApplies true false = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市城市房地产市场管理条例»
