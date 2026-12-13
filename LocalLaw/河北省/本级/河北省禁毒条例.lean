import Std

/- 《河北省禁毒条例》
河北省人民代表大会常务委员会 · 索引公布日 2019-11-29，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
-/

namespace LocalLaw.«河北省».«本级».«河北省禁毒条例»

/- 原文
第九条　任何单位和个人有权举报毒品违法犯罪行为。
各级人民政府及其有关部门应当建立举报毒品违法犯罪行为奖励制度，对举报人的身份信息应当予以保密，依法保护举报人，对举报有功人员以及在禁毒工作中有突出贡献的单位和个人，给予表彰和奖励。
2.  　禁毒宣传教育
-/

/- 举报人信息保护。履行所列举报人保护义务须同时落实身份信息保密和依法保护 -/
def reporterProtection (identityConfidential legallyProtected : Bool) : Bool :=
  identityConfidential && legallyProtected

theorem reporterIdentityRequired (otherProtection : Bool) :
    reporterProtection false otherProtection = false := by
  rfl

example : reporterProtection true true = true := by decide
example : reporterProtection true false = false := by decide

/- 原文
第十七条　公路、铁路、水路、航空、城市轨道交通等交通运输经营单位应当对旅客进行禁毒宣传教育。
-/

/- 列举交通运输经营单位的旅客宣传教育。公路、铁路、水路、航空和城市轨道交通经营单位均须对旅客开展宣传教育，此处验证铁路与航空场景 -/
def railAndAirPassengerEducation (railEducates airEducates : Bool) : Bool :=
  railEducates && airEducates

theorem railAndAirBothRequired (railEducates airEducates : Bool) :
    railAndAirPassengerEducation railEducates airEducates = true ↔
      railEducates = true ∧ airEducates = true := by
  cases railEducates <;> cases airEducates <;>
    simp [railAndAirPassengerEducation]

example : railAndAirPassengerEducation true true = true := by decide
example : railAndAirPassengerEducation true false = false := by decide

end LocalLaw.«河北省».«本级».«河北省禁毒条例»
