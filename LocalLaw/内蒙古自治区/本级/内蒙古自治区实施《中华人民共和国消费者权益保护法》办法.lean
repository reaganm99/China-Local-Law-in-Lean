import Std

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-05-26，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国消费者权益保护法》办法»

/- 原文
第四十三条　应当由经营者负责免费修理、免费更换和退货的商品，经营者应当上门服务或者负责运送；经营者要求消费者运送的，经营者应当承担相应的费用。
-/

/- 免费修理、更换或退货商品的运送。经营者要求消费者运送属于免费处理责任范围的商品时承担相应费用。 -/
def transportFee (freeRemedy consumerTransportRequested : Bool) : Bool :=
  freeRemedy && consumerTransportRequested

theorem transport_fee_when_requested : transportFee true true = true := by decide
example : transportFee true false = false := by decide
example : transportFee false true = false := by decide

/- 原文
第六十三条　经营者违反本办法规定应当承担民事赔偿责任和缴纳罚款、罚金的，其财产不足以同时支付时，应当先行承担民事赔偿责任。
-/

/- 民事赔偿与罚款、罚金之间的支付顺位。同时承担民事赔偿和罚款或罚金且财产不足时，先行承担民事赔偿责任。 -/
def compensateFirst (civilCompensation administrativeFine criminalFine insufficientAssets : Bool) : Bool :=
  civilCompensation && (administrativeFine || criminalFine) && insufficientAssets

theorem compensation_first_with_criminal_fine (administrativeFine : Bool) :
    compensateFirst true administrativeFine true true = true := by
  cases administrativeFine <;> decide

example : compensateFirst true true false true = true := by decide
example : compensateFirst true false true false = false := by decide
example : compensateFirst true false false true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国消费者权益保护法》办法»
