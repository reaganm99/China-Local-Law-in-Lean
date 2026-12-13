import Std

/- 《山西省城市房地产交易管理条例》
山西省人民代表大会常务委员会 · 索引公布日 2002-12-02
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
-/

namespace LocalLaw.«山西省».«本级».«山西省城市房地产交易管理条例»

/- 原文
第十条　下列房地产，不得转让:
（一）不符合本条例第十一条规定条件的;
（二）未依法登记领取权属证书的;
（三）权属有争议的;
（四）共有房地产，未经其他共有人书面同意的;
（五）依法收回土地使用权的;
（六）司法机关和行政机关依法裁定、决定查封或者以其他形式限制房地产权利的;
（七）法律、行政法规规定禁止转让的其他情形。
-/

/- 禁止转让的情形。任一项法定情形成立即不得转让，共有房地产欠缺其他共有人书面同意属于其中一项。 -/
def barsRealEstateTransfer
    (meetsArticle11 registeredWithTitle titleDisputed jointlyOwned writtenConsent : Bool)
    (landUseRightRecovered rightsRestricted otherLegalProhibition : Bool) : Bool :=
  !meetsArticle11 || !registeredWithTitle || titleDisputed || (jointlyOwned && !writtenConsent)
    || landUseRightRecovered || rightsRestricted || otherLegalProhibition

theorem missingWrittenConsentBarsTransfer :
    barsRealEstateTransfer true true false true false false false false = true := by decide

example : barsRealEstateTransfer true true false true true false false false = false := by decide
example : barsRealEstateTransfer true true false false false false true false = true := by decide
example : barsRealEstateTransfer true true false false false false false false = false := by decide

/- 原文
第二十七条　以房地产设定抵押权的，应当由具备房地产价格评估资质的中介服务机构评估其价值，但抵押人和抵押权人另有约定的除外。
-/

/- 房地产抵押的价值评估。设定房地产抵押权原则上须由具备房地产价格评估资质的中介机构评估，抵押双方另有约定时适用例外。 -/
def requiresQualifiedRealEstateAppraisal (createsRealEstateMortgage partiesOtherwiseAgree : Bool) : Bool :=
  createsRealEstateMortgage && !partiesOtherwiseAgree

theorem agreementExceptsAppraisal : requiresQualifiedRealEstateAppraisal true true = false := by decide

example : requiresQualifiedRealEstateAppraisal true false = true := by decide
example : requiresQualifiedRealEstateAppraisal false false = false := by decide

end LocalLaw.«山西省».«本级».«山西省城市房地产交易管理条例»
