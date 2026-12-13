import Std

/- 《朔州市文明行为促进条例》
朔州市人民代表大会常务委员会 · 索引公布日 2021-04-09，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市文明行为促进条例»

/- 原文
第二十二条　广播、电视、报刊、网站、微信公众号、微博、手机客户端等官方媒体应当依法批评、谴责不文明行为。
-/

/- 官方媒体的不文明行为报道。官方媒体就不文明行为负有依法批评、谴责的义务。 -/
def mediaDutyMet (official uncivil lawful criticizes condemns : Bool) : Bool :=
  !(official && uncivil) || (lawful && criticizes && condemns)

theorem criticismAloneInsufficient :
    mediaDutyMet true true true true false = false := rfl

example : mediaDutyMet true true true true true = true := rfl
example : mediaDutyMet true true false true true = false := rfl

/- 原文
第二十八条　行政执法部门在纠正违法行为或者实施行政处罚时，应当坚持教育与处罚相结合，教育公民、法人和其他组织自觉遵守文明行为规范。
-/

/- 行政执法部门纠正违法行为或实施行政处罚。纠正违法行为与实施行政处罚中的任一情形均触发教育要求。 -/
def enforcementEducationMet
    (enforcementDepartment correctsViolation imposesPenalty educatesOnNorms : Bool) : Bool :=
  !(enforcementDepartment && (correctsViolation || imposesPenalty)) || educatesOnNorms

theorem correctionWithoutEducationFails :
    enforcementEducationMet true true false false = false := rfl

example : enforcementEducationMet true false true true = true := rfl
example : enforcementEducationMet true false true false = false := rfl

end LocalLaw.«山西省».«朔州市».«朔州市文明行为促进条例»
