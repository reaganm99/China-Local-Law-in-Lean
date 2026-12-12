import Std

/- 《浙江省旅游条例》
浙江省人民代表大会常务委员会 · 索引公布日 2025-07-31，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
-/

namespace LocalLaw.«浙江省».«本级».«浙江省旅游条例»

/- 原文
第三十条　公益性的博物馆、美术馆、纪念馆、非物质文化遗产馆等场所可以制定讲解制度，对馆内讲解活动进行规范和管理，无特殊理由不得拒绝非馆方人员开展讲解活动。
-/

/- 公益性场馆拒绝非馆方人员讲解的限制。讲解制度可以用于规范活动，但拒绝非馆方人员讲解须有特殊理由 -/
def guideRefusalProhibited (publicInterestVenue outsideGuide specialReason : Bool) : Bool :=
  publicInterestVenue && outsideGuide && !specialReason

theorem unprohibitedOutsideGuideRefusalRequiresSpecialReason (specialReason : Bool)
    (h : guideRefusalProhibited true true specialReason = false) :
    specialReason = true := by
  cases specialReason <;> simp [guideRefusalProhibited] at h ⊢

example : guideRefusalProhibited true true false = true := by decide
example : guideRefusalProhibited true true true = false := by decide

/- 原文
第三十四条　景区为旅游者提供摆渡车等有偿交通运输服务的，除客观条件限制外，还应当提供其他合理通行方式选择，并明示路线、路程和所需时间等信息。
景区应当完善摆渡车运行方案，根据景区道路情况确定合适车型，兼顾行人的游览体验。
-/

/- 景区内有偿交通的替代通行及信息义务。景区提供有偿交通且无客观条件限制时，应提供其他合理通行方式并明示路线、路程和所需时间 -/
def paidTransportDutyMet
    (paidTransport objectiveLimit reasonableAlternative route distance travelTime : Bool) : Bool :=
  !(paidTransport && !objectiveLimit) || (reasonableAlternative && route && distance && travelTime)

theorem missingTravelTimeFailsPaidTransportDuty (alternative route distance : Bool) :
    paidTransportDutyMet true false alternative route distance false = false := by
  cases alternative <;> cases route <;> cases distance <;> decide

example : paidTransportDutyMet true false true true true true = true := by decide
example : paidTransportDutyMet true false true true true false = false := by decide
example : paidTransportDutyMet true true false false false false = true := by decide

end LocalLaw.«浙江省».«本级».«浙江省旅游条例»
