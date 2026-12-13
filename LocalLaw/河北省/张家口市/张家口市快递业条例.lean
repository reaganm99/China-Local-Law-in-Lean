import Std

/- 《张家口市快递业条例》
张家口市人民代表大会常务委员会 · 索引公布日 2025-10-10，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
-/

namespace LocalLaw.«河北省».«张家口市».«张家口市快递业条例»

/- 原文
第二条　本市行政区域内的快递业经营、规划、建设、服务、保障、安全及监督管理，适用本条例。
本条例所称快递经营活动，是指依法取得快递业务经营许可的企业，在承诺的时限内快速完成物品收寄、分拣、运输、投递等环节的寄递活动。
外卖配送等点到点直接送达物品的活动，不适用本条例。
-/

/- 许可快递经营活动的地域适用。在本市由持证企业按承诺时限完成寄递流程，并排除点到点直送 -/
def coveredCourierOperation (inCity licensedCompany withinPromise courierProcess pointToPoint : Bool) : Bool :=
  inCity && licensedCompany && withinPromise && courierProcess && !pointToPoint

theorem directDeliveryExcluded (inCity licensedCompany withinPromise courierProcess : Bool) :
    coveredCourierOperation inCity licensedCompany withinPromise courierProcess true = false := by
  simp [coveredCourierOperation]

example : coveredCourierOperation true true true true false = true := by decide
example : coveredCourierOperation true false true true false = false := by decide

/- 原文
第二十四条　使用智能快件箱的企业或个人应当征得收件人同意，应当通过短信、APP通知等可追溯方式告知收件人提取方式、保管期限、联系渠道等相关信息，并保留告知记录。
-/

/- 智能快件箱收件人同意与告知。使用方须获同意，以可追溯方式告知提取方式、保管期限和联系渠道并保留记录 -/
def lockerNoticeComplete (consent traceable pickup retention contact recordKept : Bool) : Bool :=
  consent && traceable && pickup && retention && contact && recordKept

theorem lockerNoticeRequiresRecord (consent traceable pickup retention contact : Bool) :
    lockerNoticeComplete consent traceable pickup retention contact false = false := by
  simp [lockerNoticeComplete]

example : lockerNoticeComplete true true true true true true = true := by decide
example : lockerNoticeComplete false true true true true true = false := by decide

end LocalLaw.«河北省».«张家口市».«张家口市快递业条例»
