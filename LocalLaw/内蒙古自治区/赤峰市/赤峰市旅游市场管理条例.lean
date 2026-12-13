import Std

/- 《赤峰市旅游市场管理条例》
赤峰市人民代表大会常务委员会 · 索引公布日 2026-06-04，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
-/

namespace LocalLaw.«内蒙古自治区».«赤峰市».«赤峰市旅游市场管理条例»

/- 原文
第二十三条　利用公共资源建设的景区应当按照规定对残疾人、老年人、未成年人、军人、全日制在校学生等实行门票及相关服务费用减免。鼓励其他景区对上述群体实行门票及相关服务费用减免。实行门票及相关服务费用减免的景区，应当明示上述群体享受优惠的条件和其他相关信息。
旅游经营者应当为残疾人、老年人、未成年人等群体提供必要的便利服务，旅游经营场所应当规范设置无障碍设施，并应当定期维护，保障正常使用。
-/

/- 景区费用减免及明示。公共资源建设景区按规定减免，其他景区实行减免时也应明示优惠条件等信息。 -/
def feeReductionDutiesMet (publicResourceSite reductionApplied noticeGiven : Bool) : Bool :=
  (!publicResourceSite || reductionApplied) && (!reductionApplied || noticeGiven)

theorem noticeDoesNotReplacePublicSiteReduction (noticeGiven : Bool) :
    feeReductionDutiesMet true false noticeGiven = false := by
  cases noticeGiven <;> decide

example : feeReductionDutiesMet true true true = true := by decide
example : feeReductionDutiesMet false true false = false := by decide
example : feeReductionDutiesMet false false false = true := by decide

/- 原文
第三十二条　市、旗县区人民政府文化和旅游主管部门应当依托国家旅游监管服务平台，完善信息化监管体系，强化旅游团队信息填报和电子合同归集，推广电子行程单管理，推动旅游市场数智化转型升级，提升旅游市场信息化、智能化监管水平。
-/

/- 旅游信息化监管措施。主管部门依托国家平台强化团队信息填报、电子合同归集并推广电子行程单管理。 -/
def coreDigitalMeasuresMet (nationalPlatform groupReports contractCollection itineraryPromotion : Bool) : Bool :=
  nationalPlatform && groupReports && contractCollection && itineraryPromotion

theorem electronicItineraryPromotionStillRequired (itineraryPromotion : Bool) :
    coreDigitalMeasuresMet true true true itineraryPromotion = itineraryPromotion := by
  cases itineraryPromotion <;> decide

example : coreDigitalMeasuresMet true true true true = true := by decide
example : coreDigitalMeasuresMet true true false true = false := by decide

end LocalLaw.«内蒙古自治区».«赤峰市».«赤峰市旅游市场管理条例»
