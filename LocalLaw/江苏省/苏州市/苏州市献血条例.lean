import Std

/- 《苏州市献血条例》
苏州市人民代表大会常务委员会 · 索引公布日 2020-03-11，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市献血条例»

/- 原文
第十一条　报刊、广播、电视和网络等媒体单位应当每年有计划地开展献血公益宣传，免费刊播献血公益广告，普及献血科学知识和献血法律、法规，宣传献血先进事迹、典型人物。
-/

/- 媒体单位的年度公益宣传职责。媒体单位每年有计划地组织公益宣传，免费刊播公益广告，普及科学知识和法律法规，并宣传先进事迹和典型人物 -/
structure DonationMediaReport where
  annualPlanImplemented : Bool
  freePublicAdsPublished : Bool
  sciencePublicized : Bool
  lawPublicized : Bool
  achievementsPublicized : Bool
  exemplaryPeoplePublicized : Bool

def fulfillsDonationMediaDuty (report : DonationMediaReport) : Bool :=
  report.annualPlanImplemented && report.freePublicAdsPublished &&
    report.sciencePublicized && report.lawPublicized &&
    report.achievementsPublicized && report.exemplaryPeoplePublicized

theorem paidAdvertisingDoesNotSatisfyMediaDuty :
    fulfillsDonationMediaDuty ⟨true, false, true, true, true, true⟩ = false := by decide

example : fulfillsDonationMediaDuty ⟨true, true, true, true, true, true⟩ = true := by decide
example : fulfillsDonationMediaDuty ⟨false, true, true, true, true, true⟩ = false := by decide

/- 原文
第十二条　车站、码头、广场、公园、医院等公共场所和公共交通工具的管理、运营单位，应当通过其设置或者管理的宣传栏、公共视听载体等设施，开展献血宣传。
-/

/- 公共场所和公共交通工具运营管理单位的宣传职责。公共场所或公共交通工具的管理、运营单位，应通过其设置或管理的宣传设施开展宣传 -/
def owesDonationPublicity (publicPlace publicTransport manages operates : Bool) : Bool :=
  (publicPlace || publicTransport) && (manages || operates)

def fulfillsDonationPublicityDuty (publicPlace publicTransport manages operates
    setUpFacility managesFacility publicizedThroughFacility : Bool) : Bool :=
  !owesDonationPublicity publicPlace publicTransport manages operates ||
    ((setUpFacility || managesFacility) && publicizedThroughFacility)

theorem operatorMayUseManagedPublicityFacility :
    fulfillsDonationPublicityDuty false true false true false true true = true := by decide

example : fulfillsDonationPublicityDuty true false true false true false true = true := by decide
example : fulfillsDonationPublicityDuty true false true false false false true = false := by decide
example : fulfillsDonationPublicityDuty false true false true true false false = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市献血条例»
