import Std

/- 《廊坊市快递市场管理条例》
廊坊市人民代表大会常务委员会 · 索引公布日 2025-07-30，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
-/

namespace LocalLaw.«河北省».«廊坊市».«廊坊市快递市场管理条例»

/- 原文
第二条　本市行政区域内从事快递业务经营、使用快递服务以及对快递市场实施监督管理，适用本条例。
本条例所称快递经营活动是指依法取得快递业务经营许可的企业，在承诺的时限内快速完成物品收寄、分拣、运输、投递等环节的寄递活动。外卖配送等点到点直接送达物品的即时配送活动不适用本条例。
-/

/- 第一款及第二款末句。本市行政区域内的快递经营、服务使用及市场监管适用本条例，点到点即时配送除外 -/
inductive CourierActivity where
  | operation | serviceUse | marketSupervision | other

def courierOrdinanceApplies (withinCity directInstantDelivery : Bool)
    (activity : CourierActivity) : Bool :=
  withinCity && !directInstantDelivery &&
    match activity with
    | .operation | .serviceUse | .marketSupervision => true
    | .other => false

theorem instantDeliveryExcluded (withinCity : Bool) (activity : CourierActivity) :
    courierOrdinanceApplies withinCity true activity = false := by
  cases withinCity <;> rfl

example : courierOrdinanceApplies true false .serviceUse = true := rfl
example : courierOrdinanceApplies false false .marketSupervision = false := rfl

/- 原文
第二十一条　经收件人要求或者同意，经营快递业务的企业可以将快件投递到智能快件箱、快递服务站等快递末端服务设施，并及时告知或者委托相关运营企业、快递服务站告知收件人地址、快件保管期限等信息。
智能快件箱运营企业应当保证智能快件箱正常使用，对其已投入运营的智能快件箱进行维护，及时处理异常情况。
-/

/- 第一款。末端服务设施投递以收件人要求或同意为条件，企业可自行及时告知或委托相关主体及时告知地址及保管期限等信息 -/
def terminalDeliveryMeetsConditions (recipientRequested recipientConsented
    directTimelyNotice delegatedTimelyNotice : Bool) : Bool :=
  (recipientRequested || recipientConsented) &&
    (directTimelyNotice || delegatedTimelyNotice)

theorem noticeDoesNotReplaceRecipientAuthorization
    (directTimelyNotice delegatedTimelyNotice : Bool) :
    terminalDeliveryMeetsConditions false false directTimelyNotice delegatedTimelyNotice =
      false := rfl

example : terminalDeliveryMeetsConditions true false false true = true := rfl
example : terminalDeliveryMeetsConditions false true false false = false := rfl

end LocalLaw.«河北省».«廊坊市».«廊坊市快递市场管理条例»
