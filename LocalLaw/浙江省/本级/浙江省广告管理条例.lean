import Std

/- 《浙江省广告管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-07-31，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
-/

namespace LocalLaw.«浙江省».«本级».«浙江省广告管理条例»

/- 原文
第六条　法律、法规、规章规定广告中应当明示的内容，应当显著、清晰表示。
下列广告应当按照要求明示相关内容:
（一）涉及优惠内容的广告，应当明示所优惠的商品或者服务的品种（项目）、条件、时限以及幅度或者数额；
（二）推销有专用附件商品的广告，应当明示该商品需要另行购买的附件；
（三）法律、行政法规规定应当进行审查的广告，应当明示广告审查批准文号。
-/

/- 第二款第一项。涉及优惠的广告应明示项目、条件、时限及幅度或数额 -/
def discountDisclosure (item terms duration magnitude amount : Bool) : Bool :=
  item && terms && duration && (magnitude || amount)

theorem discount_missing_both_measures (item terms duration : Bool) :
    discountDisclosure item terms duration false false = false := by
  simp [discountDisclosure]

example : discountDisclosure true true true false true = true := by decide
example : discountDisclosure true false true true false = false := by decide

/- 原文
第十三条　纪念品、收藏品广告不得作出升值或者投资回报的承诺或者断言，不得含有承诺回购等保本、保收益的内容或者暗示。
-/

/- 纪念品、收藏品广告。禁止升值或投资回报承诺或断言，以及保本、保收益内容或暗示 -/
def collectiblesAdProhibited (appreciation investmentReturn principalGuarantee
    returnGuarantee : Bool) : Bool :=
  appreciation || investmentReturn || principalGuarantee || returnGuarantee

theorem implied_return_guarantee_prohibited (appreciation investmentReturn principalGuarantee : Bool) :
    collectiblesAdProhibited appreciation investmentReturn principalGuarantee true = true := by
  simp [collectiblesAdProhibited]

example : collectiblesAdProhibited false false false true = true := by decide
example : collectiblesAdProhibited false false false false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省广告管理条例»
