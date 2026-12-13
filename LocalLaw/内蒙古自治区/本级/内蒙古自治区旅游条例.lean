import Std

/- 《内蒙古自治区旅游条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2017-09-29，施行日 2017-12-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区旅游条例»

/- 原文
第三十八条　导游从事业务活动，应当佩戴导游证，严格执行旅游行程安排，不得擅自变更旅游行程或者中止服务活动。
-/

/- 导游业务活动。佩戴导游证并遵守行程，禁止擅自更改或中止 -/
def guideDuties (wearsCard followsSchedule unauthorizedChange unauthorizedStop : Bool) : Bool :=
  wearsCard && followsSchedule && !unauthorizedChange && !unauthorizedStop

theorem unauthorizedStopFails (wearsCard followsSchedule unauthorizedChange : Bool) :
    guideDuties wearsCard followsSchedule unauthorizedChange true = false := by
  simp [guideDuties]

example : guideDuties true true false false = true := rfl
example : guideDuties true true true false = false := rfl

/- 原文
第四十三条　旅行社安排旅游者参加骑马、乘驼、漂流、沙漠冲浪、高山滑雪等具有危险性的旅游活动，应当选择已办理工商登记和投保相应责任保险的景区，并事先告知旅游者旅游项目的危险性和安全注意事项。
-/

/- 旅行社安排危险性旅游活动。选用已登记且有相应责任保险的景区，提前告知危险性和注意事项 -/
def travelAgencyDuties (registered insured risksDisclosedInAdvance precautionsDisclosedInAdvance : Bool) :
    Bool :=
  registered && insured && risksDisclosedInAdvance && precautionsDisclosedInAdvance

theorem hazardNoticeRequired (registered insured precautions : Bool) :
    travelAgencyDuties registered insured false precautions = false := by
  simp [travelAgencyDuties]

example : travelAgencyDuties true true true true = true := rfl
example : travelAgencyDuties true true true false = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区旅游条例»
