import Std

/- 《太原市城市房地产交易管理条例》
太原市人民代表大会常务委员会 · 施行日 2011-05-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
-/

namespace LocalLaw.«山西省».«太原市».«太原市城市房地产交易管理条例»

/- 原文
第八条　下列房地产不得转让：
（一）未依法登记领取权属证书的；
（二）权属不明或者有争议的；
（三）预售商品房未取得商品房预售许可证的；
（四）共有房地产未经其他共有人书面同意的；
（五）已办理房屋他项权利登记，未经他项权利人同意的；
（六）依法裁定、决定查封或者以其他形式限制房地产权利的；
（七）法律、行政法规规定不得转让的其他情形。
-/

/- 第八条各项转让限制。任一列举情形出现即触发转让禁止，其他法律和行政法规规定的禁止情形也作为输入 -/
def transferBarred (lacksCertificate uncertainTitle unlicensedPresale missingWrittenConsent
    missingRegisteredRightHolderConsent restrictedByDecision otherStatutoryBar : Bool) : Bool :=
  lacksCertificate || uncertainTitle || unlicensedPresale || missingWrittenConsent ||
    missingRegisteredRightHolderConsent || restrictedByDecision || otherStatutoryBar

theorem transferBarredWithoutWrittenConsent :
    transferBarred false false false true false false false = true := rfl

example : transferBarred false false false false true false false = true := rfl
example : transferBarred false false false false false false false = false := rfl

/- 原文
第十八条　房地产开发企业取得商品房预（销）售许可证后，方可发布商品房销售广告。
商品房销售广告应当载明房地产开发企业名称、商品房价格、环境、质量、交付使用日期等内容。商品房预售广告，还应当载明预售许可证文号。中介服务机构代理销售的，还应当在商品房销售广告中载明其机构名称。
-/

/- 第十八条销售广告发布与列示条件。用布尔量记录开发企业许可和通用列示内容，预售另核对许可证文号，中介代理另核对机构名称 -/
def saleAdMeetsArticle18 (licensed commonDetails presale permitNumber brokered agencyName : Bool) : Bool :=
  licensed && commonDetails && (!presale || permitNumber) && (!brokered || agencyName)

theorem brokeredPresaleNeedsAgencyName :
    saleAdMeetsArticle18 true true true true true false = false := rfl

example : saleAdMeetsArticle18 true true true true true true = true := rfl
example : saleAdMeetsArticle18 true true true false false false = false := rfl

end LocalLaw.«山西省».«太原市».«太原市城市房地产交易管理条例»
