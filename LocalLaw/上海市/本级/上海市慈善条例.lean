import Std

/- 《上海市慈善条例》
上海市人民代表大会常务委员会 · 索引公布日 2021-09-28，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
-/

namespace LocalLaw.«上海市».«本级».«上海市慈善条例»

/- 原文
第四十三条　本市将慈善工作纳入群众性精神文明创建活动，提升市民文明素养和城市文明程度。
-/

/- 全文。本市群众性精神文明创建活动纳入慈善工作。 -/
def charityInCivicProgram43 (municipalProgram charitableWork massCivicCreation : Bool) : Bool := municipalProgram && charitableWork && massCivicCreation
theorem charityInCivicProgram43Positive : charityInCivicProgram43 true true true = true := rfl
example : charityInCivicProgram43 true true true = true := rfl
example : charityInCivicProgram43 true true false = false := rfl

/- 原文
第四十九条　本市依托大数据资源平台整合慈善相关信息和数据资源，提升慈善信息平台的功能，实现全市慈善数据的统一归集、统一管理和共享交换。
-/

/- 全文。依托大数据平台统一归集管理慈善数据并共享交换。 -/
def charityDataIntegration49 (municipalDataPlatform charityInformation uniformCollection uniformAdministration sharing : Bool) : Bool := municipalDataPlatform && charityInformation && uniformCollection && uniformAdministration && sharing
theorem charityDataIntegration49Positive : charityDataIntegration49 true true true true true = true := rfl
example : charityDataIntegration49 true true true true true = true := rfl
example : charityDataIntegration49 true true true true false = false := rfl

/- 原文
第五十八条　捐赠人向慈善组织捐赠实物、有价证券、股权、知识产权等，免征权利转让环节的相关行政事业性收费。
慈善组织的公益性建设和服务项目，依法减免有关行政事业性收费。
-/

/- 全文。向慈善组织捐赠所列财产免收转让环节相关行政事业收费；慈善组织公益项目依法减免有关收费。 -/
def transferFeeExempt58 (donationToCharity eligibleAsset administrativeTransferFee : Bool) : Bool :=
  donationToCharity && eligibleAsset && administrativeTransferFee
def projectFeeRelief58 (charity publicBenefitProject legalConditions : Bool) : Bool :=
  charity && publicBenefitProject && legalConditions
theorem charitableTransferExemption58 : transferFeeExempt58 true true true = true := rfl
example : transferFeeExempt58 true false true = false := rfl
example : projectFeeRelief58 true true true = true := rfl
example : projectFeeRelief58 true false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市慈善条例»
