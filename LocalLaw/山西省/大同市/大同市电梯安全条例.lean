import Std

/- 《大同市电梯安全条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
-/

namespace LocalLaw.«山西省».«大同市».«大同市电梯安全条例»

/- 原文
第十三条　住宅小区电梯需要更新、改造、修理的，所需资金按照以下方式筹集：
（一）已建立住宅专项维修资金的，应当按照有关规定使用住宅专项维修资金；
（二）未建立住宅专项维修资金或者住宅专项维修资金余额不足的，所在地街道办事处、乡镇人民政府应当组织相关业主按照其专有部分占建筑物单元总面积的比例承担费用。
-/

/- 住宅小区电梯更新、改造、修理的业主分摊组织条件。需要相关工程且专项维修资金未建立或余额不足，触发所在地街道办事处或乡镇人民政府组织业主按面积比例承担费用 -/
def elevatorCostSharingRequired (workNeeded fundEstablished sufficientBalance : Bool) : Bool :=
  workNeeded && (!fundEstablished || !sufficientBalance)

theorem costSharingDespiteEstablishedFund (workNeeded fundEstablished sufficientBalance : Bool)
    (hw : workNeeded = true) (he : fundEstablished = true)
    (hb : sufficientBalance = false) :
    elevatorCostSharingRequired workNeeded fundEstablished sufficientBalance = true := by
  simp [elevatorCostSharingRequired, hw, he, hb]

example : elevatorCostSharingRequired true false false = true := by decide
example : elevatorCostSharingRequired true true true = false := by decide
example : elevatorCostSharingRequired false false false = false := by decide

/- 原文
第二十四条　物业服务企业为住宅小区电梯使用单位的，物业服务企业应当将电梯运行维护费用单独设账，使用专用票据，专款专用，滚存使用，每半年向全体业主公布收支使用情况，并向住房城乡建设主管部门报备。
-/

/- 物业服务企业为住宅小区电梯使用单位时的半年公示及报备。每半年向全体业主公布收支使用情况，并向住房城乡建设主管部门报备 -/
def elevatorFeeDisclosureAndReportingMet
    (disclosedToAllOwnersEachHalfYear reportedToHousingAuthority : Bool) : Bool :=
  disclosedToAllOwnersEachHalfYear && reportedToHousingAuthority

theorem disclosureAloneLeavesReportingUnsatisfied (disclosed : Bool)
    (h : disclosed = true) : elevatorFeeDisclosureAndReportingMet disclosed false = false := by
  simp [elevatorFeeDisclosureAndReportingMet, h]

example : elevatorFeeDisclosureAndReportingMet true true = true := by decide
example : elevatorFeeDisclosureAndReportingMet false true = false := by decide

end LocalLaw.«山西省».«大同市».«大同市电梯安全条例»
